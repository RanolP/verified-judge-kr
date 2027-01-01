import VerifiedJudgeKr.Basic

/-!
# 의료인 자격정지·면허취소: 의료법 제8조·제17조·제27조·제33조·제64조~제66조 (명제 규칙)

조문 원문은 싣지 않는다. 참조와 확인 상태는 `docs/med66/rules.json`의 `statutes`와 `docs/med66/rules_notes.md`에 있다.
현행은 법률 제22106호(2026. 10. 20. 공포)까지 반영된 legalize-kr 판이다. 2007. 4. 11. 법률 제8366호 전의 조문
(제8조·제18조·제19조의2·제25조·제30조·제52조·제53조)은 원문을 보지 못했고 판결문의 인용과 부칙으로만 확인했다.

세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. `none`은 "판결문이 말하지 않음"이다.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `rules.json`의 `evaluative`): `Assessments`에만 쓴다.
3. **법령 규칙**(이 파일의 `def`). 판례에서 온 것은 `[법리]`로 표시하고 출처를 `rules.json`의 `doctrines`에 적는다.

`none`에서 결론이 나오지 않게, 결론으로 쓰는 술어의 부정은 `some …`인 사실이 있어야만 증명된다
(판례의 theorem은 모든 `w`에 대한 것이고, 전제에 `= none`을 두지 않는다).

## 다루지 않는 것

제8조 제1호~제3호와 제65조 제1항 제2호의2·제3호·제6호·제7호(재교부자의 재위반, 면허 조건, 일회용 의료기기, 무자격자 수술 등),
비대면진료(제34조의2), 재량처분의 일탈·남용(판례가 제반 사정의 종합이라고 한다), 절차 하자, 벌칙의 형량·고의, 면허 재교부 기간,
건강보험 부당이득 환수(nhi57), 의료과실 손해배상. 사람 검토 전이다.
-/

namespace VJK.Admin.MedicalLicense

/-! ## 원자 사실의 어휘 -/

/-- 자격정지 처분이 든 사유(제66조 제1항, 2007. 4. 11. 전 제53조 제1항). 옛 조문은 호 번호가 달라 뜻으로 나눈다. -/
inductive SuspGround
  /-- 제1호: 품위를 심하게 손상시키는 행위. -/
  | dignity
  /-- 제2호: 개설자가 될 수 없는 자에게 고용되어 의료행위. -/
  | hired
  /-- 제3호: 진단서·검안서·증명서 거짓 작성 교부, 진료기록부 거짓 작성. -/
  | falseDoc
  /-- 구 제5호(2007. 4. 11. 전 제53조 제1항 제4호): 의료인 아닌 자에게 의료행위를 하게 하거나 의료인에게 면허 밖 의료행위를
  하게 함. 2020. 12. 29. 법률 제17787호로 삭제(2021. 3. 30. 시행). -/
  | delegate
  /-- 제4호: 제20조(태아 성 감별 금지) 위반. 2009. 12. 31. 법률 제9906호부터. -/
  | fetal
  /-- 제6호: 의료기사 아닌 자에게 의료기사 업무를 하게 하거나 의료기사에게 업무 범위를 벗어나게 함. -/
  | technician
  /-- 제7호: 관련 서류 위조·변조나 속임수 등 부정한 방법으로 진료비 거짓 청구. -/
  | falseClaim
  /-- 제9호: 경제적 이익등(리베이트)을 받음. -/
  | kickback
  /-- 제10호(전에는 제8호·제7호·제6호): 그 밖에 이 법 또는 이 법에 따른 명령 위반. -/
  | other
  deriving Repr, DecidableEq

/-- 위반행위를 한 사람(사실). -/
inductive Actor
  /-- 처분을 받은 의료인 자신. -/
  | self
  /-- 그의 종업원·사용인. -/
  | employee
  deriving Repr, DecidableEq

/-- 의료인이 시킨 상대(사실). -/
inductive Helper
  /-- 의료인도 의료기사도 아닌 사람(간호조무사, 무자격 종업원 등). -/
  | layperson
  /-- 의료기사(방사선사, 물리치료사, 치과위생사 등). -/
  | technician
  /-- 의료인(간호사 등). -/
  | medic
  deriving Repr, DecidableEq

/-- 문서의 종류(사실). -/
inductive DocKind
  /-- 진단서·검안서·증명서. -/
  | certificate
  /-- 처방전. 2020. 2. 28.부터 제17조의2(법률 제16555호), 그 전에는 제17조 제1항. -/
  | prescription
  deriving Repr, DecidableEq

/-- 형사재판에서 선고된 형(사실). -/
inductive Sentence
  /-- 벌금 이하. -/
  | fine
  /-- 금고 이상의 형의 선고유예. -/
  | deferred
  /-- 금고 이상의 형의 집행유예. -/
  | suspended
  /-- 금고 이상의 실형. -/
  | served
  deriving Repr, DecidableEq

/-- 처분사유에 관한 형사 공소의 경과(사실). -/
inductive Prosecution
  /-- 공소가 제기되지 않았다고 인정되었다. -/
  | never
  /-- 공소제기일. 처분 때 재판이 확정되지 않았다. -/
  | pending (indicted : Date)
  /-- 공소제기일과 재판 확정일. -/
  | final (indicted closed : Date)
  deriving Repr, DecidableEq

/-- 거짓 진료비 청구로 형을 받은 사람(사실). -/
inductive Convicted
  /-- 의료기관 개설자인 자연인. -/
  | opener
  /-- 의료기관을 개설한 법인의 대표자. -/
  | corpRep
  deriving Repr, DecidableEq

/-- 진료에 관한 기록의 종류(사실). 이름은 의료법 시행규칙 제15조 제1항 각 호와 판결문이 부른 대로다. -/
inductive RecordKind
  /-- 제1호 환자 명부. -/
  | patientList
  /-- 제2호 진료기록부. -/
  | chart
  /-- 제3호 처방전. -/
  | prescription
  /-- 제4호 수술기록. -/
  | surgery
  /-- 제5호 검사소견기록. -/
  | labReport
  /-- 제6호 방사선사진 및 그 소견서. -/
  | radiograph
  /-- 제7호 간호기록부. -/
  | nursing
  /-- 제8호 조산기록부. -/
  | midwifery
  /-- 제9호 진단서 등의 부본. -/
  | certificateCopy
  /-- 초음파 검사 사진. 어느 호에도 이름이 없다. 방사선사진으로 볼지는 여기서 정하지 않는다(`RecordListed`). -/
  | ultrasound
  deriving Repr, DecidableEq

/-- 의료유사업자의 자격(사실, 제81조 제1항). -/
inductive QuasiMedic
  /-- 침사. -/
  | acupuncturist
  /-- 구사(뜸). -/
  | moxibustionist
  /-- 접골사. -/
  | bonesetter
  deriving Repr, DecidableEq

/-- 의료유사업자가 한 시술(사실). -/
inductive QuasiAct
  /-- 환자의 경혈에 침을 놓았다. -/
  | needle
  /-- 환자의 경혈에 뜸을 놓았다(구 시술). -/
  | moxa
  /-- 접골 시술. -/
  | bone
  deriving Repr, DecidableEq

/-- 문서를 건네받은 사람(사실). -/
inductive Receiver
  /-- 환자. -/
  | patient
  /-- 환자가 아닌 사람(교도관 등). -/
  | other
  deriving Repr, DecidableEq

/-- 국가가 한 제재의 종류(사실). -/
inductive Sanction
  /-- 형사재판에서 선고된 형. -/
  | criminal
  /-- 의료인 면허의 취소·자격정지 처분. -/
  | license
  /-- 의료기관에 대한 처분(개설 허가 취소, 업무정지, 과징금). -/
  | clinic
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실(`none`은 판결문이 말하지 않음), `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  -- 처분
  /-- 다투는 처분을 한 날. -/
  dispDate : Option Date
  /-- 처분사유(위반행위)가 발생한 날. 여러 날이면 그 쟁점에서 따지는 날. -/
  actDate : Option Date
  /-- 자격정지 처분이 든 사유. -/
  ground : Option SuspGround
  /-- 처분사유에 관한 공소의 경과. -/
  prosecution : Option Prosecution
  -- 위반행위
  /-- 위반행위를 한 사람. -/
  actor : Option Actor
  /-- 처분을 받은 의료인이 그 상대에게 그 행위를 하도록 시켰다. -/
  ordered : Option Bool
  /-- 시킨 상대. -/
  helper : Option Helper
  /-- 하지 않은 진료·검사·투약·내원을 한 것처럼 거짓으로 꾸며 진료비(요양급여비용 포함)를 청구했다. 착오로 잘못 청구한 것은
  여기에 들지 않는다. -/
  billedUnperformed : Option Bool
  /-- 진료기록부등에 사실이 아닌 내용을 알면서 적었다. 오기·오진은 들지 않는다. -/
  chartFalse : Option Bool
  /-- 내준 문서에 넣은 병명이 그때 진료기록부에 적혀 있지 않았다. 적을 의무가 있었는지는 말하지 않는다. -/
  certUncharted : Option Bool
  /-- 의료기관 개설자가 될 수 없는 자에게 고용되어 의료행위를 했다. -/
  hiredByUnqualified : Option Bool
  /-- 태아의 성 감별을 목적으로 진찰·검사했다(성감별행위). -/
  fetalSex : Option Bool
  /-- 태아의 성별을 임신부나 가족 등에게 알려 주었다. -/
  fetalTold : Option Bool
  -- 문서(제17조, 제17조의2, 2007. 4. 28. 전 제18조 제1항)
  /-- 작성해 내준 문서의 종류. -/
  docKind : Option DocKind
  /-- 문서를 내준 의사가 대상자로 적힌 환자를 (대면이든 통화든) 진찰했는지. `some false`는 진찰한 일이 전혀 없다는 인정이다.
  남의 이름이나 허무인 이름을 적은 경우는 아래 두 필드에 적는다. -/
  examined : Option Bool
  /-- 진찰한 사람이 아닌 다른 사람의 이름을 대상 환자로 적었다. -/
  otherName : Option Bool
  /-- 대상 환자로 적힌 사람이 실제로 존재하지 않는다(허무인). -/
  fictitious : Option Bool
  /-- 그 문서를 내줄 때의 진찰이 전화 통화만으로 이루어졌다. -/
  phoneOnly : Option Bool
  /-- 그 전에 그 의사가 환자를 대면하여 진찰한 적이 있다. -/
  seenBefore : Option Bool
  /-- 전화 통화 때 그 의사가 환자의 특성·상태를 알고 있었다. `some false`는 알고 있지 않았다는 인정이다. -/
  knewPatient : Option Bool
  /-- 문서의 작성명의(의사의 성명·면허)가 실제로 진찰하고 작성한 의사다. -/
  signerTrue : Option Bool
  /-- `some false`는 병명·진단일·치료 내용 등을 사실이 아닌 줄 알면서 적은 것이다. 오기·오진은 들지 않는다. -/
  contentTrue : Option Bool
  /-- 진료 중이던 환자가 최종 진료 때부터 48시간 안에 사망하여 내준 진단서나 증명서다(검안서는 들지 않는다). -/
  within48h : Option Bool
  /-- 진찰한 의사가 부득이한 사유로 내줄 수 없어 같은 의료기관의 다른 의사가 진료기록부에 따라 내준 문서다. -/
  chartSubstitute : Option Bool
  /-- 제17조의2 제2항(2020. 2. 28.부터)의 대리수령 사유가 있는 처방전이다. -/
  proxyCase : Option Bool
  -- 결격·면허취소
  /-- 유죄로 인정된 죄 가운데 당시 제8조가 열거한 의료 관련 법령 위반죄가 있다. -/
  medLawCrime : Option Bool
  /-- 선고된 형. 의료 관련 범죄가 다른 죄와 함께 유죄로 인정되었으면 의료 관련 범죄에 선고된 형을 적는다. 여러 죄에 하나의 형이
  선고되었으면 그 형이다. 의료 관련 범죄에는 벌금만 따로 선고되었으면 `fine`이다. -/
  sentence : Option Sentence
  /-- 그 형이 확정된 날. -/
  sentenceFinal : Option Date
  /-- 그 범죄를 저지른 날(2023. 11. 20. 전후를 가른다). -/
  crimeDate : Option Date
  /-- 의료행위 중 형법 제268조의 죄(업무상과실치사상)를 범한 것이다. -/
  medNegligence : Option Bool
  /-- 처분 전에 형의 집행이 끝났거나 집행유예 기간이 지났다. -/
  disqEnded : Option Bool
  /-- 파산선고를 받은 날. -/
  bankruptOn : Option Date
  /-- 처분 때 복권되었다. -/
  restored : Option Bool
  /-- 거짓이나 부정한 방법으로 국가시험 응시자격을 인정받거나 국가시험에 합격했다. -/
  examFraud : Option Bool
  /-- 자격정지 처분 기간 중에 의료행위를 했다. -/
  practicedSuspended : Option Bool
  /-- 받은 자격정지 처분의 횟수. -/
  suspensionCount : Option Nat
  /-- 면허(면허증)를 다른 사람에게 빌려주었다. -/
  lentLicense : Option Bool
  -- 의료기관의 중복 개설·운영(제33조 제8항, 2007. 4. 11. 전 제30조 제2항)
  /-- 그 행위가 있던 날(기간이면 그 안의 한 날). -/
  clinicDate : Option Date
  /-- 의료인이 자기 이름으로 의료기관을 개설하고 있다. -/
  ownClinic : Option Bool
  /-- 같은 의료인이 다른 사람 이름으로 또 다른 의료기관을 열게 하거나 그 경영에 관여했다. -/
  secondClinic : Option Bool
  /-- 같은 의료인이 자기 이름으로 둘째 의료기관을 또 개설했다. -/
  ownSecond : Option Bool
  /-- 둘 이상의 의료인 면허를 가진 사람이 한 장소에 면허 종별에 따른 의원급 의료기관을 함께 연 것이다(제33조 제8항 단서). -/
  dualSamePlace : Option Bool
  /-- 그 다른 의료기관이나 지배·관리했다는 의료기관 가운데 의료법인 이름으로 개설된 것이 있다. `some false`는 모두 자기나 다른 의료인 이름이라는
  것이다. 사단법인 등 다른 법인 이름이면 적지 않는다(판례가 말하지 않았다). -/
  secondCorp : Option Bool
  /-- 그 다른 의료기관에서 자신이 직접 의료행위를 했다. -/
  practicedSecond : Option Bool
  /-- 그 다른 의료기관에서 자기 주관 아래 무자격자에게 의료행위를 하게 했다. -/
  laySecond : Option Bool
  -- 의료기관에 대한 제재(제64조 제1항 제8호, 제66조 제3항)
  /-- 거짓 진료비 청구가 범죄사실에 들어 있는 유죄판결을 받은 사람. -/
  convicted : Option Convicted
  /-- 그 범죄사실의 거짓 청구가 처분을 받은 바로 그 의료기관을 운영하며 한 것이다. 그 청구를 한 날은 `actDate`에 적는다. -/
  billedHere : Option Bool
  /-- 의료기관 개설자(공동개설자 포함) 한 사람이 제66조 제1항 제7호로 받은 자격정지 기간의 첫날. -/
  openerSuspFrom : Option Date
  /-- 그 기간의 끝날. -/
  openerSuspTo : Option Date
  /-- 그 사람이 `clinicDate`에 그 의료기관의 (공동)개설자였다. -/
  stillOpener : Option Bool
  -- 평가적 원시 술어
  /-- [평가] 품위를 심하게 손상시키는 행위로서 시행령이 정한 범위에 든다(제66조 제1항 제1호·제2항). -/
  dignityHarm : Prop
  /-- [평가] 시킨 그 행위가 의료행위(의료인이 하지 않으면 보건위생상 위해가 생길 우려가 있는 행위)다. -/
  medicalAct : Prop
  /-- [평가] 처분을 받은 의료인 자신의 행위가 면허된 것 이외의 의료행위다(제27조 제1항). -/
  beyondLicense : Prop
  /-- [평가] 둘 이상의 의료기관의 존폐·자금·인력·성과 귀속 등을 의사결정하고 실질적으로 지배·관리했다. -/
  dominates : Prop
  /-- [평가] 외형만 갖춘 의료법인을 1인 1기관 원칙을 피하는 탈법 수단으로 악용했다. -/
  corpAbused : Prop
  /-- [평가] 그 밖의 의료법 조항이나 명령을 위반했다. -/
  otherBreach : Prop
  -- 2027-01에 더한 사실(판결문이 말하지 않으면 none)
  /-- 처분이 보존하지 않았다고 든 기록의 종류. -/
  recordKind : Option RecordKind := none
  /-- 그 기록을 보존기간 안에 보존하지 않았다. -/
  notKept : Option Bool := none
  /-- 시술한 의료유사업자가 가진 자격(둘 이상이면 적지 않는다). -/
  quasiMedic : Option QuasiMedic := none
  /-- 그가 한 시술. -/
  quasiAct : Option QuasiAct := none
  /-- 문서에 의사 자신이 직접 처방·조제한 의약품임을 나타냈다. -/
  selfDispensedNote : Option Bool := none
  /-- 처방전 형식이고 '환자보관용'이라고 표기했다. -/
  patientCopyForm : Option Bool := none
  /-- 교정시설 밖에서 조제한 의약품을 교정시설에 반입하는 데 쓰는 문서다. -/
  forPrison : Option Bool := none
  /-- 문서를 건네받은 사람. -/
  handedTo : Option Receiver := none
  /-- 같은 행위로 먼저 받은 제재. -/
  earlierSanction : Option Sanction := none
  /-- 같은 행위로 뒤에 받은(다투는) 제재. -/
  laterSanction : Option Sanction := none
  -- 2027-01 강도 점검에서 더한 것
  /-- 그 다른 의료기관을 자신이 다른 의료인의 이름으로 개설했다(개설 신고를 했다). 이미 있던 남의 의료기관의 경영에 관여한 것만으로는
  적지 않는다. -/
  openedSecond : Option Bool := none
  /-- 처분청이 그 부정한 면허 취득(`examFraud`)을 이유로 스스로 면허를 취소했다. -/
  revokedForFraud : Option Bool := none
  /-- [평가] 개정 전 법령의 존속에 대한 그 사람의 신뢰가 개정 법령의 적용에 관한 공익상의 요구보다 더 보호가치가 있다. -/
  relianceOutweighs : Prop := False

/-- 모델의 바탕. 아무것도 말하지 않은 세계. -/
def World.base : World where
  dispDate := none
  actDate := none
  ground := none
  prosecution := none
  actor := none
  ordered := none
  helper := none
  billedUnperformed := none
  chartFalse := none
  certUncharted := none
  hiredByUnqualified := none
  fetalSex := none
  fetalTold := none
  docKind := none
  examined := none
  otherName := none
  fictitious := none
  phoneOnly := none
  seenBefore := none
  knewPatient := none
  signerTrue := none
  contentTrue := none
  within48h := none
  chartSubstitute := none
  proxyCase := none
  medLawCrime := none
  sentence := none
  sentenceFinal := none
  crimeDate := none
  medNegligence := none
  disqEnded := none
  bankruptOn := none
  restored := none
  examFraud := none
  practicedSuspended := none
  suspensionCount := none
  lentLicense := none
  clinicDate := none
  ownClinic := none
  secondClinic := none
  ownSecond := none
  dualSamePlace := none
  secondCorp := none
  practicedSecond := none
  laySecond := none
  convicted := none
  billedHere := none
  openerSuspFrom := none
  openerSuspTo := none
  stillOpener := none
  dignityHarm := False
  medicalAct := False
  beyondLicense := False
  dominates := False
  corpAbused := False
  otherBreach := False

/-- 값이 적혀 있고 조건을 만족한다. `none`이면 거짓이다. -/
def Known {α : Type} (o : Option α) (p : α → Prop) : Prop := ∃ a, o = some a ∧ p a

/-! ## 기간 계산 -/

/-- `YYYYMMDD` 날짜의 일련번호(그레고리력). 일수 차이를 구하는 데만 쓴다. -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

def leapYear (y : Nat) : Bool := y % 4 = 0 && (y % 100 != 0 || y % 400 = 0)

/-- `n`년 뒤의 같은 날. 2월 29일인데 그 해에 없으면 2월 28일(민법 제160조 제3항). -/
def addYears (d : Date) (n : Nat) : Date :=
  let e := d + n * 10000
  if d % 10000 = 229 ∧ leapYear (e / 10000) = false then e - 1 else e

/-! ## 자격정지의 처분시효: 제66조 제6항 (2016. 5. 29. 법률 제14220호 신설·시행)

부칙 제3조는 시행 전에 생긴 사유에도 같은 5년·7년과 공소 중 불산입을 둔다. 그래서 시행일 이후의 처분이면
사유가 언제 생겼든 시효가 있다. 시행 전의 처분에는 시효가 없었다(부칙 제4조).
초일은 넣지 않는다(민법 제157조). 끝날에 한 처분은 시효 안이다. -/

/-- 시효 기간(년). 제5호·제7호는 7년, 나머지는 5년. 제5호는 2021. 3. 30. 삭제되어 그 뒤의 행위는 다른 호(5년)다. -/
def limitYears (g : SuspGround) (act : Date) : Nat :=
  match g with
  | .falseClaim => 7
  | .delegate => if act < 20210330 then 7 else 5
  | _ => 5

/-- 기간의 끝날 `e`(일련번호)와 공소 경과로 보아 처분일 `d`(일련번호)에 시효가 지났다.
공소제기일부터 확정일까지는 두 날을 다 넣어 뺀다. 이미 지난 뒤의 공소제기는 시효를 되살리지 않는다. -/
def Lapsed (e d : Nat) : Prosecution → Prop
  | .never => e < d
  | .pending i => e < dayNum i ∧ e < d
  | .final i f =>
    (e < dayNum i ∧ e < d) ∨ (dayNum i ≤ e ∧ dayNum f ≤ d ∧ e + (dayNum f + 1 - dayNum i) < d)

/-- 처분시효가 지나 자격정지를 할 수 없다. 처분일·행위일·사유·공소 경과를 모두 알아야 선다. -/
def TimeBarred (w : World) : Prop :=
  ∃ a d g p, w.actDate = some a ∧ w.dispDate = some d ∧ w.ground = some g ∧ w.prosecution = some p ∧
    20160529 ≤ d ∧ Lapsed (dayNum (addYears a (limitYears g a))) (dayNum d) p

/-- 처분시효에 걸리지 않는다. 시행 전의 처분이거나, 공소와 관계없이 기간 안이거나, 공소 기간을 빼면 기간 안이다. -/
def WithinLimit (w : World) : Prop :=
  ∃ a d g, w.actDate = some a ∧ w.dispDate = some d ∧ w.ground = some g ∧
    (d < 20160529 ∨ dayNum d ≤ dayNum (addYears a (limitYears g a)) ∨
      ∃ p, w.prosecution = some p ∧ ¬ Lapsed (dayNum (addYears a (limitYears g a))) (dayNum d) p)

/-! ## 직접 진찰: 제17조 제1항, 제17조의2 제1항 (2007. 4. 28. 전 제18조 제1항 "자신이 진찰") -/

/-- 전화 통화만의 처방을 따지는 시기. 2020. 2. 24. 무렵 시작된 한시적 비대면진료 허용(감염병예방법 등, 원문 확인하지 못함)과
2026. 12. 24. 시행된 비대면진료 규정(제34조의2, 법률 제21238호) 아래의 전화 진찰은 다루지 않는다. -/
def PhoneRuleEra (w : World) : Prop := Known w.actDate (· < 20200224)

/-- 진찰하지 않은 사람을 대상 환자로 적었거나, 전화만으로 진찰한 것이 진찰이라고 할 수 없다. 단서가 미치지 않는 갈래다.
* [법리 named_patient, fictitious_patient] 다른 사람 이름(2011도14690)이나 허무인 이름(2020도13899)을 대상자로 적었다.
* [법리 phone_exam] 전화 통화만으로 진찰했고, 그 전에 대면하여 진찰한 적이 없으며, 환자의 상태를 알고 있지도 않았다(2014도9607).
  그 판결은 "대면하고 진찰하여 환자의 특성이나 상태 등에 대해 이미 알고 있다는 사정 등"이 전제되어야 한다고 하고, 두 사실이
  모두 없는 사안을 판단했다. 하나만 없는 경우는 판단하지 않아 세우지 않는다. 전화라는 사정만으로는 진찰하지 않은
  것이 아니다(2010도1388). 전에 본 적이 있다는 것은 필요조건일 뿐이어서, 그것으로 "진찰했다"를 끌어내지 않는다. -/
def NotThatPatient (w : World) : Prop :=
  w.otherName = some true ∨ w.fictitious = some true ∨
    (PhoneRuleEra w ∧ w.phoneOnly = some true ∧ w.seenBefore = some false ∧ w.knewPatient = some false)

/-- 문서를 내준 의사가 대상 환자를 스스로 진찰하지 않았다. -/
def NotExamined (w : World) : Prop := w.examined = some false ∨ NotThatPatient w

/-- 제17조 제1항 단서. 진단서·검안서·증명서에만 있다. 처방전에는 없다. -/
def Proviso17 (w : World) : Prop :=
  w.docKind = some .certificate ∧ (w.within48h = some true ∨ w.chartSubstitute = some true)

/-- 본문 위반: 직접 진찰하지 않고 문서를 작성해 내주었다. 예외는 여기서 보지 않는다. -/
def Breach17Body (w : World) : Prop := (∃ k, w.docKind = some k) ∧ NotExamined w

/-- 제17조의2 제2항의 대리수령 특례가 걸리지 않는다: 진단서 등이거나, 2020. 2. 28. 전의 처방전이거나, 특례 사유가 없다고
인정되었다. 특례가 진찰까지 면하는지는 조문에서 분명하지 않아("제1항에도 불구하고") 위반을 세우지 않는 쪽으로 두었다. -/
def NoProxy (w : World) : Prop :=
  w.docKind = some .certificate ∨ Known w.actDate (· < 20200228) ∨ w.proxyCase = some false

/-- 직접 진찰 의무를 위반했다. 단서는 진찰하지 않은 갈래에만 미치고, 판결문이 단서 사정을 말하지 않으면
진단서 등의 위반은 서지 않는다(본문 위반까지만 선다). -/
def Breach17 (w : World) : Prop :=
  (∃ k, w.docKind = some k) ∧ NoProxy w ∧ (NotThatPatient w ∨ (w.examined = some false ∧ ¬ Proviso17 w))

/-! ## 의료기관의 중복 개설·운영: 제33조 제8항

2012. 8. 2. 시행 법률 제11252호가 "개설"에 "운영"을 더했다. 그 전에는 하나의 의료기관만 개설할 수 있다는 규정이었다. -/

/-- [법리 dup_open] 중복 개설: 자기 이름으로 의료기관을 연 의료인이 자신이 다른 의료인 이름으로 개설한 의료기관에서 직접 의료행위를 하거나
자기 주관 아래 무자격자에게 의료행위를 하게 했다(2003도256, 2006도4652, 2018도3672. 약국은 98도2119). 경영 관여만으로는 아니고,
자신이 개설하지 않은 남의 의료기관에서 진료한 것도 아니다(`openedSecond`).
[법리 dup_same_place] 개설 신고가 따로 되어 있으면 같은 장소에서 사실상 하나의 의원처럼 운영되었어도 같다(2006도4652). 그래서 장소는 묻지 않는다.
다른 의료기관이 의료인 이름으로 열린 경우에만 선다(`secondCorp = some false`). 2003도256은 다른 의사 이름의 의원이었다.
2020도949는 중복 개설을 "다른 의료인 등의 명의"로 연 의료기관의 일로 풀이하면서, 의료법인 이름의 의료기관이 끼면 그 법인을
탈법 수단으로 악용한 사정이 더 있어야 제33조 제8항 위반이라고 했다. 의료법인 이름의 의료기관에서 직접 의료행위를 한 경우를
판단한 판결을 보지 못해, `corpAbused`가 있어도 중복 개설로는 세우지 않는다(중복 운영은 `DupOperate`). -/
def DupOpen (w : World) : Prop :=
  w.ownClinic = some true ∧ w.openedSecond = some true ∧ w.secondCorp = some false ∧
    (w.practicedSecond = some true ∨ w.laySecond = some true)

/-- [법리] 중복 운영: 둘 이상의 의료기관의 운영을 실질적으로 지배·관리했다(2016도11407, 2018도3672). 2012. 8. 2.부터.
다른 의료기관이 의료법인 이름이면 그 법인을 탈법 수단으로 악용했다는 사정이 더 있어야 한다(2020도949).
누구 이름인지 모르면 서지 않는다. 자기 이름의 의료기관이 있을 것은 요건이 아니다.
단서(복수면허자의 한 장소 개설)에 해당하지 않는다는 인정도 있어야 한다. -/
def DupOperate (w : World) : Prop :=
  Known w.clinicDate (20120802 ≤ ·) ∧ w.dominates ∧ w.dualSamePlace = some false ∧
    (w.secondCorp = some false ∨ (w.secondCorp = some true ∧ w.corpAbused))

/-- 중복 개설: 자기 이름으로 의료기관을 둘 열었다. 복수면허자가 한 장소에 의원급을 함께 여는 것은 2009. 1. 30.부터
허용된다(제33조 제8항 단서, 법률 제9386호 부칙 제1조 단서). -/
def DupOwn (w : World) : Prop :=
  w.ownClinic = some true ∧ w.ownSecond = some true ∧
    (Known w.clinicDate (· < 20090130) ∨ w.dualSamePlace = some false)

/-- 제33조 제8항(구 제30조 제2항) 위반. -/
def DupClinic (w : World) : Prop := DupOpen w ∨ DupOwn w ∨ DupOperate w

/-! ## 자격정지 사유: 제66조 제1항 (2007. 4. 11. 전 제53조 제1항) -/

/-- 처분을 받은 의료인 자신의 행위다. [법리] 종업원의 위반으로 양벌규정에 따라 벌을 받은 것만으로는 자격정지 사유가
아니다(2004두824). 종업원에게 시켰으면 자신의 행위다. -/
def OwnAct (w : World) : Prop :=
  w.actor = some .self ∨ (w.actor = some .employee ∧ w.ordered = some true)

/-- 제3호: 진단서·검안서·증명서를 거짓으로 작성해 내주었거나 진료기록부등을 거짓으로 작성했다.
내용이 거짓인 진단서와 [법리] 작성명의가 거짓인 진단서(2011두4794, 2006두20570)가 든다. 진찰하지 않았다는 것만으로는
여기에 넣지 않았다(제17조 위반이다). 처방전은 이 호의 문서가 아니다. -/
def FalseDoc (w : World) : Prop :=
  (w.docKind = some .certificate ∧ w.contentTrue = some false) ∨
  (w.docKind = some .certificate ∧ w.signerTrue = some false) ∨
  w.chartFalse = some true

/-- 구 제5호(구 제53조 제1항 제4호): 의료인 아닌 사람(의료기사 포함)에게 의료행위를 하게 했다.
의료인에게 면허 밖의 행위를 하게 한 경우는 옮기지 않았다. -/
def Delegated (w : World) : Prop :=
  w.ordered = some true ∧ (w.helper = some .layperson ∨ w.helper = some .technician) ∧ w.medicalAct

/-- [법리 chart_duty] 진료기록부 기재 의무 위반: 진료기록부에 적혀 있지 않은 병명을 넣어 진단서를 내주었다(92누2141, 구 제21조 제1항).
새 병명을 알았으면 진단서를 내주기 전에 진료기록부에 적어야 한다는 것이 그 판결의 법리다. 진단서를 내준 경우에만 선다.
그 밖의 기재 누락은 사실에서 끌어내지 않는다(`otherBreach`). -/
def ChartDutyBreach (w : World) : Prop := w.docKind = some .certificate ∧ w.certUncharted = some true

/-- 처분이 든 사유에 해당하는 행위가 있다.
* 제9호는 2010. 11. 28. 시행 법률 제10325호의 금지 뒤 행위에만 선다.
* 제6호(의료기사)는 이 영역의 판결에 쟁점이 없어 `otherBreach`로 받는다.
* 제1호는 "심하게" 손상시켰다는 평가를 받는다. 시행령의 유형에 든다고 곧바로 심한 손상은 아니다(2026두30919). 거짓 청구를
  품위손상으로 본 판결(92누2141)이 있지만 사실에서 끌어내지 않는다.
* 구 제5호는 2021. 3. 30. 전의 행위에만, 그 뒤에는 제27조 제5항 위반으로 제10호가 선다.
* 태아 성감별은 2009. 12. 31.부터 제4호이고 그 전에는 [법리] "이 법 위반"으로도 정지할 수 있었다(2001두953). 성별 고지는
  2009. 12. 31. 전의 것만 옮겼다. 그 뒤의 주수 제한을 보지 못했고, 2024. 12. 20. 고지 금지가 없어졌다(법률 제20593호). -/
def GroundMet (w : World) : SuspGround → Prop
  | .dignity => w.dignityHarm
  | .hired => w.hiredByUnqualified = some true
  | .falseDoc => FalseDoc w
  | .fetal => Known w.actDate (20091231 ≤ ·) ∧ w.fetalSex = some true
  | .delegate => Known w.actDate (· < 20210330) ∧ Delegated w
  | .technician => w.otherBreach
  | .falseClaim => w.billedUnperformed = some true
  | .kickback => Known w.actDate (20101128 ≤ ·) ∧ w.otherBreach
  | .other => Breach17 w ∨ DupClinic w ∨ w.beyondLicense ∨ ChartDutyBreach w ∨
      (Known w.actDate (20210330 ≤ ·) ∧ Delegated w) ∨
      ((Known w.actDate (· < 20091231) ∨ Known w.dispDate (· < 20091231)) ∧
        (w.fetalSex = some true ∨ w.fetalTold = some true)) ∨
      w.otherBreach

/-- 자격정지 사유가 있다. 재량권 일탈·남용과 시효는 여기에 넣지 않는다. -/
def SuspGroundMet (w : World) : Prop := OwnAct w ∧ ∃ g, w.ground = some g ∧ GroundMet w g

/-! ## 결격과 면허취소: 제8조, 제65조 제1항 (2007. 4. 11. 전 제52조 제1항)

처분 때의 법을 적용한다([법리] 2001두274).

| 처분일 | 형에 의한 결격 | 파산 | 취소 |
|---|---|---|---|
| 2000. 1. 12. 전 | 의료 관련 범죄로 금고 이상, 또는 모든 죄로 금고 이상이고 집행이 안 끝난 동안 | 결격 | 할 수 있다 |
| 2000. 1. 12.부터 | 의료 관련 법령 위반죄로 금고 이상 | 결격 | 하여야 한다 |
| 2023. 11. 20.부터(범행도 그 뒤) | 모든 죄(의료행위 중 업무상과실치사상 제외), 선고유예 포함 | 결격 아님 | 하여야 한다 |

2000. 1. 12.은 공포일이다. 개정법 부칙을 보지 못했고, 2001두274가 2000. 2. 2. 처분에 개정법을 적용한 데서 그날 이후로
정했다. 파산 결격이 없어진 날(현행 제8조에는 없다)도 확인하지 못해, 2007. 4. 11.부터의 처분에는 세우지 않는다. -/

/-- 금고 이상의 형을 선고받았다. [법리 suspended_sentence] 집행유예도 들어간다(97누18042, 2021두62171). 선고유예는 형의 선고가 아니다. -/
def ImprisonmentGiven (w : World) : Prop := w.sentence = some .suspended ∨ w.sentence = some .served

/-- 처분일 `d` 전에 형이 확정되었다. -/
def FinalBy (w : World) (d : Date) : Prop := Known w.sentenceFinal (· ≤ d)

/-- 형의 선고에 의한 결격사유가 생겼다(처분일 `d`의 법). [법리 real_concurrence, ideal_concurrence] 비의료범죄와 경합범·상상적 경합으로
하나의 형을 받아도 같다(2007두10051, 2020두32364). 2007두10051은 의료 관련 범죄의 처단형이 금고 이상임을 객관적으로 알 수 있을 것을 든다.
하나의 징역형이 선고되었으면 그렇다(`sentence`의 설명). 2000. 1. 12. 전에는 일반범죄이면 형의 집행이 끝나지 않은 동안에만 취소할 수 있었고,
의료 관련 범죄이면 끝났는지를 묻지 않았다(97누18042가 인용한 구 제52조 제1항 제1호·제2호). 그래서 `medLawCrime`은 유죄로 인정된 죄 가운데 하나라도 있으면 된다. -/
def DisqByCrime (w : World) (d : Date) : Prop :=
  FinalBy w d ∧
  ((d < 20000112 ∧ ImprisonmentGiven w ∧ (w.medLawCrime = some true ∨ w.disqEnded = some false)) ∨
   (20000112 ≤ d ∧ w.medLawCrime = some true ∧ ImprisonmentGiven w) ∨
   (20231120 ≤ d ∧ Known w.crimeDate (20231120 ≤ ·) ∧ w.medNegligence = some false ∧
     (ImprisonmentGiven w ∨ w.sentence = some .deferred)))

/-- 파산선고를 받고 복권되지 않았다(구 제8조 제1항 제4호의 문언 그대로다). 조문은 면책결정이 없는 것으로 확정될 것을 말하지 않고,
2001두274도 그런 요건을 더하지 않았다. -/
def DisqByBankruptcy (w : World) (d : Date) : Prop :=
  d < 20070411 ∧ Known w.bankruptOn (· ≤ d) ∧ w.restored = some false

/-- 제65조 제1항 제1호 "제8조 각 호의 어느 하나에 해당하게 된 경우".
[법리 occurred_once] 결격사유가 생긴 사실이 있으면 되고 처분 때까지 이어질 필요가 없다(2021두62171. 같은 문구의 다른 법률은 2016두46175,
2021두62287). 그래서 `disqEnded`를 묻지 않는다. -/
def Disqualified (w : World) (d : Date) : Prop := DisqByCrime w d ∨ DisqByBankruptcy w d

/-- [법리 law_at_disposition] 2000. 1. 12. 개정으로 불리해진 법(필요적 취소)을 적용한다. 경과규정이 달리 정하지 않았으면 처분 때의 법이고,
사유가 그 전에 생겼어도 아직 끝나지 않았으면 같다. 다만 옛 법의 존속에 대한 신뢰가 공익보다 더 보호가치 있으면 적용이 제한될 수
있다(97누13818, 2001두274 s9). 그래서 사유가 개정 전에 생긴 때(`since`)에는 그런 신뢰가 아니라는 판단을 요구한다.
법률 제6157호 부칙은 구 제52조의 개정을 공포한 날부터 시행하고(제1조 단서) 전에 생긴 결격사유에 관한 경과규정을 두지 않았다. -/
def NewLawApplies (w : World) (since : Option Date) : Prop :=
  Known since (20000112 ≤ ·) ∨ ¬ w.relianceOutweighs

/-- 취소하여야 하는 사유(제65조 제1항 단서, 2007. 4. 11. 전 제52조 제1항 단서). 제1호(`Disqualified`)는 2000. 1. 12.부터, 제8호(부정한
면허 취득)는 2023. 5. 19.부터이고 그 전에 부정하게 취득한 경우에도 적용된다(법률 제19421호 부칙 제3조 제2항). -/
def MustRevoke (w : World) : Prop :=
  ∃ d, w.dispDate = some d ∧
    ((20000112 ≤ d ∧ ((DisqByCrime w d ∧ NewLawApplies w w.sentenceFinal) ∨
        (DisqByBankruptcy w d ∧ NewLawApplies w w.bankruptOn))) ∨
      (20230519 ≤ d ∧ w.examFraud = some true))

/-- 취소할 수 있는 사유(제65조 제1항 본문)와 부정한 면허 취득의 하자.
* 자격정지 기간 중 의료행위, 3회 이상 자격정지, 면허 대여.
* 태아 성감별(구 제52조 제1항 제5호): 2009. 12. 31. 법률 제9906호로 자격정지 사유로 옮겨졌다.
* [법리 fraudulent_license] 응시자격을 부정하게 인정받아 얻은 면허는 하자 있는 처분이어서 취소할 수 있다(75누123, 84누200). -/
def MayRevoke (w : World) : Prop :=
  (∃ d, w.dispDate = some d ∧
    ((d < 20000112 ∧ Disqualified w d) ∨ (d < 20091231 ∧ (w.fetalSex = some true ∨ w.fetalTold = some true)))) ∨
  w.practicedSuspended = some true ∨ Known w.suspensionCount (3 ≤ ·) ∨ w.lentLicense = some true ∨
  w.examFraud = some true

/-- 면허취소 사유가 있다. 옮기지 않은 사유가 있어(제8조 제1호~제3호, 제65조 제1항 제2호의2·제3호·제6호·제7호) 이것의 부정은
"취소 사유가 없다"가 아니다. 그래서 판례의 목표로 쓰지 않는다. -/
def RevokeGround (w : World) : Prop := MustRevoke w ∨ MayRevoke w

/-- 부정하게 얻은 면허를 처분청이 그것을 이유로 취소했고, 그 취소는 적법하다. [법리 fraudulent_license] 상대방의 부정한 방법 때문에 자격이
있는 것으로 잘못 알고 한 면허처분은 하자 있는 처분이어서 스스로 취소할 수 있고, 그 사람은 신뢰이익을 내세울 수 없어 이를 고려하지
않아도 재량권 남용이 아니다(75누123, 84누200, 84누327). 절차의 하자는 말하지 않는다. -/
def FraudRevocation (w : World) : Prop := w.examFraud = some true ∧ w.revokedForFraud = some true

/-! ## 의료기관에 대한 제재 -/

/-- 제64조 제1항 제8호와 단서: 개설 허가를 취소하거나 폐쇄를 명하여야 한다.
개설자가 거짓 진료비 청구로 금고 이상의 형을 받아 확정되었다. [법리 corp_rep] 개설자가 법인이면 대표자의 형으로 보고, 거짓 청구가
이루어진 해당 의료기관에만 한다(2019두57831). 다른 의료기관에서 한 청구이거나 어디서 했는지 모르면 서지 않는다.

이 호와 단서는 2002. 3. 30. 법률 제6686호가 구 제51조 제1항에 넣었고 공포한 날 시행했다(부칙 제1조 단서). 시행 전의 행위에
대한 처분은 종전 규정에 따르므로(부칙 제5조) 그날부터의 청구에만 선다. 2007. 4. 11. 법률 제8366호로 제64조가 되었다. -/
def MustClose (w : World) : Prop :=
  (∃ c, w.convicted = some c) ∧ w.billedHere = some true ∧ Known w.actDate (20020330 ≤ ·) ∧
    ImprisonmentGiven w ∧ ∃ d, w.dispDate = some d ∧ FinalBy w d

/-- 처분청에 재량이 없다: 법이 "하여야 한다"고 한 처분이다(제65조 제1항 단서, 제64조 제1항 단서).
[법리 no_discretion] 그런 기속행위에는 재량권 일탈·남용의 문제가 생길 여지가 없다(98두7602, 93누98, 2001두274, 2019두57831). -/
def NoDiscretion (w : World) : Prop := MustRevoke w ∨ MustClose w

/-- 제66조 제3항: 개설자가 제7호로 자격정지를 받은 기간에는 의료기관이 의료업을 할 수 없다.
[법리 co_opener] 공동개설자 한 사람이 받아도 같다(2021두58202. 거짓 청구를 한 옛 의료기관을 닫고 새로 연 의료기관이었다). 그날 그 사람이 개설자여야 한다. -/
def ClinicBarred (w : World) : Prop :=
  ∃ a b c, w.openerSuspFrom = some a ∧ w.openerSuspTo = some b ∧ w.clinicDate = some c ∧ a ≤ c ∧ c ≤ b ∧
    w.stillOpener = some true

/-! ## 2027-01에 더한 규칙

자격정지 사유(`SuspGroundMet`)에 잇지 않고 따로 둔다. 이 술어로 증명한 것은 처분사유 전체가 아니라 다툰 위반 하나다. -/

/-- 의료법 시행규칙 제15조 제1항(제22조 제2항의 위임) 각 호가 이름을 든 기록이다. -/
def RecordListed : RecordKind → Prop
  | .ultrasound => False
  | _ => True

/-- 진료기록 보존의무(제22조 제2항, 시행규칙 제15조 제1항) 위반: 각 호의 기록을 보존기간 안에 보존하지 않았다.
[법리 retention_exhaustive] 각 호는 한정적 열거다(2009구합28766 s101-s107). 그래서 이름이 없는 초음파 사진은 보존 대상이 아니다.
목록의 문언은 2008. 4. 11. 전부개정된 시행규칙에서 확인했다. 2016. 10. 6. 개정이 제6호를 "방사선 사진(영상물을 포함한다)"으로
고쳤으므로, 그 사이의 처분이 아니면 초음파 사진은 정하지 않고 평가(`otherBreach`)에 맡긴다. -/
def RetentionBreach (w : World) : Prop :=
  w.notKept = some true ∧ ∃ k, w.recordKind = some k ∧
    (RecordListed k ∨ ((∀ d, w.dispDate = some d → d < 20080411 ∨ 20161006 ≤ d) ∧ w.otherBreach))

/-- 의료유사업자의 업무(의료유사업자에 관한 규칙 제2조 제2항~제4항. 옛 이름은 간호조무사 및 의료유사업자에 관한 규칙이고, 제81조
제3항의 위임이다. 원문은 2025. 6. 20. 개정판만 보았고, 2008년의 같은 내용은 2008구합48374 s37-s39로 확인했다):
침사는 침 시술, 구사는 구 시술, 접골사는 접골 시술이다. -/
def QuasiScope : QuasiMedic → QuasiAct
  | .acupuncturist => .needle
  | .moxibustionist => .moxa
  | .bonesetter => .bone

/-- 의료유사업자가 자격 받은 것 이외의 시술을 했다. 제81조 제2항이 의료인에 관한 규정을 준용하면서 "면허"를 "자격"으로 읽게
하므로 제27조 제1항 후단(면허된 것 이외의 의료행위 금지)에 어긋난다. 처벌·제재에서 위법성이 조각되는지(사회상규)와
재량은 보지 않는다. -/
def QuasiBeyond (w : World) : Prop :=
  ∃ q a, w.quasiMedic = some q ∧ w.quasiAct = some a ∧ a ≠ QuasiScope q

/-- 제17조 제1항의 증명서다. [법리] 의사가 자신이 직접 처방·조제한 의약품임을 나타내고 '환자보관용'이라고 표기한 처방전 형식의
문서를 교정시설 반입용으로 작성했으면, 처방전이 아니라 증명서다(2014도12608 s23-s24). -/
def IsCertificate (w : World) : Prop :=
  w.docKind = some .certificate ∨
    (w.forPrison = some true ∧ w.selfDispensedNote = some true ∧ w.patientCopyForm = some true)

/-- 직접 진찰하지 않고 증명서를 작성해 내주었다(제17조 제1항 본문). [법리] 누구에게 내주었는지는 묻지 않는다. 환자가 아닌 사람에게
내주어도 된다(2014도12608 s25). 단서는 보지 않는다. -/
def CertHandedBreach (w : World) : Prop :=
  IsCertificate w ∧ NotExamined w ∧ ∃ r, w.handedTo = some r

/-- 같은 행위로 거듭 처벌받았다(헌법 제13조 제1항의 이중처벌). [법리 penal_only] 여기의 "처벌"은 범죄에 대한 국가의 형벌권 실행이고, 국가가 하는
제재나 불이익처분이 모두 드는 것은 아니다(2013두23935, 2006두4554). 행정처분과 형벌은 권력적 기초·대상·목적이 달라 함께 할 수
있다(2015두59808, 85누1002). 의료인 면허에 대한 처분은 형벌과 보호법익·목적이 다른
행정처분이다(2007두10051 s16). -/
def DoublePunished (w : World) : Prop :=
  w.earlierSanction = some .criminal ∧ w.laterSanction = some .criminal

/-! ## 규칙에 관한 일반 정리 -/

/-- 진찰하지 않은 사람을 대상으로 적은 처방전은 (대리수령 특례 전이면) 위반이다. -/
theorem breach17_of_prescription (w : World) {a : Date} (hk : w.docKind = some .prescription)
    (ha : w.actDate = some a) (hd : a < 20200228) (h : NotThatPatient w) : Breach17 w :=
  ⟨⟨_, hk⟩, Or.inr (Or.inl ⟨a, ha, hd⟩), Or.inl h⟩

/-- 대면하여 그 환자를 진찰했으면(통화만이 아니면) 위반이 아니다. -/
theorem not_breach17_of_examined (w : World) (he : w.examined = some true) (hp : w.phoneOnly = some false)
    (ho : w.otherName = some false) (hf : w.fictitious = some false) : ¬ Breach17 w := by
  rintro ⟨_, _, h⟩
  simp [NotThatPatient, he, hp, ho, hf] at h

/-- 다른 사람의 행위이고 시킨 일도 없으면 자격정지 사유가 없다(2004두824). -/
theorem no_ground_of_employee (w : World) (ha : w.actor = some .employee) (ho : w.ordered = some false) :
    ¬ SuspGroundMet w := by
  rintro ⟨h, _⟩
  simp [OwnAct, ha, ho] at h

/-- 2012. 8. 2. 전에는 다른 의료기관에서 직접 의료행위를 하지도, 무자격자에게 하게 하지도 않았으면
경영에 관여했어도 중복 개설이 아니다(2003도256). -/
theorem not_dup_before2012 (w : World) {c : Date} (hc : w.clinicDate = some c) (h : c < 20120802)
    (hp : w.practicedSecond = some false) (hl : w.laySecond = some false) (ho : w.ownSecond = some false) :
    ¬ DupClinic w := by
  rintro (⟨_, _, _, h1⟩ | ⟨_, h1, _⟩ | ⟨⟨c', hc', h1⟩, _⟩)
  · simp [hp, hl] at h1
  · simp [ho] at h1
  · rw [hc] at hc'; cases hc'; exact absurd h1 (Nat.not_le.mpr h)

/-- 2000. 1. 12.부터 의료 관련 법령 위반죄로 금고 이상의 형이 확정된 뒤의 취소는 기속행위다. -/
theorem mustRevoke_of_crime (w : World) {d f : Date} (hd : w.dispDate = some d) (hr : 20000112 ≤ f)
    (hf : w.sentenceFinal = some f) (hle : f ≤ d) (hm : w.medLawCrime = some true) (hi : ImprisonmentGiven w) :
    MustRevoke w :=
  have hd' : 20000112 ≤ d := Nat.le_trans hr hle
  ⟨d, hd, Or.inl ⟨hd', Or.inl ⟨⟨⟨f, hf, hle⟩, Or.inr (Or.inl ⟨hd', hm, hi⟩)⟩, Or.inl ⟨f, hf, hr⟩⟩⟩⟩

/-- 시효가 지났으면서 시효 안일 수는 없다. -/
theorem not_both_limits (w : World) (h : TimeBarred w) : ¬ WithinLimit w := by
  obtain ⟨a, d, g, p, ha, hd, hg, hp, hs, hl⟩ := h
  rintro ⟨a', d', g', ha', hd', hg', h⟩
  rw [ha] at ha'; rw [hd] at hd'; rw [hg] at hg'
  cases ha'; cases hd'; cases hg'
  rcases h with h | h | ⟨p', hp', h⟩
  · exact absurd hs (Nat.not_le.mpr h)
  · cases p <;> simp only [Lapsed] at hl <;> omega
  · rw [hp] at hp'; cases hp'; exact h hl

end VJK.Admin.MedicalLicense
