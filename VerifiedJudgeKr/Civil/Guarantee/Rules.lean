import VerifiedJudgeKr.Basic

/-!
# 보증 방식·보증인 보호: 민법 제428조의2·제428조의3·제430조·제436조의2, 보증인 보호를 위한 특별법 (명제 규칙)

조문 원문은 싣지 않는다. 참조와 확인하지 못한 옛 문언은 `docs/guar428/versions.md`와 `docs/guar428/rules.json`에 있다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 계약일, 서면이 있었는지, 누가 서명·날인했는지, 연체 개월 수 등.
   모르는 값에 기본값이 없다. 판결문이 말하지 않은 필드는 `∀ w` 정리에서 정해지지 않으므로,
   말하지 않은 사실에서 긍정도 부정도 나오지 않는다.
2. **평가적 원시 술어**(`Prop` 필드, `rules.json`의 `evaluative`): `Assessments`에만 쓸 수 있다.
3. **법령 규칙**(`def`). 판례에서 온 것은 `[법리]`로 표시하고 출처를 `rules.json`의 `doctrines`에 적는다.

다루지 않는 것: 소멸시효 일반, 어음보증, 외국법이 준거법인 보증(규칙은 한국법이 준거법임을 전제한다), 독립적 은행보증,
특별법 제7조 제3항·제4항(고지, 변제기 연장의 통지)·제8조·제11조, 파산면책, 개인회생의 면책.
사람 검토 전이다.
-/

namespace VJK.Civil.Guarantee

/-! ## 어휘 -/

/-- 서명이나 기명날인을 누가 했는지(사실). -/
inductive Mark
  /-- 없다. -/
  | absent
  /-- 보증인이 직접 했다. -/
  | self
  /-- 다른 사람이 보증인의 이름으로 했다. -/
  | other
  deriving Repr, DecidableEq

/-- 주채무가 줄어든 원인(사실). -/
inductive Cut
  /-- 줄지 않았다. -/
  | absent
  /-- 변제 그 밖에 채권자가 만족을 얻은 것. -/
  | satisfied
  /-- 채권자와 주채무자의 합의(기업개선작업약정 포함). -/
  | agreement
  /-- 회사정리법(2006. 4. 1. 폐지)의 정리계획. -/
  | reorgPlan
  /-- 채무자 회생 및 파산에 관한 법률의 회생계획. -/
  | plan
  deriving Repr, DecidableEq

/-- 주채무에 관한 확정판결이나 중재판정의 당사자(사실). -/
inductive Ruling
  /-- 채권자와 주채무자 사이의 것이고 보증인은 당사자가 아니었다. -/
  | creditorDebtor
  /-- 보증인도 채권자의 상대방 당사자였다. -/
  | withGuarantor
  deriving Repr, DecidableEq

/-- 보증계약 하나와 그에 관한 청구 하나의 세계. -/
structure World where
  -- 시기
  /-- 보증계약을 체결한 날. -/
  madeOn : Date
  /-- 보증기간을 갱신했다. -/
  renewed : Bool
  /-- 마지막으로 갱신한 날. 갱신했을 때만 뜻이 있다. -/
  renewedOn : Date
  /-- 자기 재산의 한도에서만 책임지는 물상보증이 아니라 보증채무를 지는 약정이다. -/
  personal : Bool
  -- 방식
  /-- 보증에 관한 서면(종이 문서)이 있다. 갱신한 계약이면 갱신에 관한 서면을 말한다. -/
  writing : Bool
  /-- 보증의 의사가 전자문서로 표시되었다. -/
  electronic : Bool
  /-- [평가] 그 전자문서에 제428조의2의 서명으로 볼 전자서명이 있다. 어떤 전자서명이 그런지는 확인하지 못했다. -/
  eSigned : Prop
  /-- [평가] 그 전자문서는 보증인이 자기의 영업 또는 사업으로 작성한 것이다(전자문서 및 전자거래 기본법 제4조 제2항). -/
  eBusiness : Prop
  /-- 서면의 보증인 이름을 누가 자필로 썼는지. -/
  signMark : Mark
  /-- 서면의 보증인 기명날인을 누가 했는지. -/
  sealMark : Mark
  /-- 청구된 부분에 관하여 보증인이 보증채무를 이미 이행했다. -/
  performed : Bool
  /-- [평가] 그 서면에 보증의 의사가 표시되어 있다. -/
  expresses : Prop
  /-- [평가] 다른 사람이 한 기명날인이 보증인에게서 받은 권한에 따른 것이다. -/
  sealAuthorized : Prop
  /-- [평가] 2016. 2. 4. 전의 특별법 제3조에서는 그 전자문서도 서면이다. 그때의 문언을 확인하지 못해 정하지 않는다. -/
  electronicOkBefore2016 : Prop
  /-- [평가] 2016. 2. 4. 전의 특별법에서도 이행한 한도에서는 방식의 하자를 주장할 수 없다. 옛 제3조 제3항을 확인하지 못했다. -/
  invokeBarredBefore2016 : Prop
  -- 최고액
  /-- [평가] 불확정한 다수의 채무(계속적 거래 등에서 생기는 채무)에 대한 보증이다. -/
  openEnded : Prop
  /-- [평가] 보증한 주채무가 액이 확정된 채무다. 근보증이 아니라는 것만으로 확정된 채무인 것은 아니다. -/
  fixedDebt : Prop
  /-- 보증하는 채무의 최고액이 보증인이 기명날인·서명한 서면에 금액으로 적혀 있다. -/
  capStated : Bool
  /-- 그 서면에 주채무의 원본 금액이 적혀 있다. -/
  principalStated : Bool
  /-- [평가][법리] 최고액이 명시되지 않았어도, 그 서면 자체로 최고액이 얼마인지 객관적으로 알 수 있어
  명시한 것과 같이 볼 정도로 구체적으로 적혀 있다(2018다282473). -/
  capFixed : Prop
  -- 특별법의 보증인
  /-- 주채무자가 사업을 하는 개인·법인이나 그 단체(신용보증기금법의 기업)다. -/
  debtorEnterprise : Bool
  /-- 보증인이 주채무자인 기업의 대표자·이사·무한책임사원이거나 국세기본법의 과점주주다. -/
  officer : Bool
  /-- [평가] 특별법 제2조 제1호 각 목의 그 밖의 제외 사유(기업이 자기 사업과 관련하여 한 보증, 사실상 지배,
  경제적 이익을 공유하는 특수관계인, 동업, 채무 인수, 법정 기금)에 해당한다. -/
  otherExcluded : Prop
  /-- 주채무가 금전채무다. -/
  moneyDebt : Bool
  -- 보증기간
  /-- 마지막으로 체결하거나 갱신한 때에 보증기간의 약정이 있었다. -/
  periodAgreed : Bool
  /-- 그 약정에 따른 보증기간의 말일. 약정이 있을 때만 뜻이 있다. -/
  periodEnd : Date
  /-- 갱신한 계약에서, 처음 체결할 때의 보증기간(년). 달 단위로 정한 기간은 나타내지 못한다. -/
  firstYears : Nat
  /-- [평가] 2010. 6. 25. 전에 기간 약정 없이 갱신한 계약에서, 청구된 주채무가 간주 기간이 끝난 뒤에 발생했다.
  그때의 제7조 제2항을 확인하지 못해 기간을 정하지 않는다. -/
  overAfterOldRenewal : Prop
  /-- 청구된 주채무가 발생한 날. -/
  debtArose : Date
  -- 통지의무
  /-- 채권자가 특별법 제2조 제3호의 금융기관이다. -/
  bank : Bool
  /-- 주채무자가 원본·이자 등을 이행하지 않은 개월 수. -/
  arrearsMonths : Nat
  /-- 채권자가 지체 없이 그 사실을 보증인에게 알렸다. -/
  notified : Bool
  /-- 통지의무를 위반한 날. -/
  breachOn : Date
  /-- [평가] 채권자가 주채무자가 이행기에 이행할 수 없음을 미리 알았다. -/
  knewInability : Prop
  /-- 보증인이 주채무의 내용과 이행 여부를 알려 달라고 청구했다. -/
  asked : Bool
  /-- 채권자가 그 청구에 답했다. -/
  answered : Bool
  /-- [평가] 계약 체결·갱신 때 알려야 할 신용정보를 알리지 않았다(민법 제436조의2 제1항). -/
  creditInfoWithheld : Prop
  /-- [평가] 주채무자의 신용정보에 중대한 변화가 생겼음을 알고도 알리지 않았다(민법 제436조의2 제2항 제3호). -/
  creditChangeWithheld : Prop
  /-- [평가] 그 위반으로 보증인이 손해를 입었다. -/
  loss : Prop
  -- 부종성
  /-- 청구 당시 남은 주채무의 액. -/
  principal : Won
  /-- 도산절차의 계획에 따른 감면이 없었다면 남아 있을 주채무의 액(변제된 만큼만 줄어든 액). -/
  uncutPrincipal : Won
  /-- 부종성을 따지기 전 보증계약에 따른 보증인의 부담액. -/
  burden : Won
  /-- 다투는 주채무의 감면이 무엇에서 생겼는지. -/
  cut : Cut
  /-- 채권자가 신용보증기금이나 기술보증기금이다(지역신용보증재단은 아니다). -/
  nationalFund : Bool
  /-- 회생계획인가결정을 받은 날. -/
  planOn : Date
  /-- [평가] 신용보증기금법 제30조의3 또는 기술보증기금법 제37조의3에 따라 계획의 감면이 연대보증채무에도 미친다. -/
  fundReduction : Prop
  /-- 보증 후 보증인의 동의 없이 주채무의 목적이나 형태가 바뀌었다. -/
  changed : Bool
  /-- [평가][법리] 바뀐 주채무가 원래의 주채무와 실질적 동일성을 잃었다. -/
  identityLost : Prop
  -- 부종성: 2027-01에 더한 사실(기본값은 "말하지 않음"이고 규칙은 기본값에 기대지 않는다)
  /-- 정리계획·회생계획이 채권의 변제에 갈음하여 발행한 신주: (주식 수, 갈음하기로 한 채권액)의 목록. -/
  equity : List (Nat × Won) := []
  /-- 그 신주발행의 효력발생일 당시 1주의 시가. -/
  equityPrice : Won := 0
  /-- 주채무자의 회생절차에서 신고·목록 기재가 없어 채권이 실권된 날(회생계획인가일). -/
  forfeitedOn : Option Date := none
  /-- 다투는 부분은 주채무 가운데 정리계획인가로 이미 면제된 부분이다. 그 부분이 줄어든 원인은 정리계획이므로 이때 `cut`은
  `.agreement`로 적지 않는다(적으면 `CutReaches`와 어긋난다). -/
  exemptedByPlan : Bool := false
  /-- 회사정리절차가 끝난 뒤 채권자와 주채무자가 합의나 조정으로 주채무를 줄였다. -/
  settledAfter : Bool := false
  /-- 보증인 자신의 회생절차에서 회생계획이 인가된 날. -/
  guarantorPlanOn : Option Date := none
  /-- 그날 이후에 주채무자의 변제나 담보권 실행으로 주채무의 일부가 소멸했다(소멸한 날의 하한). -/
  debtPaidFrom : Option Date := none
  /-- 주채무에 관한 확정판결이나 중재판정의 당사자. -/
  ruling : Option Ruling := none
  /-- 보증 후 주채무의 이행기가 연장되었다. -/
  maturityExtended : Bool := false
  /-- 이행기를 연장하려면 보증인의 동의가 있어야 보증이 존속한다는 약정이 있다. -/
  extensionNeedsConsent : Bool := false
  /-- [평가] 액이 확정되지 않은 채무의 보증에서 이행기 연장이 보증인을 면책시킨다(규칙이 정하지 않은 점). -/
  extensionRelieves : Prop := False
  -- 보증사고
  /-- 건설산업기본법에 따라 건설공제조합이 조합원의 주계약상 채무를 보증한 것이다. -/
  mutualGuarantee : Bool := false
  /-- 보증기간이 끝난 뒤의 보증사고에는 책임지지 않는다는 약정이 있다. -/
  accidentInPeriod : Bool := false
  /-- 보증채권자와 조합원이 당초의 이행기가 지나기 전에 합의하여 연장한 주계약의 이행기. -/
  dueExtendedTo : Option Date := none
  -- 2027-01 강도 점검으로 넣은 사실. 판결문이 말하지 않으면 `none`이다.
  /-- 조합원(주채무자)의 채무불이행이 생긴 날. 언제 생겼는지를 다투면 `Assessments`에 쓴다. -/
  defaultOn : Option Date := none
  /-- 보증한 개별 주채무의 원본 액이 보증할 때 정해져 있었다. -/
  debtAmount : Option Won := none
  /-- 그 주채무의 변제기가 보증할 때 정해져 있었다. -/
  debtDue : Option Date := none
  /-- 보증인이 감면과 관계없이 원래의 채무 전액을 책임지기로 하는 의사표시나 약정을 했다고 판결이 인정했는가. -/
  fullPromise : Option Bool := none
  /-- 그 법리가 유보한 그 밖의 '특별한 사정'을 판결이 인정했는가. -/
  specialShown : Option Bool := none
  /-- [평가] 특별한 사정이 있어 간주된 보증기간이 지나면 보증채무 자체가 없어진다. -/
  overBySpecial : Prop := False
  /-- 보증인에 대한 이행판결이 확정되었으면 그 판결의 선고일. -/
  guarantorJudgedOn : Option Date := none
  /-- 다투는 주채무의 감면이 생긴 날. -/
  cutOn : Option Date := none

/-! ## 시행일과 적용례

* 특별법: 법률 제8918호(2008. 3. 21. 공포, 6개월 경과 후 시행) 부칙 제2항. 시행 후 체결하거나 갱신한 계약부터.
* 민법 제428조의2·제428조의3·제436조의2: 법률 제13125호(2015. 2. 3. 공포, 1년 경과 후 시행) 부칙 제1조·제3조.
  같은 법 부칙 제5조가 특별법 제3조를 지웠고, 제6조가 그 전의 계약에는 옛 제3조를 따르게 했다. -/

/-- 특별법 시행일. -/
def specialFrom : Date := 20080922
/-- 특별법 제5조 제4항(면책) 시행일. 법률 제10186호(2010. 3. 24. 공포, 3개월 경과 후 시행). -/
def reliefFrom : Date := 20100625
/-- 기금 특칙(연대보증채무의 감경·면제) 시행일. -/
def fundFrom : Date := 20130528
/-- 민법 제428조의2 등의 시행일. -/
def civilFrom : Date := 20160204

/-- 날짜 `d` 이후 체결하거나 기간을 갱신한 계약이다. 갱신했는지 모르면 체결일만으로 아니라고 할 수 없다. -/
def FromDate (w : World) (d : Date) : Prop := d ≤ w.madeOn ∨ (w.renewed = true ∧ d ≤ w.renewedOn)

/-- 민법 제428조의2·제428조의3·제436조의2가 적용되는 보증계약이다. -/
def CivilRegime (w : World) : Prop := FromDate w civilFrom ∧ w.personal = true

/-- 특별법 제2조 제1호가 보증인에서 뺀 사람이다. -/
def Excluded (w : World) : Prop :=
  (w.debtorEnterprise = true ∧ w.officer = true) ∨ w.otherExcluded

/-- 특별법이 적용되는 보증이다: 제2조 제1호·제2호와 법률 제8918호 부칙 제2항(제3조부터 제8조까지와 제11조는 시행 후 최초로
체결하거나 기간을 갱신하는 보증계약부터).
물상보증은 제2조가 말하는 보증채무가 아니다([법리] 2014다83142). -/
def SpecialRegime (w : World) : Prop :=
  FromDate w specialFrom ∧ w.personal = true ∧ w.moneyDebt = true ∧ ¬ Excluded w

/-- 서면 방식이 효력 요건인 계약이다: 민법 제428조의2, 또는 옛 특별법 제3조(2016. 2. 4. 전 계약). -/
def FormRegime (w : World) : Prop := CivilRegime w ∨ SpecialRegime w

/-! ## 보증의 방식: 민법 제428조의2, 옛 특별법 제3조 -/

/-- 보증인의 서명이 있다. [법리 signature_by_self] 원칙적으로 보증인이 직접 이름을 써야 하고 남이 대신 쓴 것은 서명이 아니다(2016다233576). -/
def Signed (w : World) : Prop := w.signMark = .self

/-- 보증인의 기명날인이 있다. [법리 seal_by_agent] 권한을 받은 사람이 대행해도 된다(2018다282473). -/
def Sealed (w : World) : Prop := w.sealMark = .self ∨ (w.sealMark = .other ∧ w.sealAuthorized)

/-- 서면으로 보는 전자문서가 있다. 전자적 형태의 보증은 효력이 없으나(민법 제428조의2 제1항 단서), 보증인이 자기의
영업·사업으로 작성한 전자문서는 서면으로 본다(전자문서 및 전자거래 기본법 제4조 제2항, 법률 제13768호, 2016. 2. 4. 시행). -/
def ElectronicWriting (w : World) : Prop :=
  w.electronic = true ∧ ((CivilRegime w ∧ w.eBusiness) ∨ (¬ CivilRegime w ∧ w.electronicOkBefore2016))

/-- 방식을 갖췄다(제1항): 보증의 의사가 표시된 종이 서면에 서명이나 기명날인이 있거나, 서면으로 보는 전자문서에 전자서명이 있다.
종이 서면을 갖췄으면 전자문서가 더 있어도 상관없다. 불리한 변경(제2항)도 변경의 서면에 같은 요건을 요구하지만,
변경만 무효가 되므로 따로 옮기지 않았다. -/
def FormMet (w : World) : Prop :=
  w.expresses ∧ ((w.writing = true ∧ (Signed w ∨ Sealed w)) ∨ (ElectronicWriting w ∧ w.eSigned))

/-- 방식을 갖추지 못해 보증의 효력이 없다. 이행한 한도에서 무효를 주장할 수 없다는 제3항은 `InvokeBarred`가 본다.
그래서 `FormVoid w`만 증명한 것은 약한 목표다. -/
def FormVoid (w : World) : Prop := FormRegime w ∧ ¬ FormMet w

/-- 방식의 하자가 있다면, 이미 이행한 한도에서는 보증인이 무효를 주장할 수 없다(민법 제428조의2 제3항).
방식의 하자가 있는지는 말하지 않는다. -/
def InvokeBarred (w : World) : Prop :=
  w.performed = true ∧ (CivilRegime w ∨ w.invokeBarredBefore2016)

/-! ## 최고액: 민법 제428조의3, 특별법 제4조·제6조 -/

/-- 최고액이 서면으로 특정되었다. -/
def CapSpecified (w : World) : Prop := w.capStated = true ∨ w.capFixed

/-- 근보증인데 최고액을 서면으로 특정하지 않아 무효다(민법 제428조의3 제2항, 특별법 제6조 제2항). -/
def CapVoid (w : World) : Prop :=
  (CivilRegime w ∨ SpecialRegime w) ∧ w.openEnded ∧ ¬ CapSpecified w

/-- 보증한 주채무가 액이 확정된 채무다. [법리 specific_debt_fixed] 보증할 때 액과 변제기가 정해진 개별 채무는 채무가 특정되어 있는
확정채무다(95다31645, 98다19578). 그 밖에는 판결의 평가(`fixedDebt`)로 정한다. -/
def FixedDebt (w : World) : Prop :=
  w.fixedDebt ∨ ((∃ a, w.debtAmount = some a) ∧ ∃ d, w.debtDue = some d)

/-- 특별법 제4조의 요건(보증채무의 최고액을 서면으로 특정)을 갖췄다. 어긴 때의 효력은 제4조에 없다.
[법리 principal_is_cap] 확정된 주채무의 일반 보증이면 다른 특별한 사정이 없는 한 서면에 원본 금액이 명확하게 적힌 것으로 되고
이자 등을 따로 특정하지 않아도 된다(2013다23372). -/
def Article4Met (w : World) : Prop :=
  CapSpecified w ∨ (FixedDebt w ∧ w.principalStated = true ∧ w.specialShown ≠ some true)

/-! ## 보증기간: 특별법 제7조 -/

/-- 약정이 없을 때 간주되는 기간(년): 체결이면 3년(제1항), 갱신이면 처음 체결할 때의 기간(제2항).
제2항의 이 문언은 법률 제10186호(2010. 6. 25. 시행)의 것이다. -/
def presumedYears (w : World) : Nat := if w.renewed then w.firstYears else 3

/-- 윤년이다(그레고리력). -/
def leap (y : Nat) : Bool := y % 4 == 0 && (y % 100 != 0 || y % 400 == 0)

/-- 날짜 `d`에서 첫날을 빼고 센 `n`년의 말일(민법 제157조·제160조). 햇수를 더한 날과 같되, 평년 2월 28일에서
윤년으로 가면 기산일이 3월 1일이므로 말일은 2월 29일이다. -/
def yearsEnd (d : Date) (n : Nat) : Date :=
  if d % 10000 = 228 ∧ leap d.year = false ∧ leap (d.year + n) = true then d + 10000 * n + 1 else d + 10000 * n

/-- 간주되는 기간의 말일. 갱신한 기간은 갱신한 날부터 센다(조문에 기산점이 없다. 만료 전에 미리 갱신한 때는 다를 수 있다). -/
def presumedEnd (w : World) : Date :=
  yearsEnd (if w.renewed then w.renewedOn else w.madeOn) (presumedYears w)

/-- 기간 약정이 없어 특별법 제7조가 기간을 정하고, 그 기간을 이 규칙으로 셀 수 있다. -/
def Presumed (w : World) : Prop :=
  SpecialRegime w ∧ w.periodAgreed = false ∧ (w.renewed = false ∨ reliefFrom ≤ w.renewedOn)

/-- 청구된 주채무가 보증기간이 끝난 뒤에 발생해 보증책임이 미치지 않는다.
[법리 period_is_accrual] 제7조 제1항의 보증기간은 특별한 사정이 없는 한 보증책임을 지는 주채무의 발생기간이고 보증채무의 존속기간이
아니다(2018다42231). 그래서 청구한 날이 아니라 주채무가 발생한 날을 본다. 기간 안에 이행기가 오거나 보증사고가 나야 책임지기로 한
은행 지급보증 같은 약정은 다루지 않는다. 그 특별한 사정이 있으면 `overBySpecial`로 정한다.
판결문이 갱신을 말하지 않으면 약정한 말일이 마지막 약정의 것인지 알 수 없으므로 `AfterPeriod w`는 약한 목표다. -/
def AfterPeriod (w : World) : Prop :=
  (w.periodAgreed = true ∧ w.periodEnd < w.debtArose) ∨ (Presumed w ∧ presumedEnd w < w.debtArose) ∨
  (Presumed w ∧ w.specialShown = some true ∧ w.overBySpecial) ∨
  (SpecialRegime w ∧ w.periodAgreed = false ∧ w.renewed = true ∧ w.renewedOn < reliefFrom ∧ w.overAfterOldRenewal)

/-- 기간 약정이 없고 갱신하지 않았고 특별한 사정이 없다면(제7조 제1항이 3년을 정하더라도) 청구된 주채무는 보증기간 안의 것이다.
약정과 갱신의 유무는 말하지 않으므로 약한 목표다. -/
def PresumedPeriodNoBar (w : World) : Prop :=
  w.periodAgreed = false → w.renewed = false → w.specialShown ≠ some true → ¬ AfterPeriod w

/-! ## 채권자의 통지의무: 특별법 제5조, 민법 제436조의2 -/

/-- 특별법 제5조 제1항부터 제3항까지의 의무를 위반했다. -/
def SpecialBreach (w : World) : Prop :=
  SpecialRegime w ∧
  (((3 ≤ w.arrearsMonths ∨ w.knewInability ∨ (w.bank = true ∧ 1 ≤ w.arrearsMonths)) ∧ w.notified = false) ∨
   (w.asked = true ∧ w.answered = false))

/-- 특별법 제5조 제4항에 따라 손해를 입은 한도에서 채무를 면한다.
법률 제10186호 부칙 제2조 제1항: 시행 전의 위반에는 적용하지 않는다. -/
def Relieved (w : World) : Prop :=
  SpecialBreach w ∧ reliefFrom ≤ w.breachOn ∧ w.loss

/-- 민법 제436조의2 제1항부터 제3항까지의 의무를 위반했다. -/
def CivilBreach (w : World) : Prop :=
  CivilRegime w ∧
  (w.creditInfoWithheld ∨ w.creditChangeWithheld ∨
   ((3 ≤ w.arrearsMonths ∨ w.knewInability) ∧ w.notified = false) ∨
   (w.asked = true ∧ w.answered = false))

/-- 법원이 보증채무를 감경하거나 면제할 수 있다(민법 제436조의2 제4항). 실제로 할지는 재량이다. -/
def MayReduce (w : World) : Prop := CivilBreach w ∧ w.loss

/-! ## 부종성: 민법 제430조 -/

/-- 주채무의 감면이 보증채무에 미치지 않는 법정 예외: 회사정리법(2006. 4. 1. 폐지) 제240조 제2항, 채무자 회생 및
파산에 관한 법률 제250조 제2항. 신용보증기금·기술보증기금이 채권자이고 그 법의 특칙(신용보증기금법 제30조의3,
기술보증기금법 제37조의3)이 적용되면 예외가 아니다. 특칙은 회생계획과 파산면책을 말하며, 시행(2013. 5. 28. 법률 제11844호·제11843호) 후
처음 인가결정을 받은 회생계획부터 적용한다(각 부칙 제2조). 회사정리법의 정리계획에는 미치지 않는다. 파산면책은 옮기지 않았다.
[법리 no_analogy_regional_fund] 그 특칙은 지역신용보증재단에 유추적용하지 않는다(2019다226135).
[법리 workout_not_exception] 채권자와 주채무자의 합의(기업개선작업약정)에 따른 감면은 예외가 아니다(2004다46601). -/
def PlanException (w : World) : Prop :=
  w.cut = .reorgPlan ∨
  (w.cut = .plan ∧ ¬ (w.nationalFund = true ∧ fundFrom ≤ w.planOn ∧ w.fundReduction))

/-- 주채무의 감소가 부종성에 따라 보증채무에도 미친다(제430조의 원칙).
보증인이 원래의 채무 전액을 책임지기로 한 사정이 있으면 감면은 미치지 않는다(2004다46601 s10, 2006다83130 s9). 변제로 줄어든 것은 그래도 미친다. -/
def CutReaches (w : World) : Prop := w.cut ≠ .absent ∧ ¬ PlanException w ∧ (w.cut = .satisfied ∨ w.fullPromise ≠ some true)

/-- 보증채무의 액이 부종성(민법 제430조)에 따라 줄어든다. 액만 보고 이행기·조건 같은 형태는 보지 않는다.
* 계획의 감면이 미치지 않는 예외이면 변제된 만큼만 줄어든 주채무(`uncutPrincipal`)를 한도로 한다.
* 기금 특칙이 적용되면 연대보증채무도 주채무와 같은 비율로 줄어든다. 그래서 계획으로 주채무가 줄었으면 보증채무도 줄어든다.
  줄어든 뒤의 액은 여기서 계산하지 않는다.
* 그 밖에는 남은 주채무(`principal`)를 한도로 한다.
보증인이 원래의 채무 전액을 책임지기로 했으면(`fullPromise`) 합의·계획의 감면으로는 줄지 않는다. -/
def Reduced (w : World) : Prop :=
  (PlanException w ∧ w.uncutPrincipal < w.burden) ∨
  (¬ PlanException w ∧ w.cut ≠ .plan ∧ w.principal < w.burden ∧ (w.cut = .satisfied ∨ w.fullPromise ≠ some true)) ∨
  (¬ PlanException w ∧ w.cut = .plan ∧ w.fullPromise ≠ some true ∧
    (w.uncutPrincipal < w.burden ∨ (0 < w.burden ∧ w.principal < w.uncutPrincipal)))

/-- 보증인에 대한 판결이 이미 확정되었어도 주채무의 감면을 주장할 수 있다.
[법리 judged_guarantor_cut] 부종성에 따른 감축은 보증인에 대한 판결의 확정 여부와 관계없다(2005가단4779). 확정판결에 대한 이의는 그 이유가 변론이 종결된 뒤에
생긴 것이어야 하므로(민사집행법 제44조 제2항), 판결이 선고된 날이나 그 뒤에 생긴 감면이면 된다. -/
def CutAfterJudgment (w : World) : Prop :=
  ∃ j c, w.guarantorJudgedOn = some j ∧ w.cutOn = some c ∧ j ≤ c

/-- 주채무의 변경으로 보증채무가 소멸한다.
[법리] 보증인의 동의 없이 주채무가 바뀌어 실질적 동일성을 잃으면 소멸하고, 동일성이 있으면 가중된 때는
바뀌기 전 내용으로, 줄어든 때는 바뀐 내용으로 책임진다(97다1013. 줄어든 때는 2001다628도). 줄어든 때는 `Reduced`가 본다.
가중된 부분에 책임이 없다는 결론은 옮기지 않았다. 보증인이 동의한 변경도 이 술어의 대상이 아니다. -/
def Extinguished (w : World) : Prop := w.changed = true ∧ w.identityLost

/-! ## 부종성에 관한 그 밖의 법리(2027-01에 더함) -/

/-- 출자전환으로 변제된 것으로 보는 액. [법리 equity_as_payment] 정리계획에서 출자전환으로 변제에 갈음하기로 했으면, 효력발생일 당시 신주의
시가를 평가해 갈음하기로 한 액을 한도로 그 평가액만큼 변제된 것으로 본다(2002다12703, 한도는 2009다47739). -/
def equityPaid (w : World) : Won := (w.equity.map fun c => min (c.1 * w.equityPrice) c.2).sum

/-- 보증인이 신주의 시가 상당액을 변제된 금액으로 공제하라고 주장할 수 있다. [법리 equity_as_payment] 2002다12703, 2009다47739.
정리계획의 효력 범위(`PlanException`)와 별개로, 계획의 감면이 아니라 변제로 보는 부분이다. 공제하는 액은 `equityPaid`이고, 공제한 뒤의 잔액은 말하지 않는다. -/
def EquityDeducts (w : World) : Prop := 0 < equityPaid w

/-- 회생채권의 실권(채무자회생법 제251조)이 보증채무에도 미친다. [법리 forfeiture_not_reach] 실권된 때에도 제250조 제2항이 마찬가지로 적용되어
보증인에 대한 권리에는 영향이 없다(2003다18685. 구 회사정리법 제240조 제2항·제241조에 관한 판결이고 조문의 짜임이 같다).
기금 특칙(신용보증기금법 제30조의3, 기술보증기금법 제37조의3)이 실권에도 미칠 수 있는 경우만 남겨 둔다. -/
def ForfeitureReaches (w : World) : Prop :=
  ∃ d, w.forfeitedOn = some d ∧ w.nationalFund = true ∧ fundFrom ≤ d ∧ w.fundReduction

/-- 회사정리절차가 끝난 뒤의 합의에 따른 주채무의 감소가 다투는 부분의 보증채무에도 미친다.
[법리 exempted_part_gone] 종결 뒤의 합의에는 회사정리법 제240조 제2항이 적용되지 않아 잔존 주채무가 줄어든 만큼 보증채무도 줄지만, 정리계획인가로
이미 면제된 부분은 실체적으로 소멸해(2002다20964, 2001다64073) 합의로 다시 줄어들 수 없다(2006다83130).
원래의 채무 전액을 보증하겠다는 의사표시 같은 특별한 사정은 보지 않으므로 긍정은 결론으로 쓰지 않는다. -/
def LaterCutReaches (w : World) : Prop := w.settledAfter = true ∧ w.exemptedByPlan = false

/-- 보증인의 회생계획으로 감면된 보증채무도 남은 주채무를 한도로 한다. [법리 guarantor_plan_cap] 보증인에 대한 회생계획인가로 보증채무가 감면되면
일부보증과 비슷한 관계가 되고, 인가 뒤 주채무자의 변제 등으로 주채무가 일부 소멸하면 보증인은 회생계획에 따른 변제금액 가운데
남은 주채무를 한도로 변제할 의무가 있다(2019다227190. 일부보증은 2016다2840). 한도의 액은 말하지 않으므로 약한 목표다. -/
def GuarantorPlanCapped (w : World) : Prop :=
  ∃ a p, w.guarantorPlanOn = some a ∧ w.debtPaidFrom = some p ∧ a ≤ p

/-- 주채무에 관한 재판이나 중재판정의 기판력을 보증인과 채권자 사이에서도 주장할 수 있다. 확정판결은 당사자와 그 승계인 등에게
(민사소송법 제218조), 중재판정은 양쪽 당사자 사이에(중재법 제35조) 효력이 있다.
[법리 ruling_not_bind] 부종성이 있어도 보증인은 주채무자가 받은 승소판결을 원용해 이행을 거절할 수 없다(2014다228099).
주채무가 실체법상 줄었는지는 말하지 않으므로 약한 목표다. -/
def RulingBinds (w : World) : Prop := w.ruling = some .withGuarantor

/-- 주채무의 이행기 연장으로 보증인이 책임을 벗어난다. [법리 extension_fixed_debt] 확정채무의 보증인은 동의 없이 이행기가 연장되어도 보증채무를
진다(97다2726, 2002다14853). 보증인의 동의가 필요하다는 특별한 약정이 있으면 다르다(2009다90924). -/
def ExtensionDischarges (w : World) : Prop :=
  w.maturityExtended = true ∧ (w.extensionNeedsConsent = true ∨ (¬ FixedDebt w ∧ w.extensionRelieves))

/-- 연장된 이행기의 불이행은 보증기간 뒤의 보증사고라 보증금 지급사유가 아니다. [법리 extended_due_outside] 건설공제조합의 보증에는 보험에 관한 법리가
적용되고, 이행기를 연기해 주어도 보증기간은 당연히 바뀌지 않는다. 연기된 이행기가 보증기간 뒤이면 그 이행기의 불이행은
보증기간 이후의 보증사고다(2000다5961). 연장 전이나 보증기간 안에 이미 생긴 이행거절·이행불능은 보지 않으므로 약한 목표다. -/
def ExtendedDueOutside (w : World) : Prop :=
  w.mutualGuarantee = true ∧ w.periodAgreed = true ∧ w.accidentInPeriod = true ∧
    ∃ d, w.dueExtendedTo = some d ∧ w.periodEnd < d

/-- 주채무자의 채무불이행(보증사고)이 보증기간이 끝난 뒤에 생겼고, 그런 사고에는 책임지지 않는다는 약정이 있다. -/
def DefaultAfterPeriod (w : World) : Prop :=
  w.periodAgreed = true ∧ w.accidentInPeriod = true ∧ ∃ d, w.defaultOn = some d ∧ w.periodEnd < d

/-! ## 규칙에 관한 정리 -/

theorem not_fromDate (w : World) {d : Date} (h : w.madeOn < d) (hr : w.renewed = false) : ¬ FromDate w d :=
  fun f => f.elim (fun a => absurd a (Nat.not_le.mpr h)) fun a => by have := a.1; rw [hr] at this; cases this

theorem not_special_of_before (w : World) (h : w.madeOn < specialFrom) (hr : w.renewed = false) :
    ¬ SpecialRegime w := fun s => not_fromDate w h hr s.1

theorem not_special_of_collateral (w : World) (h : w.personal = false) : ¬ SpecialRegime w :=
  fun s => by have := s.2.1; rw [h] at this; cases this

theorem not_special_of_excluded (w : World) (h : Excluded w) : ¬ SpecialRegime w :=
  fun s => s.2.2.2 h

theorem not_civil_of_before (w : World) (h : w.madeOn < civilFrom) (hr : w.renewed = false) :
    ¬ CivilRegime w := fun c => not_fromDate w h hr c.1

/-- 방식을 갖췄으면 어느 법이 적용되든 방식 때문에 무효가 되지 않는다. -/
theorem not_formVoid_of_met (w : World) (h : FormMet w) : ¬ FormVoid w := fun v => v.2 h

/-- 종이 서면도 전자문서도 없으면 방식을 갖추지 못했다. -/
theorem not_formMet_of_no_writing (w : World) (h : w.writing = false) (he : w.electronic = false) : ¬ FormMet w :=
  fun m => m.2.elim (fun a => by have := a.1; rw [h] at this; cases this)
    fun a => by have := a.1.1; rw [he] at this; cases this

/-- 보증의 의사가 서면에 표시되지 않았으면 방식을 갖추지 못했다. -/
theorem not_formMet_of_not_expressed (w : World) (h : ¬ w.expresses) : ¬ FormMet w := fun m => h m.1

theorem not_capVoid_of_specified (w : World) (h : CapSpecified w) : ¬ CapVoid w := fun v => v.2.2 h

theorem not_cutReaches_of_plan (w : World) (h : w.cut = .plan) (hf : w.nationalFund = false) : ¬ CutReaches w :=
  fun c => c.2.1 (Or.inr ⟨h, fun ⟨a, _⟩ => by rw [hf] at a; cases a⟩)

theorem not_cutReaches_of_reorg (w : World) (h : w.cut = .reorgPlan) : ¬ CutReaches w :=
  fun c => c.2.1 (Or.inl h)

theorem not_planException (w : World) (h1 : w.cut ≠ .plan) (h2 : w.cut ≠ .reorgPlan) : ¬ PlanException w :=
  fun p => p.elim h2 fun q => h1 q.1

theorem cutReaches_of_agreement (w : World) (h : w.cut = .agreement) (hp : w.fullPromise ≠ some true) : CutReaches w :=
  ⟨by rw [h]; decide, not_planException w (by rw [h]; decide) (by rw [h]; decide), Or.inr hp⟩

/-- 모델을 만들 때 쓰는 바탕값. 판결의 사실이 아니며 규칙은 이 값에 기대지 않는다. -/
def World.base : World where
  madeOn := 20170101
  renewed := false
  renewedOn := 20170101
  personal := true
  writing := false
  electronic := false
  eSigned := False
  eBusiness := False
  signMark := .absent
  sealMark := .absent
  performed := false
  expresses := False
  sealAuthorized := False
  electronicOkBefore2016 := False
  invokeBarredBefore2016 := False
  openEnded := False
  fixedDebt := False
  capStated := false
  principalStated := false
  capFixed := False
  debtorEnterprise := false
  officer := false
  otherExcluded := False
  moneyDebt := true
  periodAgreed := false
  periodEnd := 20200101
  firstYears := 3
  overAfterOldRenewal := False
  debtArose := 20170101
  bank := false
  arrearsMonths := 0
  notified := false
  breachOn := 20180101
  knewInability := False
  asked := false
  answered := false
  creditInfoWithheld := False
  creditChangeWithheld := False
  loss := False
  principal := 0
  uncutPrincipal := 0
  burden := 0
  cut := .absent
  nationalFund := false
  planOn := 20180101
  fundReduction := False
  changed := false
  identityLost := False

end VJK.Civil.Guarantee
