import VerifiedJudgeKr.Basic

/-!
# 처분의 절차: 행정절차법 제3조·제21조·제22조·제23조·제24조 (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/행정절차법/`의 `index.tsv`와
`docs/admproc21/rules.json`에 있고, 개정 연혁과 확인하지 못한 옛 문언은 `docs/admproc21/versions.md`에 있다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `rules.json`의 `evaluative`): 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`에만 쓸 수 있다. 그 판결에서 다툰 점에 대한 결론이면 거기에도 쓰지 않는다(순환).
3. **법령 규칙**(`def`): 조문을 옮긴 명제. 판례 법리에서 온 것은 `[법리]`로 표시한다.

`World`의 값 필드에는 "모름"이 없다. 판결문이 말하지 않은 필드는 전제가 없으므로 `∀ w` 정리에서 아무 값이나
될 수 있고, 그래서 침묵에서는 적법·위법 어느 쪽도 나오지 않는다.

## 다루지 않는 것

과세 납세고지, 공무원 징계 절차, 운전면허, 공청회의 요건(제22조 제2항), 사전통지 생략 사유의 고지(제21조 제6항),
담당자 표시(제24조 제3항), 요청에 따른 사후 이유 제시(제23조 제2항)와 문서 교부(제24조 제2항 후문), 송달(제14조·제15조), 처분기준 공표(제20조), 하자의 효과(무효·취소의 구별).
`…Unlawful`은 "그 절차 조항을 어겼다"만 뜻한다.
-/

namespace VJK.Admin.Procedure

/-! ## 원자 사실의 어휘 -/

/-- 행정청이 한 행위의 종류(사실: 판결문이 적은 처분의 이름과 내용). -/
inductive Act
  /-- 인허가 등의 취소·철회(허가·면허·지정·승인·인가·등록의 취소). 법인·조합 설립허가(인가)의 취소도 여기에 든다. -/
  | licenseRevocation
  /-- 신분·자격의 박탈(직권면직, 임용 취소, 퇴학, 자격 취소). -/
  | statusLoss
  /-- 공무원의 직위해제(잠정적으로 직위를 주지 않는 것). -/
  | postSuspension
  /-- 신분은 남긴 채 직위·지위를 제한하거나, 이미 준 그 밖의 수익적 결정(선발·선정 등)을 거두는 것. -/
  | benefitWithdrawal
  /-- 영업·업무·자격의 정지. -/
  | suspension
  /-- 금전 납부를 명하는 것(과징금·부담금·환수·점용료·변상금). -/
  | moneyOrder
  /-- 작위·부작위를 명하는 것(시정명령·공사중지·철거·원상복구·조치명령). -/
  | command
  /-- 영업자 지위승계 신고의 수리. -/
  | successionAccept
  /-- 신청에 대한 거부·반려. 그 거부가 신청인의 권익을 직접 제한한다고 볼 "특별한 사정"이 있는지는 `World.specialRefusal`이 말한다.
  판결문에 그런 사정이 적혀 있지 않다는 것만으로 없다고 적지 않는다. -/
  | refusal
  /-- 신청에 대한 거부·반려로, 그런 "특별한 사정"이 판결문에 적혀 있는 것(누가 주장했든 법원이 살핀 것이면 든다). -/
  | refusalSpecial
  /-- 고시·공고의 방법으로 불특정 다수인을 상대로 하는 처분. 특정인에게 한 처분을 고시로 알린 것은 여기에 들지 않는다.
  상대가 불특정 다수인인지가 평가이면 이 값을 쓰지 않는다. -/
  | generalNotice
  /-- 건강보험 요양급여의 상대가치점수나 적용기준·방법을 정한 고시를 개정한 것(사실: 무슨 고시를 고쳤는지). -/
  | benefitStandardNotice
  /-- 도로법에 따라 도로구역을 결정·변경한 것. 고시로 하고 그 도면을 일반인이 열람하게 한다(구 도로법 제25조 제3항). -/
  | roadZone
  /-- 신청 내용을 모두 그대로 인정하는 처분. -/
  | grant
  /-- 처분이 아니라 계약 당사자로서 한 의사표시(공법상·사법상 계약의 해지 등). 처분인지 계약상 의사표시인지가 다툼이면
  이 값 자체가 결론이므로 전제로 받지 않는다. -/
  | contractual
  /-- 군인사법 제17조 제3항(2005. 3. 31. 법률 제7429호로 신설: 보직해임심의위원회의 의결)이 적용되는 장교의 보직해임. -/
  | dutyRelief
  /-- 대학이 추천한 총장 후보자 가운데 다른 사람을 임용제청해, 한 후보자를 임용제청에서 제외한 것. -/
  | nominationExclusion
  /-- 그 밖의 처분. -/
  | other
  deriving Repr, DecidableEq

/-- 절차를 요구하는 사람이 그 행위에 대하여 갖는 지위(사실). -/
inductive Person
  /-- 행위의 직접 상대방. -/
  | addressee
  /-- 행정청이 직권으로 또는 신청에 따라 절차에 참여하게 한 이해관계인. -/
  | joined
  /-- 영업자 지위승계 신고가 수리된 영업의 종전 영업자. -/
  | formerOperator
  /-- 그 밖의 제3자. -/
  | thirdParty
  deriving Repr, DecidableEq

/-- 행위가 속한 분야(사실). 제3조 제2항 각 호와 시행령 제2조 각 호에 맞추었다. -/
inductive Subject
  /-- 아래 어디에도 들지 않는다. -/
  | general
  /-- 제1호~제6호·제8호: 의회 의결, 재판, 헌재 심판, 선관위 의결, 감사위원회의 결정, 형사·행형·보안처분, 불복절차. -/
  | categorical
  /-- 제7호: 국가안전보장·국방·외교·통일. -/
  | security
  /-- 시행령 제2조 제1호: 병역법 등에 따른 징집·소집·동원·훈련. -/
  | draftCall
  /-- 병역법에 따른 처분이지만 징집·소집·동원·훈련이 아닌 것(편입 취소 등). 제9호의 열거에 없다. -/
  | draftOther
  /-- 시행령 제2조 제2호: 외국인의 출입국·난민인정·귀화·국적회복. -/
  | foreigner
  /-- 시행령 제2조 제3호: 공무원 인사관계 법령에 따른 처분. -/
  | civilService
  /-- 시행령 제2조 제6호: 공정거래위원회의 의결·결정을 거쳐 하는 것. -/
  | fairTrade
  /-- 시행령 제2조 제8호: 학교·연수원 등의 교육·훈련 목적 달성을 위하여 학생·연수생을 대상으로 하는 것. -/
  | education
  /-- 시행령 제2조 제9호: 학식·기능에 관한 시험·검정의 결과에 따라 하는 것. -/
  | exam
  /-- 시행령 제2조의 나머지 호(이해 조정, 조세, 국가배상·수용 재결, 배타적 경제수역, 특허 등). -/
  | otherListed
  deriving Repr, DecidableEq

/-- 처분을 알린 방법(사실). -/
inductive Medium
  | paper
  /-- 전자문서. -/
  | electronic
  /-- 말·전화·게시 등 문서도 전자문서도 아닌 방법. 휴대전화 문자메시지는 전자문서의 요건을 갖추면 `electronic`이다. -/
  | oral
  deriving Repr, DecidableEq

/-- 행정청이나 원심이 의무를 면하는 사유로 들었거나 법원이 그런 사유로 살핀 사정(사실). -/
inductive Ground
  /-- 부칙(1996. 12. 31.) 제2항: 법 시행 당시 이미 진행 중이던 처분이다. -/
  | pendingAt1998
  /-- 제3조 제1항: 다른 법률에 그 절차에 관한 특별한 규정이 있다. -/
  | specialLaw
  /-- 제21조 제4항 제1호·제23조 제1항 제3호: 긴급히 처분할 필요. -/
  | urgent
  /-- 제21조 제4항 제2호: 필요적 처분의 자격 상실이 재판 등으로 객관적으로 증명되었다. -/
  | lossProven
  /-- 제21조 제4항 제3호: 처분의 성질상 의견청취가 현저히 곤란하거나 명백히 불필요하다. -/
  | nature
  /-- 청문통지서가 반송되었거나 상대방이 청문에 나오지 않았다. -/
  | absent
  /-- 상대방이 조사 과정에서 위반사실을 시인했거나, 사전통지와 상관없이 의견을 말할 기회가 있었다. -/
  | admitted
  /-- 협약·계약으로 의견청취를 하지 않기로 했다. -/
  | agreement
  /-- 미리 알리면 손실보상금을 노리고 공사를 강행할 우려가 있다. -/
  | rushForCompensation
  /-- 시행령 제13조 제2호: 처분의 전제사실이 재판 등으로 증명되어 의견청취가 불필요하다. -/
  | factsProven
  /-- 관계 법령에 따라 낼 금액이 당연히 정해진다. -/
  | amountFixed
  /-- 당사자가 처분의 사전통지를 받지 않겠다고 했다(의견진술 기회의 명백한 포기가 아니다). -/
  | refusedNotice
  /-- 제22조 제4항: 당사자가 의견진술의 기회를 포기한다는 뜻을 명백히 표시했다. -/
  | waived
  /-- 제23조 제1항 제2호: 단순·반복적이거나 경미하여 당사자가 이유를 명백히 안다. -/
  | trivialReason
  /-- 제24조: 신속히 처리할(2022. 7. 12.부터는 긴급히 처분할) 필요가 있거나 사안이 경미하다. -/
  | swiftForm
  /-- 제24조 제1항: 처분의 방식에 관하여 다른 법령등에 특별한 규정이 있다. -/
  | specialForm
  deriving Repr, DecidableEq

/-- 청문을 정한 개별 법률이 확인된 처분의 이름(사실). 그 법률이 청문을 정한다는 것은 `HearingStatute`가 말한다. -/
inductive Basis
  /-- 구 공중위생법(1999. 2. 8. 폐지되기 전)에 따른 유기장업허가 취소. -/
  | hygieneRevocation
  /-- 그 밖의 처분(개별 법령의 청문 규정은 `hearingByLaw`로 받는다). -/
  | unlisted
  deriving Repr, DecidableEq

/-- 한 쟁점(행위 하나, 절차를 요구하는 사람 하나)의 세계. -/
structure World where
  /-- 행위의 종류. -/
  act : Act
  /-- 절차를 요구하는 사람의 지위. -/
  person : Person
  /-- 행위가 속한 분야. -/
  subject : Subject
  /-- 처분일. -/
  dispDate : Date
  /-- 행정청이나 원심이 의무를 면하는 사유로 들었거나 법원이 그런 사유로 살핀 사정 **전부**. 판결문이 그 전부를 말하거나
  예외 사유의 주장·증명이 없다고 말할 때만 값을 전제할 수 있다. -/
  grounds : List Ground
  -- 사전통지·의견제출
  /-- 그 사람에게 제21조의 통지(제1항의 사전통지 또는 이를 갈음하는 제2항의 청문 통지)를 했다. -/
  noticed : Bool
  /-- 한 통지가 제2항의 청문 통지다. 그 기간은 `HearingNoticeTimely`로 본다. -/
  noticeForHearing : Bool
  /-- 사전통지를 한 날(`noticed = true`일 때만 뜻이 있다). -/
  noticeDate : Date
  /-- 통지서가 정한 의견제출기한. -/
  opinionDue : Date
  /-- 그 사람에게 의견제출의 기회를 주었다(공청회에서 의견을 낼 수 있었던 것도 든다). -/
  opinionChance : Bool
  -- 청문
  /-- 다른 법령 또는 자치법규(행정규칙은 아니다)가 그 처분에 청문을 하도록 정한다. -/
  hearingByLaw : Bool
  /-- 처분의 이름과 근거 법률(청문을 정한 개별 법률이 확인된 것만 구별한다). -/
  basis : Basis
  /-- 행정청이 청문이 필요하다고 인정했다(제22조 제1항 제2호). -/
  hearingByAgency : Bool
  /-- 당사자가 의견제출기한 안에 청문을 신청했다(2014. 3. 1.~2022. 7. 11.의 제22조 제1항 제3호). -/
  hearingRequested : Bool
  /-- 청문을 했다. -/
  hearingHeld : Bool
  /-- 청문 통지일. -/
  hearingNoticeDate : Date
  /-- 청문일. -/
  hearingDate : Date
  /-- 행정절차법이 적용되지 않는 처분에서 청문을 정한 법령의 통지기간 일수. -/
  otherLeadDays : Nat
  /-- 당사자가 통지기간에 관하여 이의하지 않고 청문일에 나왔다. -/
  attendedNoObjection : Bool
  -- 이유 제시
  /-- 처분서에 근거가 된 법령의 조항을 적었다. -/
  docLaw : Bool
  /-- 처분서에 처분의 원인이 된 사실(또는 거부 사유)을 어느 사실인지 특정되게 적었다. 추상적인 문구만 적은 것은
  여기에 들지 않고, 특정되었는지가 다툼이면 전제로 받지 않는다. -/
  docFacts : Bool
  /-- 처분서 밖에서 처분 전까지(사전통지, 조사, 협의, 신청 과정 등) 그 사유를 당사자에게 알렸다. -/
  toldBefore : Bool
  /-- 행정청이 상대방을 그 직에 부적격하다고 판단해 배제했다. 그 사유를 밝혔는지와는 관계없다(`act = .nominationExclusion`일 때만 뜻이 있다). -/
  unfitExcluded : Bool
  -- 방식
  /-- 처분을 알린 방법. -/
  medium : Medium
  /-- 당사자등이 전자문서로 받는 데 동의했다. -/
  eConsent : Bool
  /-- 당사자가 전자문서로 처분을 신청했다. -/
  eApplied : Bool
  /-- 필요적 처분: 법령이 요구한 자격이 없거나 없어지면 반드시 그 처분을 하도록 법령이 정한다. -/
  mandatoryOnLoss : Bool
  /-- 자격이 없거나 없어진 사실이 법원의 재판 등으로 증명되었다. -/
  lossByJudgment : Bool
  /-- 처분의 전제가 되는 사실 **전부**(일부가 아니다)가 법원의 재판 등으로 증명되었다. -/
  allFactsByJudgment : Bool
  /-- 근거 법령이 처분을 "할 수 있다"고 정하여 처분 여부나 수위를 행정청이 정하게 한다. -/
  mayClause : Bool
  /-- 법령이 **그 처분**에 관하여 처분 사유를 적은 설명서를 주도록 정한다. -/
  statuteReasonDoc : Bool
  /-- 법령이 **그 처분**을 다투며 의견을 진술할 수 있는 별도 심사 절차(소청 등)를 정한다. -/
  statuteReview : Bool
  -- 평가적 원시 술어
  /-- [평가] `act = .other`인 처분이나 `act = .refusalSpecial`인 거부가 당사자에게 의무를 부과하거나 권익을 제한한다. -/
  otherAdverse : Prop
  /-- [평가] 제3조 제2항 제7호: 절차를 거치면 국가의 중대한 이익을 현저히 해칠 우려가 있다. -/
  stateInterest : Prop
  /-- [평가] 제3조 제2항 제9호: 성질상 행정절차를 거치기 곤란하거나 거칠 필요가 없다. -/
  unfit : Prop
  /-- [평가] 제3조 제2항 제9호: 행정절차에 준하는 절차를 거쳤다. -/
  equivalent : Prop
  /-- [평가] 법 시행 당시 이미 진행 중이던 처분이다. -/
  wasPending : Prop
  /-- [평가] 다른 법률의 규정이 그 절차를 갈음하는 특별한 규정이다. -/
  isSpecialLaw : Prop
  /-- [평가] 긴급히 처분할 필요가 있다. 제21조 제4항 제1호와 제24조 제2항에서는 공공의 안전 또는 복리를 위한 것이어야
  하므로(제23조 제1항 제3호에는 그 말이 없다), 그 쟁점에서는 판결문이 그렇게 말할 때만 받는다. -/
  isUrgent : Prop
  /-- [평가] 해당 처분의 성질상 의견청취가 현저히 곤란하거나 명백히 불필요하다. -/
  natureUseless : Prop
  /-- [평가] 관계 법령에 따라 낼 금액이 당연히 정해진다. -/
  amountByLaw : Prop
  /-- [평가] 금전급부를 명하는 법령이 정한 요건에 해당함이 명백하다(2014. 7. 29. 시행 시행령 제13조 제5호). -/
  dutyClear : Prop
  /-- [평가] 의견청취가 처분 여부나 그 수위에 영향을 미칠 수 없다. -/
  hearingNoInfluence : Prop
  /-- [평가] 의견진술 기회를 포기한다는 뜻을 명백히 표시했다. -/
  clearlyWaived : Prop
  /-- [평가] 사전통지에 흠이 있다(필요한 사항 누락, 2020. 6. 11. 전에는 상당하지 않은 기한 포함). -/
  noticeFlaw : Prop
  /-- [평가] 청문일 바로 열흘 앞의 날에 한 통지가 "10일 전까지"의 통지다(초일 불산입의 역산에 다툼이 있다). -/
  tenthDayOk : Prop
  /-- [평가] 청문에서 충분히 의견을 진술하고 변명할 기회를 가졌다. -/
  defended : Prop
  /-- [평가] 통지기간 말고 청문에 다른 흠이 있다. -/
  hearingFlaw : Prop
  /-- [평가][법리] 처분서의 기재, 관계 법령, 처분에 이른 과정을 종합할 때 처분 당시 당사자가 근거와 이유를
  충분히 알 수 있어 불복에 지장이 없었다. -/
  knowable : Prop
  /-- [평가] 단순·반복적이거나 경미한 처분이고 당사자가 이유를 명백히 알 수 있다. -/
  isTrivialReason : Prop
  /-- [평가] 신속을 요한다(2022. 7. 12. 전의 제24조 제1항 단서). -/
  isSwift : Prop
  /-- [평가] 사안이 경미하다(제24조). -/
  isMinor : Prop
  /-- [평가] 처분의 방식에 관하여 다른 법령등에 특별한 규정이 있다. -/
  isSpecialForm : Prop
  -- 2027-01에 더한 필드
  /-- [평가] 신청에 대한 거부(`act = .refusal`)가 직접 신청인의 권익을 제한한다고 볼 특별한 사정이 있다. -/
  specialRefusal : Prop := False
  /-- 처분의 전제사실을 증명한다고 든 재판(여럿이면 마지막 것)이 확정된 날. -/
  provenUntil : Option Date := none
  /-- 처분의 전제가 되는 사실(처분 사유)이 어느 때의 사실인지. 처분 당시의 상태를 이유로 한 처분이면 처분일이다. -/
  premiseAt : Option Date := none

/-- `YYYYMMDD` 날짜의 일련번호(그레고리력). 일수 차이를 구하는 데만 쓴다. -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

/-! ## 적용 범위: 제3조, 시행령 제2조, 부칙 -/

/-- 법이 시행된 뒤의 처분이다: 법률 제5241호 부칙 제1항(1998. 1. 1. 시행).
제2항(시행 당시 진행 중인 처분에는 적용하지 않음)은 그 사유가 들어진 때 `Ground.pendingAt1998`로 본다. -/
def InForce (w : World) : Prop :=
  19980101 ≤ w.dispDate ∧ ¬ (.pendingAt1998 ∈ w.grounds ∧ w.wasPending)

/-- 제3조 제2항과 시행령 제2조에 따라 적용이 제외된다.
* 제1호~제6호·제8호는 분야만으로 제외된다.
* [법리 item9_partial] 제9호의 분야라도 그 전부가 아니라, 성질상 절차를 거치기 곤란하거나 불필요한 처분과 행정절차에 준하는
  절차를 거치도록 하는 처분만 제외된다(2006두20631).
* [법리 service_equivalent] 직위해제는 잠정적인 처분이고 처분사유 설명서와 소청 등 의견진술이 보장된 심사가 그 처분에 관한 법령에 있어
  준하는 절차가 있는 것이다(2012두26180). 임용 취소 같은 다른 인사 처분에는 넓히지 않는다(2008두16155 참조).
* [법리 duty_relief] 군인사법상 장교의 보직해임도 잠정적이고 가처분적인 조치이고, 법령이 심의위원회의 의결, 사전 통보, 소명 기회,
  의결 내용의 서면 통보를 정하고 있어(군인사법 제17조 제3항, 시행령 제17조의5) 제외된다(2012두5756 s13~s15).
* [법리 expulsion_not_education] 시행령 제2조 제8호의 교육·훈련에는 학생의 신분을 박탈하는 퇴학처분이 들지 않는다(2016두33339).
* [법리 fair_trade] 공정거래위원회의 의결을 거치는 사항은 그 자체로 제외된다(시행령 제2조 제6호; 2000두10212, 2002두6965). -/
def ExcludedSubject (w : World) : Prop :=
  match w.subject with
  | .general | .draftOther => False
  | .categorical | .fairTrade => True
  | .security => w.stateInterest
  | .civilService => w.unfit ∨ w.equivalent ∨
      (w.act = .postSuspension ∧ w.statuteReasonDoc = true ∧ w.statuteReview = true) ∨ w.act = .dutyRelief
  | .education => w.act ≠ .statusLoss ∧ (w.unfit ∨ w.equivalent)
  | .draftCall | .foreigner | .exam | .otherListed => w.unfit ∨ w.equivalent

/-- 처분이다(제2조 제2호). 계약 당사자로서 한 의사표시는 처분이 아니다. -/
def Disposition (w : World) : Prop := w.act ≠ .contractual

/-- 행정절차법의 처분 절차가 적용된다. -/
def Covered (w : World) : Prop :=
  Disposition w ∧ InForce w ∧ ¬ ExcludedSubject w ∧ ¬ (.specialLaw ∈ w.grounds ∧ w.isSpecialLaw)

/-! ## 의무를 부과하거나 권익을 제한하는 처분, 당사자등 -/

/-- 제21조 제1항·제22조 제3항의 "의무를 부과하거나 권익을 제한하는 처분"이다.
* [법리 refusal_not_adverse] 신청에 대한 거부는 특별한 사정(`specialRefusal`)이 없는 한 아직 권익이 주어지지 않은 상태여서
  들지 않는다(2003두674, 2014두1628, 2017두38874). 특별한 사정이 적힌 거부(`refusalSpecial`)는 어느 쪽인지 규칙이 정하지 않고
  법원의 평가(`otherAdverse`)를 받는다.
* [법리 general_notice] 불특정 다수인을 상대로 고시로 하는 처분은 의견제출의 상대방을 특정할 수 없어 들지 않는다. (2012두7745 s20,
  2024두45788 s31). [법리 benefit_notice] 건강보험 요양급여의 상대가치점수를 정한 고시의 개정(2012두7745 s21·s23)과 적용기준을 정한 고시의
  개정(2024두45788 s31)이 이에 든다. 저마다 그 판결이 자기 고시에 관하여만 말했다.
* [법리 road_zone_notice] 도로구역의 결정·변경 고시도 그 대상이 아니다(2007두1767 s20~s23). 이 판결은 "불특정 다수인"이라고 말하지
  않고, 행정절차법의 당사자가 처분의 직접 상대방이라는 것과, 고시로 하고 도면을 일반인이 열람하게 한 것을 들었다.
* [법리 succession] 영업자 지위승계 신고의 수리는 종전 영업자의 권익을 제한한다(2001두7015).
* [법리 nomination_reason] 총장 임용제청에서 제외한 것은 제외된 후보자에 대한 불이익처분이다(2016두57564 s21). -/
def Adverse (w : World) : Prop :=
  match w.act with
  | .licenseRevocation | .statusLoss | .postSuspension | .benefitWithdrawal | .suspension | .moneyOrder | .command
  | .dutyRelief | .nominationExclusion => True
  | .successionAccept => w.person = .formerOperator
  | .generalNotice | .benefitStandardNotice | .roadZone | .grant | .contractual => False
  | .refusal => w.specialRefusal
  | .refusalSpecial | .other => w.otherAdverse

/-- 당사자등이다(제2조 제4호): 직접 상대방과 참여하게 한 이해관계인. [법리] 지위승계 수리의 종전 영업자는
직접 상대방이다(2001두7015). -/
def Party (w : World) : Prop :=
  w.person = .addressee ∨ w.person = .joined ∨
    (w.act = .successionAccept ∧ w.person = .formerOperator)

/-! ## 의견청취를 하지 않아도 되는 사유: 제21조 제4항, 제22조 제4항 -/

/-- 처분의 전제가 되는 사실이 재판 등으로 객관적으로 증명되었다(제21조 제5항, 시행령 제13조 제2호의 문언).
[법리 facts_proven_time] 재판이 확정된 뒤의 상태를 이유로 한 처분이면 그 전제사실이 재판으로 증명된 것이 아니다. 문언은 어느 때의 사실까지
증명되는지 말하지 않으므로 해석이다. 2017두66602 s41·s42가 확정 뒤 처분 당시까지의 시간 간격과 사정변경의 여지를 들어 그렇게 보았다. -/
def PremiseProven (w : World) : Prop :=
  w.allFactsByJudgment = true ∧ ∀ u p, w.provenUntil = some u → w.premiseAt = some p → p ≤ u

/-- 든 사정이 제21조 제4항의 사유가 된다.
[법리 exception_by_nature] 예외는 해당 처분의 성질에 비추어 판단하고, 통지서의 반송·불출석(2000두3337),
[법리 admitted_no_exception] 위반사실의 시인이나 사전통지 이전의 진술 기회(2016두63224), [법리 agreement_no_exception] 협약의 배제
조항(2002두8350), [법리 rush_no_exception] 보상금을 노린 공사 강행의 우려(2004두1254)는
예외가 되지 않는다. 다만 마지막 것은 시행령 제13조 제3호(2014. 7. 29. 시행: 미리 알려져 공익을 해칠 우려)가 생기기 전의
판결이라, 그 뒤 처분에서는 성질에 관한 평가(`natureUseless`)를 받는다. 사전통지를 받지 않겠다는 의사표시도 같다([법리 refused_notice_no_exception] 2025두35466).
* [법리 facts_proven_scope] 전제사실이 재판 등으로 증명되었다는 사유(시행령 제13조 제2호)는 의견청취가 처분 여부나 수위에 영향을 줄 수
  없는 경우만 뜻한다. 일부 사실만 증명되었거나 처분 여부·수위가 달라질 수 있으면 들지 않는다(2017두66602).
* [법리 amount_fixed] 법령에 따라 금액이 당연히 정해지는 납부 명령은 의견진술의 기회를 주지 않아도 된다(99두5443). 당시의
  시행령 제13조 제5호는 금액산정에 재량의 여지가 없거나 요율이 명확할 것만 요구했다. 그 조는 2008. 12. 24. 삭제되었다가
  2014. 7. 29. 다시 생겼고, 이때부터 제5호는 법령이 정한 요건에 해당함이 명백할 것도 요구하므로 그 뒤의 처분에는
  `dutyClear`를 더 받는다. 조문이 없던 사이의 처분에는 법 제21조 제4항 제3호에 관한 위 법리를 그대로 쓴다. -/
def NoticeGround (w : World) : Ground → Prop
  | .urgent => w.isUrgent
  | .lossProven => w.mandatoryOnLoss = true ∧ w.lossByJudgment = true
  | .nature => w.natureUseless
  | .factsProven => PremiseProven w ∧ w.mayClause = false ∧ w.hearingNoInfluence
  | .rushForCompensation => 20140729 ≤ w.dispDate ∧ w.natureUseless
  | .amountFixed => w.act = .moneyOrder ∧ w.amountByLaw ∧ (20140729 ≤ w.dispDate → w.dutyClear)
  | _ => False

/-- 사전통지를 하지 않아도 된다. 예외 사유는 행정청이 주장·증명할 것이어서 든 사정(`grounds`)만 본다. -/
def NoticeExcused (w : World) : Prop := ∃ g, g ∈ w.grounds ∧ NoticeGround w g

/-- 의견청취(청문·의견제출)를 하지 않아도 된다: 제21조 제4항의 사유 또는 명백한 포기(제22조 제4항). -/
def HearingExcused (w : World) : Prop :=
  NoticeExcused w ∨ (.waived ∈ w.grounds ∧ w.clearlyWaived)

/-! ## 사전통지: 제21조 -/

/-- 의견제출기한이 10일 이상이다. 제21조 제3항은 2020. 6. 11. 시행 법률 제16778호로 바뀌었고, 부칙 제2조에 따라
그 뒤에 사전통지를 하는 경우부터 적용한다. 그 전의 "상당한 기간"은 `noticeFlaw`에 넣는다.
청문 통지는 의견제출기한 대신 청문 일시를 알리므로(제21조 제2항) 묻지 않는다. -/
def OpinionPeriodOk (w : World) : Prop :=
  w.noticeForHearing = false → 20200611 ≤ w.noticeDate → dayNum w.noticeDate + 10 ≤ dayNum w.opinionDue

/-- 청문 통지기간의 일수: 행정절차법이 적용되면 10일(제21조 제2항), 아니면 청문을 정한 법령의 기간. -/
def LeadDays (w : World) (n : Nat) : Prop := (Covered w ∧ n = 10) ∨ (¬ Covered w ∧ n = w.otherLeadDays)

/-- 청문 통지가 "청문이 시작되는 날부터 10일 전까지"다. 청문일의 바로 열흘(그 기간) 앞 날의 통지는 역산 방법에 따라
달라져 `tenthDayOk`를 받는다. -/
def HearingNoticeTimely (w : World) : Prop :=
  ∃ n, LeadDays w n ∧ (dayNum w.hearingNoticeDate + n + 1 ≤ dayNum w.hearingDate ∨
    (dayNum w.hearingNoticeDate + n = dayNum w.hearingDate ∧ w.tenthDayOk))

/-- [법리 hearing_cure] 통지기간을 어겼어도 당사자가 이의하지 않고 나와 충분히 변명할 기회를 가졌으면 하자가 치유된다(92누2844). -/
def HearingNoticeCured (w : World) : Prop := w.attendedNoObjection = true ∧ w.defended

/-- 제21조의 통지를 제대로 했다. 청문 통지면 제2항의 기간을 지켰거나 그 하자가 치유되었어야 한다. -/
def NoticeDone (w : World) : Prop :=
  w.noticed = true ∧ ¬ w.noticeFlaw ∧ OpinionPeriodOk w ∧
    (w.noticeForHearing = true → HearingNoticeTimely w ∨ HearingNoticeCured w)

/-- 본문 위반: 권익을 제한하는 처분을 하면서 당사자등에게 사전통지를 제대로 하지 않았다.
적용 제외와 예외 사유는 묻지 않으므로 이것만으로는 위법이 아니다(판례 파일에서는 부분 증명의 목표다). -/
def NoticeLacking (w : World) : Prop := Adverse w ∧ Party w ∧ ¬ NoticeDone w

/-- 제21조를 어겼다. -/
def NoticeUnlawful (w : World) : Prop := Covered w ∧ NoticeLacking w ∧ ¬ NoticeExcused w

/-! ## 청문: 제22조 제1항, 제21조 제2항 -/

/-- 제22조 제1항 제3호가 드는 처분이다. -/
def HearingClass (w : World) : Prop := w.act = .licenseRevocation ∨ w.act = .statusLoss

/-- 절차가 `d` 이후에 시작됐다: 통지를 했으면 그 통지일, 통지 없이 한 처분이면 처분일로 본다.
통지가 없는 경우를 처분일로 보는 것은 해석이다(부칙에 정한 바가 없다). -/
def StartedFrom (w : World) (d : Date) : Prop :=
  (w.noticed = true ∧ d ≤ w.noticeDate) ∨ (w.noticed = false ∧ d ≤ w.dispDate)

/-- 2022. 7. 12. 시행 법률 제18748호의 제22조 제1항 제3호(신청 없이도 청문)가 적용된다.
부칙 제2조: 시행 뒤 사전통지를 하는 처분부터. -/
def Regime2022 (w : World) : Prop := StartedFrom w 20220712

/-- 개별 법률이 그 처분에 청문을 정한다.
* 유기장업허가 취소: 구 공중위생법 제24조 제1호(원문은 legalize-kr에 없어 2000두3337의 인용으로 확인). -/
def HearingStatute (w : World) : Prop := w.basis = .hygieneRevocation

/-- 행정절차법이 아닌 다른 법령등이 그 처분에 청문을 정한다. -/
def HearingByOther (w : World) : Prop := w.hearingByLaw = true ∨ HearingStatute w

/-- 청문을 해야 한다. 2014. 3. 1. 시행 법률 제12347호의 제3호는 당사자의 신청이 있어야 했다. 부칙 제2조는 진행 중인
절차에 종전 규정을 적용하므로 절차가 시작된 때로 나눈다. -/
def HearingRequired (w : World) : Prop :=
  HearingByOther w ∨ w.hearingByAgency = true ∨
    (HearingClass w ∧ (Regime2022 w ∨ (StartedFrom w 20140301 ∧ w.hearingRequested = true)))

/-- 청문을 제대로 했다. -/
def HearingDone (w : World) : Prop :=
  w.hearingHeld = true ∧ ¬ w.hearingFlaw ∧ (HearingNoticeTimely w ∨ HearingNoticeCured w)

/-- 본문 위반: 청문을 해야 하는데 제대로 하지 않았다(예외 사유는 묻지 않는다). -/
def HearingLacking (w : World) : Prop := Party w ∧ HearingRequired w ∧ ¬ HearingDone w

/-- 청문 절차를 어겼다. 다른 법령이 청문을 정하면 행정절차법의 적용 여부와 관계없이 청문을 해야 한다.
생략 사유는 제22조 제4항에 따른다. -/
def HearingUnlawful (w : World) : Prop :=
  Disposition w ∧ (Covered w ∨ HearingByOther w) ∧ HearingLacking w ∧ ¬ HearingExcused w

/-! ## 의견제출: 제22조 제3항

제3항은 "제1항 또는 제2항의 경우 외에" 의견제출의 기회를 주게 한다. 청문을 해야 하는데 청문도 의견제출도 없었으면
어긴 것은 제1항이지만 제22조 위반인 점은 같다. 그래서 아래 술어는 청문·공청회·의견제출 가운데 아무것도 하지 않은 것을
말하고, 어느 항인지는 말하지 않는다. -/

/-- 본문 위반: 권익을 제한하는 처분을 하면서 청문도 의견제출의 기회 부여도 하지 않았다. -/
def OpinionLacking (w : World) : Prop :=
  Adverse w ∧ Party w ∧ w.opinionChance = false ∧ w.hearingHeld = false

/-- 의견청취 의무(제22조)를 어겼다: 권익을 제한하면서 의견을 낼 어떤 기회도 주지 않았다. -/
def OpinionUnlawful (w : World) : Prop := Covered w ∧ OpinionLacking w ∧ ¬ HearingExcused w

/-! ## 이유 제시: 제23조, 시행령 제14조의2 -/

/-- 이유 제시 의무가 면제된다(제23조 제1항 각 호). -/
def ReasonExcused (w : World) : Prop :=
  w.act = .grant ∨ (.trivialReason ∈ w.grounds ∧ w.isTrivialReason) ∨ (.urgent ∈ w.grounds ∧ w.isUrgent)

/-- 이유 제시가 충분하다: 처분서가 근거 조항과 원인 사실을 모두 적었거나(시행령 제14조의2),
[법리 reason_knowable] 처분서나 처분에 이른 과정에서 알린 것이 있고 이를 종합하면 당사자가 근거와 이유를 충분히 알 수 있었다
(2000두8912, 2011두18571). 알린 것이 전혀 없으면 알 수 있었다고 할 바탕이 없다. -/
def ReasonOk (w : World) : Prop :=
  (w.docLaw = true ∧ w.docFacts = true) ∨
    ((w.docLaw = true ∨ w.docFacts = true ∨ w.toldBefore = true) ∧ w.knowable)

/-- 제23조를 어겼다. 거부처분에도 적용된다. -/
def ReasonUnlawful (w : World) : Prop := Covered w ∧ ¬ ReasonExcused w ∧ ¬ ReasonOk w

/-- [법리 nomination_reason, 2016두57564 s31~s34] 부적격하다고 판단해 배제한 것이 아니라 부적격사유가 없는 총장 후보자들 가운데 다른 사람을 더 적합하다고
보아 임용제청한 것이면, 임용제청 행위 자체에 그 평가 결과가 들어 있어 이유 제시 의무를 다한 것이다. 부적격하다고 보아 배제했으면
그 사유를 구체적으로 제시해야 하므로(s31) 밝히지 않았어도 여기에 들지 않는다. -/
def NominationReason (w : World) : Prop := w.act = .nominationExclusion ∧ w.unfitExcluded = false

/-- 총장 임용제청 제외까지 넣은 제23조 위반. `ReasonUnlawful`은 그 법리를 모르므로 `act = .nominationExclusion`에는 이것을 쓴다. -/
def ReasonUnlawfulX (w : World) : Prop := ReasonUnlawful w ∧ ¬ NominationReason w

/-! ## 문서 방식: 제24조 -/

/-- 처분의 방식이 맞다.
* 문서.
* 전자문서: 당사자등의 동의, 또는 2022. 7. 12. 시행 법률 제18748호부터는 전자문서로 신청한 경우.
* 문서가 아닌 방법: 사안이 경미하거나, 신속을 요하는 경우(2022. 7. 12.부터는 공공의 안전 또는 복리를 위하여 긴급한 경우).
* 다른 법령등의 특별한 규정. -/
def FormOk (w : World) : Prop :=
  w.medium = .paper ∨
  (w.medium = .electronic ∧ (w.eConsent = true ∨ (20220712 ≤ w.dispDate ∧ w.eApplied = true))) ∨
  (.swiftForm ∈ w.grounds ∧ ((w.dispDate < 20220712 ∧ w.isSwift) ∨ w.isUrgent ∨ w.isMinor)) ∨
  (.specialForm ∈ w.grounds ∧ w.isSpecialForm)

/-- 제24조를 어겼다. -/
def FormUnlawful (w : World) : Prop := Covered w ∧ ¬ FormOk w

/-! ## 규칙에 관한 일반 정리 -/

theorem not_notice_of_not_adverse (w : World) (h : ¬ Adverse w) : ¬ NoticeUnlawful w := fun u => h u.2.1.1
theorem not_opinion_of_not_adverse (w : World) (h : ¬ Adverse w) : ¬ OpinionUnlawful w := fun u => h u.2.1.1
theorem not_notice_of_not_party (w : World) (h : ¬ Party w) : ¬ NoticeUnlawful w := fun u => h u.2.1.2.1
theorem not_opinion_of_not_party (w : World) (h : ¬ Party w) : ¬ OpinionUnlawful w := fun u => h u.2.1.2.1
theorem not_notice_of_not_covered (w : World) (h : ¬ Covered w) : ¬ NoticeUnlawful w := fun u => h u.1
theorem not_opinion_of_not_covered (w : World) (h : ¬ Covered w) : ¬ OpinionUnlawful w := fun u => h u.1
theorem not_reason_of_not_covered (w : World) (h : ¬ Covered w) : ¬ ReasonUnlawful w := fun u => h u.1
theorem not_form_of_not_covered (w : World) (h : ¬ Covered w) : ¬ FormUnlawful w := fun u => h u.1
theorem not_notice_of_excused (w : World) (h : NoticeExcused w) : ¬ NoticeUnlawful w := fun u => u.2.2 h
theorem not_opinion_of_excused (w : World) (h : NoticeExcused w) : ¬ OpinionUnlawful w := fun u => u.2.2 (Or.inl h)
theorem not_opinion_of_given (w : World) (h : w.opinionChance = true) : ¬ OpinionUnlawful w := by
  intro u; have := u.2.1.2.2.1; simp [h] at this
theorem not_opinion_of_heard (w : World) (h : w.hearingHeld = true) : ¬ OpinionUnlawful w := by
  intro u; have := u.2.1.2.2.2; simp [h] at this
theorem not_reason_of_doc (w : World) (h1 : w.docLaw = true) (h2 : w.docFacts = true) : ¬ ReasonUnlawful w :=
  fun u => u.2.2 (Or.inl ⟨h1, h2⟩)
theorem not_form_of_paper (w : World) (h : w.medium = .paper) : ¬ FormUnlawful w := fun u => u.2 (Or.inl h)

/-- 계약 당사자로서 한 의사표시에는 처분 절차가 적용되지 않는다. -/
theorem not_covered_of_contractual (w : World) (h : w.act = .contractual) : ¬ Covered w := fun c => c.1 h

/-- 일반 분야의 1998. 1. 1. 이후 처분이고 든 사정이 없으면 적용된다. -/
theorem covered_general (w : World) (ha : w.act ≠ .contractual) (hs : w.subject = .general)
    (hd : 19980101 ≤ w.dispDate) (hg : w.grounds = []) : Covered w := by
  refine ⟨ha, ⟨hd, ?_⟩, ?_, ?_⟩ <;> simp [ExcludedSubject, hs, hg]

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  act := .command
  person := .addressee
  subject := .general
  dispDate := 20100101
  grounds := []
  noticed := false
  noticeForHearing := false
  noticeDate := 20100101
  opinionDue := 20100101
  opinionChance := false
  hearingByLaw := false
  basis := .unlisted
  hearingByAgency := false
  hearingRequested := false
  hearingHeld := false
  hearingNoticeDate := 20100101
  hearingDate := 20100101
  otherLeadDays := 10
  attendedNoObjection := false
  docLaw := false
  docFacts := false
  toldBefore := false
  unfitExcluded := true
  medium := .paper
  eConsent := false
  eApplied := false
  mandatoryOnLoss := false
  lossByJudgment := false
  allFactsByJudgment := false
  mayClause := false
  statuteReasonDoc := false
  statuteReview := false
  otherAdverse := False
  stateInterest := False
  unfit := False
  equivalent := False
  wasPending := False
  isSpecialLaw := False
  isUrgent := False
  natureUseless := False
  amountByLaw := False
  dutyClear := False
  hearingNoInfluence := False
  clearlyWaived := False
  noticeFlaw := False
  tenthDayOk := False
  defended := False
  hearingFlaw := False
  knowable := False
  isTrivialReason := False
  isSwift := False
  isMinor := False
  isSpecialForm := False

/-! ## 날짜 경계와 반례 -/

section Checks

private theorem base_notice : NoticeUnlawful World.base := by
  refine ⟨covered_general _ (by decide) rfl (by decide) rfl, ⟨trivial, Or.inl rfl, ?_⟩, ?_⟩
  · intro h; exact absurd h.1 (by decide)
  · rintro ⟨g, hg, _⟩; exact absurd hg (List.not_mem_nil g)

/-- 처분일 하루 차이: 1997. 12. 31. 처분에는 적용되지 않고 1998. 1. 1. 처분에는 적용된다. -/
example : ¬ Covered { World.base with dispDate := 19971231 } := fun h => absurd h.2.1.1 (by decide)
example : Covered { World.base with dispDate := 19980101 } :=
  covered_general _ (by decide) rfl (by decide) rfl

/-- 의견제출기한 10일: 2020. 6. 11. 통지에 6. 20. 기한은 짧고 6. 21.은 맞다. 6. 10. 통지에는 묻지 않는다. -/
example : ¬ OpinionPeriodOk { World.base with noticeDate := 20200611, opinionDue := 20200620 } := by
  simp [OpinionPeriodOk, dayNum, World.base]
example : OpinionPeriodOk { World.base with noticeDate := 20200611, opinionDue := 20200621 } := by
  simp [OpinionPeriodOk, dayNum, World.base]
example : OpinionPeriodOk { World.base with noticeDate := 20200610, opinionDue := 20200611 } := by
  simp [OpinionPeriodOk]

/-- 인허가 취소의 청문: 2022. 7. 11. 사전통지면 신청이 있어야 하고, 7. 12. 사전통지면 신청 없이도 해야 한다. -/
example : ¬ HearingRequired { World.base with
    act := .licenseRevocation, noticed := true, noticeDate := 20220711, dispDate := 20220801 } := by
  simp [HearingRequired, HearingByOther, HearingStatute, Regime2022, StartedFrom, World.base]
example : HearingRequired { World.base with
    act := .licenseRevocation, noticed := true, noticeDate := 20220712, dispDate := 20220801 } := by
  simp [HearingRequired, Regime2022, StartedFrom, HearingClass]

/-- 신청에 따른 청문은 2014. 3. 1. 이후 시작한 절차부터다. 그 전에 통지한 절차에는 처분이 뒤여도 적용하지 않는다. -/
example : ¬ HearingRequired { World.base with
    act := .licenseRevocation, hearingRequested := true, noticed := true, noticeDate := 20140210,
    dispDate := 20140310 } := by
  simp [HearingRequired, HearingByOther, HearingStatute, Regime2022, StartedFrom, World.base]
example : ¬ HearingRequired { World.base with
    act := .licenseRevocation, hearingRequested := true, dispDate := 20140228 } := by
  simp [HearingRequired, HearingByOther, HearingStatute, Regime2022, StartedFrom, World.base]
example : HearingRequired { World.base with
    act := .licenseRevocation, hearingRequested := true, dispDate := 20140301 } := by
  simp [HearingRequired, HearingClass, StartedFrom, World.base]

/-- 청문 통지: 9일 앞이면 늦고 11일 앞이면 맞다. 10일 앞은 정해지지 않는다. -/
private theorem gaps : dayNum 20100301 + 9 = dayNum 20100310 ∧ dayNum 20100301 + 10 = dayNum 20100311 ∧
    dayNum 20100301 + 11 = dayNum 20100312 := by decide
private theorem lead (w : World) (h : Covered w) (n : Nat) (hn : LeadDays w n) : n = 10 := by
  rcases hn with ⟨_, e⟩ | ⟨c, _⟩
  · exact e
  · exact absurd h c
example (w : World) (h : Covered w) (h1 : w.hearingNoticeDate = 20100301)
    (h2 : w.hearingDate = 20100310) : ¬ HearingNoticeTimely w := by
  have g := gaps
  rintro ⟨n, hn, k⟩
  have e := lead w h n hn
  rw [h1, h2] at k
  rcases k with k | k <;> omega
example (w : World) (h : Covered w) (h1 : w.hearingNoticeDate = 20100301)
    (h2 : w.hearingDate = 20100312) : HearingNoticeTimely w := by
  have g := gaps
  refine ⟨10, Or.inl ⟨h, rfl⟩, Or.inl ?_⟩
  rw [h1, h2]; omega
example (w : World) (h : Covered w) (h1 : w.hearingNoticeDate = 20100301)
    (h2 : w.hearingDate = 20100311) : HearingNoticeTimely w ↔ w.tenthDayOk := by
  have g := gaps
  constructor
  · rintro ⟨n, hn, k⟩
    have e := lead w h n hn
    rw [h1, h2] at k
    rcases k with k | k
    · omega
    · exact k.2
  · intro k
    refine ⟨10, Or.inl ⟨h, rfl⟩, Or.inr ⟨?_, k⟩⟩
    rw [h1, h2]; omega

/-- 행정절차법이 적용되지 않는 처분에는 10일이 아니라 그 법령의 기간(여기서는 7일)을 본다. -/
example (w : World) (h : ¬ Covered w) (h0 : w.otherLeadDays = 7) (h1 : w.hearingNoticeDate = 20100301)
    (h2 : w.hearingDate = 20100310) : HearingNoticeTimely w := by
  have g := gaps
  refine ⟨7, Or.inr ⟨h, h0.symm⟩, Or.inl ?_⟩
  rw [h1, h2]; omega

/-- 청문 하루 전에 한 청문 통지는 치유되지 않는 한 제21조의 통지를 제대로 한 것이 아니다. -/
example (w : World) (h : Covered w) (hh : w.noticeForHearing = true) (hc : ¬ HearingNoticeCured w)
    (h1 : w.hearingNoticeDate = 20100309) (h2 : w.hearingDate = 20100310) : ¬ NoticeDone w := by
  have g : dayNum 20100309 + 1 = dayNum 20100310 := by decide
  rintro ⟨_, _, _, k⟩
  rcases k hh with ⟨n, hn, k⟩ | k
  · have e := lead w h n hn
    rw [h1, h2] at k
    rcases k with k | k <;> omega
  · exact hc k

/-- 전제사실이 모두 재판으로 증명되어도 "할 수 있다"는 규정에 따른 처분이면 생략 사유가 되지 않고,
반드시 해야 하는 처분이면 된다. -/
example : ¬ NoticeExcused { World.base with
    grounds := [.factsProven], allFactsByJudgment := true, mayClause := true } := by
  rintro ⟨g, hg, h⟩; simp at hg; subst hg; simp [NoticeGround] at h
example : NoticeExcused { World.base with grounds := [.factsProven], allFactsByJudgment := true, hearingNoInfluence := True } :=
  ⟨.factsProven, by simp, by simp [NoticeGround, PremiseProven, World.base]⟩

/-- 재판이 확정된 뒤의 상태를 이유로 한 처분이면 전제사실이 증명된 것이 아니다. 확정일의 사실까지는 막지 않는다. -/
private def proven (u p : Date) : World := { World.base with
    grounds := [.factsProven], allFactsByJudgment := true, hearingNoInfluence := True, provenUntil := some u, premiseAt := some p }
example : ¬ NoticeExcused (proven 20150403 20150404) := by
  rintro ⟨g, hg, h⟩; simp [proven] at hg; subst hg; simp [NoticeGround, PremiseProven, proven] at h
example : NoticeExcused (proven 20150403 20150403) :=
  ⟨.factsProven, by simp [proven], by simp [NoticeGround, PremiseProven, proven, World.base]⟩

/-- 법령으로 금액이 정해지는 납부 명령: 2014. 7. 29. 처분부터는 요건에 해당함이 명백해야 생략할 수 있다.
고치기 전 규칙은 첫째 예에서도 생략할 수 있다고 했다. 7. 28. 처분에는 묻지 않는다. -/
example : ¬ NoticeExcused { World.base with
    act := .moneyOrder, dispDate := 20140729, grounds := [.amountFixed], amountByLaw := True } := by
  rintro ⟨g, hg, h⟩; simp at hg; subst hg; simp [NoticeGround, World.base] at h
example : NoticeExcused { World.base with
    act := .moneyOrder, dispDate := 20140729, grounds := [.amountFixed], amountByLaw := True, dutyClear := True } :=
  ⟨.amountFixed, by simp, by simp [NoticeGround]⟩
example : NoticeExcused { World.base with
    act := .moneyOrder, dispDate := 20140728, grounds := [.amountFixed], amountByLaw := True } :=
  ⟨.amountFixed, by simp, by simp [NoticeGround]⟩

/-- 전자문서로 신청했다는 것만으로 전자문서 처분을 할 수 있는 것은 2022. 7. 12.부터다. -/
example : ¬ FormOk { World.base with medium := .electronic, eApplied := true, dispDate := 20220711 } := by
  simp [FormOk, World.base]
example : FormOk { World.base with medium := .electronic, eApplied := true, dispDate := 20220712 } := by
  simp [FormOk]

/-- 침묵에서는 결론이 나오지 않는다: 사전통지가 없었다는 것만으로는 위법이 정해지지 않는다
(긴급한 처분이면 위법이 아니다). -/
example : ¬ (∀ w : World, w.act = .command → w.noticed = false → NoticeUnlawful w) := by
  intro h
  have := h { World.base with grounds := [.urgent], isUrgent := True } rfl rfl
  exact this.2.2 ⟨.urgent, by simp, trivial⟩

/-- 거부처분: 특별한 사정이 적힌 거부에서는 권익 제한인지가 정해지지 않는다. 고치기 전 규칙에는 거부가 한 가지뿐이어서
첫째 예의 처분도 언제나 사전통지 위반이 아니었다. 그냥 거부는 특별한 사정이 없을 때만 권익 제한이 아니고, 있는지 모르면
어느 쪽도 나오지 않는다. -/
example : NoticeUnlawful { World.base with act := .refusalSpecial, otherAdverse := True } := by
  refine ⟨covered_general _ (by simp) rfl (by simp [World.base]) rfl, ⟨trivial, Or.inl rfl, ?_⟩, ?_⟩
  · intro d; exact absurd d.1 (by simp [World.base])
  · rintro ⟨g, hg, _⟩; exact absurd hg (List.not_mem_nil g)
example : ¬ NoticeUnlawful { World.base with act := .refusalSpecial } :=
  not_notice_of_not_adverse _ (by simp [Adverse, World.base])
example (w : World) (h : w.act = .refusal) (hs : ¬ w.specialRefusal) : ¬ NoticeUnlawful w :=
  not_notice_of_not_adverse w (by simp [Adverse, h, hs])
example : ¬ (∀ w : World, w.act = .refusal → ¬ Adverse w) := by
  intro h
  exact h { World.base with act := .refusal, specialRefusal := True } rfl trivial

/-- 제9호의 분야라는 것만으로는 적용이 제외되지 않는다. -/
example : ¬ (∀ w : World, w.subject = .foreigner → ¬ Covered w) := by
  intro h
  refine h { World.base with subject := .foreigner } rfl ⟨by simp [Disposition, World.base], ?_, ?_, ?_⟩
  · simp [InForce, World.base]
  · simp [ExcludedSubject, World.base]
  · simp [World.base]

/-- 사전통지를 했다는 것만으로 적법이 나오지 않는다(통지에 흠이 있을 수 있다). -/
example : ¬ (∀ w : World, w.noticed = true → ¬ NoticeUnlawful w) := by
  intro h
  refine h { World.base with noticed := true, noticeFlaw := True } rfl ⟨?_, ⟨trivial, Or.inl rfl, ?_⟩, ?_⟩
  · exact covered_general _ (by simp [World.base]) rfl (by simp [World.base]) rfl
  · intro d; exact d.2.1 trivial
  · rintro ⟨g, hg, _⟩; exact absurd hg (List.not_mem_nil g)

/-- 장교의 보직해임은 제외되지만, 같은 인사 분야의 다른 처분은 그것만으로 제외되지 않는다. -/
example (w : World) (h1 : w.act = .dutyRelief) (h2 : w.subject = .civilService) : ¬ Covered w :=
  fun c => c.2.2.1 (by simp [ExcludedSubject, h1, h2])
example : ¬ ExcludedSubject { World.base with act := .benefitWithdrawal, subject := .civilService } := by
  simp [ExcludedSubject, World.base]

/-- 총장 임용제청 제외: 부적격하다고 보아 배제했으면 이유 제시를 따로 해야 한다. 다른 불이익처분에는 이 갈래가 없다. -/
example : ReasonUnlawfulX { World.base with act := .nominationExclusion } :=
  ⟨⟨covered_general _ (by simp) rfl (by simp [World.base]) rfl, by simp [ReasonExcused, World.base],
    by simp [ReasonOk, World.base]⟩, by simp [NominationReason, World.base]⟩
example : ReasonUnlawfulX { World.base with act := .statusLoss, unfitExcluded := false } :=
  ⟨⟨covered_general _ (by simp) rfl (by simp [World.base]) rfl, by simp [ReasonExcused, World.base],
    by simp [ReasonOk, World.base]⟩, by simp [NominationReason]⟩

end Checks

end VJK.Admin.Procedure
