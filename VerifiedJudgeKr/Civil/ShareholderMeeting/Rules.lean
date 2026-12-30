import VerifiedJudgeKr.Basic

/-!
# 주주총회의 소집·결의와 그 하자, 이사의 해임·보수: 상법 제363조·제366조·제368조·제369조·제376조·제380조·제385조·제388조·제434조

조문 원문은 싣지 않는다. 버전은 `docs/shmeet376/versions.md`, 허용 목표와 법리의 출처 판결은
`docs/shmeet376/rules.json`에 있다. 사람 검토 전이다.

1. **원자 사실**(값 필드): 판결문의 인정사실이 직접 말하는 것. 모두 `Option`이고 `none`은 "판결문이 말하지 않음"이다.
   `none`을 전제로 적을 수 없으므로(`whole_text_fields`가 비어 있다) 말하지 않은 사실에서 결론이 나오지 않는다.
2. **평가적 원시 술어**(`Prop` 필드): 원자 사실로 풀지 못한 판단. 판례 파일의 `Assessments`에만 쓴다.
   당사자가 다툰 바로 그 점이면 전제로 받지 않는다(순환).
3. **규칙**(`def`): 조문을 옮긴 명제. 판례 법리는 `[법리]`로 표시한다.

하자의 "사유"(`CancelGround`, `NonexistGround`)와 그것을 막는 사정(`Cured`), 소의 요건(`Timely`, `StandingOk`)을 나눈다.
막는 사정이 없다는 문장이 판결문에 없으면 사유만 증명한 것이고, 약한 목표로 센다.

다루지 않는다: 신주발행무효, 합병·분할, 조합·집합건물의 총회, 재량기각(제379조), 부실등기의 책임, 주주권의 귀속.
-/

namespace VJK.Civil.ShareholderMeeting

/-! ## 어휘 -/

/-- 총회를 소집한 사람(사실). 그 사람의 지위 자체가 다툼이면 법원이 판단한 결론을 여기에 옮기지 않는다. -/
inductive Convenor
  /-- 대표이사, 정관이나 이사회 결의가 정한 소집권자. -/
  | authorized
  /-- 법원의 소집허가를 받은 소수주주(제366조 제2항). -/
  | courtPermitted
  /-- 위 어느 것도 아닌 사람. -/
  | noAuthority
  deriving Repr, DecidableEq

/-- 소집통지가 미친 범위(사실). 의결권 있는 주주를 기준으로 한다(제363조 제7항). -/
inductive NoticeScope
  | all
  /-- 일부 주주에게 빠뜨렸다(대부분은 아니다). -/
  | someOmitted
  /-- 대부분의 주주에게 통지하지 않았다. -/
  | mostOmitted
  /-- 아무에게도 통지하지 않았다. -/
  | noneNotified
  deriving Repr, DecidableEq

/-- 결의 사항(사실). 필요한 결의의 종류는 `level`이 정한다. -/
inductive Matter
  | charterAmend
  /-- 영업의 전부 또는 중요한 일부의 양도 등(제374조). 해당 여부가 다툼이면 옮기지 않는다. -/
  | businessTransfer
  | capitalReduction
  | dissolution
  | stockOption
  | directorRemoval
  | auditorRemoval
  | directorElection
  | auditorElection
  | officerPay
  | accounts
  deriving Repr, DecidableEq

inductive Level
  | ordinary
  | special
  deriving Repr, DecidableEq

/-- 소를 낸 사람의 지위(사실). -/
inductive Party
  | shareholder
  | director
  | auditor
  /-- 주주·이사·감사가 아닌 채권자. -/
  | creditor
  /-- 주주·이사·감사 어느 것도 아니고 채권자도 아닌 제3자. -/
  | stranger
  deriving Repr, DecidableEq

/-- 소의 종류(사실). 제소권자와 기간의 제한은 취소의 소에만 있다(2015다66397). -/
inductive SuitKind
  | cancel
  /-- 무효확인 또는 부존재확인의 소. -/
  | declare
  /-- 이사·감사 해임의 소(제385조 제2항). -/
  | removal
  deriving Repr, DecidableEq

/-- 의결권을 행사한(하려는) 주주와 의안의 관계(사실). -/
inductive Tie
  /-- 자기가 받을 보수(한도)를 정하는 결의다. -/
  | ownPay
  /-- 자기의 회사에 대한 책임을 추궁하거나 면제하는 결의다. -/
  | ownLiability
  /-- 결의로 승인할 거래의 상대방이다. -/
  | counterparty
  deriving Repr, DecidableEq

/-- 상대 회사(의결권을 행사하려는 주주)의 주식을 가진 쪽(사실). -/
inductive CrossHolder
  /-- 총회를 연 회사 자신. -/
  | company
  /-- 그 회사의 자회사, 또는 회사와 자회사가 함께. 자회사인지는 `Subsidiary`가 정한다. -/
  | subsidiary
  deriving Repr, DecidableEq

/-- 정관이나 총회 결의가 임원 보수를 어떻게 정했나(사실). -/
inductive PayBasis
  /-- 지급할 금액이나 그것을 셈할 수 있는 기준을 정했다. -/
  | fixed
  /-- 이사 전체의 총액이나 한도만 정했다. -/
  | cap
  /-- 스스로는 액도 한도도 정하지 않고 개별 액을 이사회·대표이사에게 맡겼다(정관이 한도를 총회에 미룬 것 포함). -/
  | blanket
  /-- 정한 것이 없다(그런 정관 규정·결의가 있다고 인정되지 않았다는 것 포함). -/
  | absent
  deriving Repr, DecidableEq

/-- 총액·한도 안에서 개별 지급을 정한 쪽(사실). -/
inductive Allocator
  | board
  /-- 이사회가 아닌 대표이사·대주주 등. -/
  | notBoard
  deriving Repr, DecidableEq

/-- 보수를 청구하거나 받은 사람의 지위(사실). -/
inductive Office
  | director
  | auditor
  /-- 이사·감사로 선임되지 않은 사람(이른바 비등기 임원 포함). -/
  | notOfficer
  deriving Repr, DecidableEq

/-- 임기에 관한 정관·선임결의의 내용(사실). -/
inductive Term
  | fixed
  /-- 선임할 때 임기를 따로 정하지 않았고 정관에 "3년을 초과하지 못한다"처럼 상한만 있다. -/
  | capOnly
  | unspecified
  deriving Repr, DecidableEq

/-- 무엇에서 해임되었나(사실). -/
inductive RemovedFrom
  /-- 이사·감사의 지위. -/
  | board
  /-- 대표이사의 지위만(이사 지위는 남았다). -/
  | repOnly
  deriving Repr, DecidableEq

/-- 직무에 관한 행위로 법원이 인정한 것(사실). -/
inductive Act
  /-- 신주 납입을 가장했다(제628조). -/
  | shamPayment
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  -- 총회의 소집
  /-- 총회일(결의일). 총회 없이 1인 주주의 의사로 정한 것이면 그렇게 정한(승인한) 날이나 의사록의 날. -/
  meetingDate : Option Date
  /-- 소집통지를 발송한 날. 연기·속행된 총회(제372조 제2항)에는 적지 않는다. -/
  noticeSent : Option Date
  /-- 회사의 자본금. -/
  capital : Option Won
  /-- 총회를 소집하기로 한 이사회 결의가 있었다. `some false`는 이사회 결의가 필요한 소집인데 없었다는 것이다.
  법원의 허가를 받은 소집(제366조 제2항, 제412조의3)이나 이사회가 없는 회사(제383조 제6항)이면 적지 않는다. -/
  boardDecided : Option Bool
  convenor : Option Convenor
  noticeScope : Option NoticeScope
  /-- 통지를 서면(또는 주주의 동의를 받은 전자문서)으로 했다. -/
  noticeWritten : Option Bool
  /-- 결의한 사항이 통지서에 적은 목적사항에 들어 있었다. -/
  agendaNotified : Option Bool
  /-- 총회가 실제로 열렸다. `some false`는 총회 없이 의사록만 만든 것이다.
  산회된 뒤 일부 주주만 따로 모여 결의한 것은 어느 쪽으로도 적지 않는다(92다28235). -/
  held : Option Bool
  /-- 주주 전원이 (직접 또는 대리로) 출석해 총회 개최에 동의하고 이의 없이 결의했다. 2009. 5. 28.부터 자본금 10억원 미만인
  회사에서 전원이 서면으로 동의한 것(제363조 제4항)도 참이다. `some false`는 어느 쪽도 아니라는 것이다. -/
  allAgreed : Option Bool
  /-- 주주가 한 사람이다. 다른 사람의 이름을 빌려 총 주식을 실질적으로 한 사람이 가진 경우도 참이다.
  주식이 실질적으로 나뉘어 있으면 한 사람이 대부분을 가져도 거짓이다. 주주명부상으로도 한 사람인지는 `registeredSole`이다. -/
  soleShareholder : Option Bool
  /-- 주주명부에도 그 한 사람만 주주로 올라 있다. `some false`는 다른 사람의 이름을 빌린 주식이 있다는 것이다. -/
  registeredSole : Option Bool
  /-- 그 1인 주주의 의사로 결의했거나 그렇게 의사록이 작성되었다. -/
  soleDecided : Option Bool
  -- 결의
  matter : Option Matter
  /-- 발행주식총수. -/
  total : Option Nat
  /-- 그 가운데 총수에 넣지 않는 의결권 없는 주식의 수. -/
  nonvoting : Option Nat
  /-- 감사 선임에서 100분의 3을 넘어 의결권을 행사할 수 없는 주식의 수(제409조 제2항).
  [법리] 이것도 제368조 제1항의 발행주식총수에 넣지 않는다(2016다222996). -/
  auditorExcess : Option Nat
  /-- 출석한 주주의 의결권 수(행사할 수 없는 의결권을 뺀 수). -/
  present : Option Nat
  /-- 찬성한 유효한 의결권 수. -/
  votesFor : Option Nat
  /-- 정관이 정한 의사정족수: 발행주식총수의 p/q를 넘는 출석(과반수면 (1, 2)). -/
  charterAttend : Option (Nat × Nat)
  /-- 주주도 그 대리인도 아닌 사람이 의결권을 행사했다. 의결권이 제한되는 주주의 행사는 `limitedVoted`에 적는다. -/
  ineligibleVoted : Option Bool
  /-- 의결권을 행사할 수 있는 주주나 대리인의 행사를 회사가 막았다. -/
  eligibleRefused : Option Bool
  /-- 법정 정족수가 그대로 적용된다: 정관의 다른 정함, 결손보전을 위한 감자(제438조 제2항), 전자투표를 허용한 회사의
  감사 선임(제409조 제3항), 집중투표(제382조의2)처럼 요건을 낮추는 사정이 없다. -/
  statutoryQuorum : Option Bool
  -- 의결권의 제한
  /-- 문제된 주식의 의결권이 그 결의에서 실제로 행사되었다(회사가 그 행사를 인정했다). 행사할 수 있었는지는 규칙이 정한다.
  감사 선임이면 초과분까지 행사되었다는 것이다. -/
  limitedVoted : Option Bool
  /-- 특별한 이해관계 있는 주주가 가진 주식의 수. [법리] 제368조 제1항의 발행주식총수에도 넣지 않는다(2025다219931). -/
  interestExcess : Option Nat
  /-- 문제된 주식이 회사의 자기주식이다. -/
  treasury : Option Bool
  crossHolder : Option CrossHolder
  /-- 총회를 연 회사가 `crossHolder = .subsidiary`인 회사의 발행주식 가운데 가진 비율 p/q(직접 가진 것). -/
  parentShare : Option (Nat × Nat)
  /-- `crossHolder`가 총회일에 가진 상대 회사 주식의 수(명의개서와 관계없이 실제 소유). -/
  crossHeld : Option Nat
  /-- 상대 회사의 발행주식총수. -/
  crossTotal : Option Nat
  tie : Option Tie
  /-- 이해관계 있는 주주를 빼면 의결권을 행사할 주주가 없다. -/
  noOtherVoter : Option Bool
  /-- 감사 선임에서 문제된 주주가 가진 의결권 있는 주식의 수. -/
  voterShares : Option Nat
  -- 결의를 다투는 소
  suitKind : Option SuitKind
  plaintiff : Option Party
  /-- 주주의 자격으로만 소를 낸 원고가 소송 중(변론종결 전)에 그 지위를 잃었다. -/
  lostShares : Option Bool
  /-- 피고가 그 회사다. -/
  defendantCompany : Option Bool
  /-- 그 소(취소의 소, 해임의 소)를 낸 날. 소를 변경·추가한 것이면 그날. -/
  suitFiled : Option Date
  /-- 같은 결의에 대해 같은 하자를 이유로 부존재·무효확인의 소를 먼저 낸 날. -/
  priorSuitFiled : Option Date
  /-- 말일이 (주말 아닌) 공휴일이어서 늦춰진 제소기간의 말일(민법 제161조). -/
  extendedEnd : Option Date
  /-- 다투는 결의로 선임된 임원이 모두 임기만료·사임 등으로 그 지위를 잃었다. -/
  officersLeft : Option Bool
  /-- 그 뒤 새 결의로 후임 임원이 선임되었다. -/
  successorsElected : Option Bool
  -- 소수주주
  /-- 청구하는 주주(들)가 가진 주식의 수. -/
  holding : Option Nat
  /-- 청구한 날(소집허가 신청, 해임의 소 제기일 등). -/
  claimDate : Option Date
  /-- 회의의 목적사항과 소집의 이유를 적은 서면(전자문서)을 이사회에 냈다. -/
  requestMade : Option Bool
  /-- 청구 뒤 회사가 소집절차를 밟지 않았다. -/
  notConvened : Option Bool
  /-- 청구한 목적사항이 법령·정관상 주주총회의 권한에 속한다. -/
  agendaInPower : Option Bool
  /-- 법원이 목적사항과 소집 이유의 불일치를 지적해 고칠 기회를 주었거나, 그런 불일치가 없다. -/
  amendOffered : Option Bool
  -- 해임
  /-- 주주총회 결의로 해임했다. -/
  removedByMeeting : Option Bool
  removedFrom : Option RemovedFrom
  term : Option Term
  /-- 임기가 끝나기 전에 해임했다. -/
  beforeTermEnd : Option Bool
  /-- 총회가 해임을 부결했다. -/
  removalRejected : Option Bool
  act : Option Act
  -- 보수
  office : Option Office
  charterPay : Option PayBasis
  meetingPay : Option PayBasis
  allocator : Option Allocator
  /-- 1인회사(`soleShareholder`)의 그 주주가 지급을 승인했다. -/
  soleApproved : Option Bool
  -- 평가적 원시 술어
  /-- [평가] 소집절차나 결의방법이 현저하게 불공정하다. -/
  unfair : Prop
  /-- [평가] 결의의 내용이 정관에 위반한다. -/
  contentCharter : Prop
  /-- [평가] 결의의 내용이 주식평등의 원칙에 위반한다. -/
  unequal : Prop
  /-- [평가][법리] 후임을 선임한 결의가 부존재이거나 무효·취소되었다는 등의 특별한 사정이 있다. 앞 결의로 뽑힌 사람이
  소집했다는(무권리자가 소집했다는) 하자뿐이면 여기에 들지 않는다(94다50427). -/
  successorDefective : Prop
  /-- [평가] `crossHolder = .subsidiary`인 회사가 자회사다(제342조의2). -/
  isSub : Prop
  /-- [평가] 총회 소집을 구하는 것이 권리남용이다. -/
  abuse : Prop
  /-- [평가] 해임의 사유가 주주와의 불화 등 주관적 신뢰관계의 상실뿐이다. 정당한 이유가 다투어지면 받지 않는다(순환). -/
  discordOnly : Prop
  /-- [평가][법리] 직무와 관련해 법령·정관에 위반한 행위를 해, 직무를 수행하는 데 장해가 될 객관적 상황이 생겼다. -/
  breach : Prop
  /-- [평가][법리] 정신적·육체적으로 직무를 감당하기 현저하게 곤란하다. -/
  incapable : Prop
  /-- [평가][법리] 직무수행(경영)능력에 대한 근본적인 신뢰관계가 상실되었다. -/
  competenceLost : Prop
  /-- [평가] 직무에 관해 부정행위 또는 법령·정관에 위반한 중대한 사실이 있다(제385조 제2항). -/
  graveMisconduct : Prop
  /-- [평가] 문제된 돈이 직무집행의 대가다(월급·상여·퇴직금·해직보상금 등 이름을 묻지 않는다). -/
  payForOffice : Prop

/-! ## 날짜와 기간

`dayNum`은 그레고리력 일련번호. 초일은 넣지 않는다(민법 제157조). 월로 정한 기간은 역에 따라 센다(제160조).
말일이 일요일이면 다음 날로 늦춰진다(제161조). 토요일은 2008. 3. 22.부터다(법률 제8720호 부칙 제1조 단서:
2007. 12. 21. 공포 후 3개월이 경과한 날). 그 밖의 공휴일로 늦춰진 말일은 `extendedEnd`로 받는다. -/

def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

/-- 월요일이 0, 일요일이 6. -/
def weekday (d : Date) : Nat := (dayNum d + 1) % 7

def monthDays (y m : Nat) : Nat :=
  if m = 2 then (if y % 4 = 0 ∧ (y % 100 ≠ 0 ∨ y % 400 = 0) then 29 else 28)
  else if m = 4 ∨ m = 6 ∨ m = 9 ∨ m = 11 then 30 else 31

/-- `d`의 다음 날부터 세어 `n`월(1 ≤ n ≤ 10)이 끝나는 날. `d`가 말일이면 다음 달 1일부터 세므로 마지막 달의 말일이다. -/
def monthsAfter (n : Nat) (d : Date) : Date :=
  let y := d / 10000
  let m := d / 100 % 100
  let k := m + n
  let y' := if k > 12 then y + 1 else y
  let m' := if k > 12 then k - 12 else k
  let last := monthDays y' m'
  let day := if d % 100 = monthDays y m then last else min (d % 100) last
  y' * 10000 + m' * 100 + day

/-- 말일이 주말이어서 늦춰지는 날수. -/
def weekendShift (d : Date) : Nat :=
  if weekday d = 6 then 1 else if weekday d = 5 ∧ 20080322 ≤ d then 2 else 0

/-- 소를 낸 날 `f`가 `d`부터 `n`월의 기간 안이다. 이어지는 공휴일로 늦춰질 수 있는 폭은 11일로 막는다
(그보다 늦으면 공휴일을 몰라도 기간이 지난 것이다). -/
def WithinMonths (w : World) (n : Nat) (d f : Date) : Prop :=
  dayNum f ≤ dayNum (monthsAfter n d) + weekendShift (monthsAfter n d) ∨
  (∃ e, w.extendedEnd = some e ∧ dayNum f ≤ dayNum e ∧ dayNum f ≤ dayNum (monthsAfter n d) + 11)

/-! ## 소집통지: 제363조 -/

/-- 총회일과 발송일 사이에 온전한 날이 14일 없다(발송일과 총회일을 모두 빼고 센다). 1963. 1. 1.부터 제363조 제1항. -/
def Within2Weeks (s m : Date) : Prop := dayNum m < dayNum s + 15

/-- 총회일과 발송일 사이에 온전한 날이 10일 없다. -/
def Within10Days (s m : Date) : Prop := dayNum m < dayNum s + 11

/-- 통지기간을 지키지 않았다. 2009. 5. 28.(법률 제9746호, 제363조는 공포일 시행)부터 자본금 10억원 미만이면 10일이다.
자본금을 모르면 10일도 안 된 때에만 선다. -/
def NoticeLate (w : World) : Prop :=
  ∃ s m, w.noticeSent = some s ∧ w.meetingDate = some m ∧
    (Within10Days s m ∨
     (Within2Weeks s m ∧ (m < 20090528 ∨ ∃ c, w.capital = some c ∧ 1000000000 ≤ c)))

/-- 통지기간을 지켰다. -/
def NoticeInTime (w : World) : Prop :=
  ∃ s m, w.noticeSent = some s ∧ w.meetingDate = some m ∧
    (¬ Within2Weeks s m ∨
     (¬ Within10Days s m ∧ 20090528 ≤ m ∧ ∃ c, w.capital = some c ∧ c < 1000000000))

/-- [법리] 1인회사의 법리를 쓸 수 있는 1인 주주다. 실질적으로 한 사람이 총 주식을 가졌고, 주주명부에도 그 한 사람뿐이거나
결의일이 2017. 3. 23. 전이다.
* 명의를 빌린 경우에도 1인회사로 보는 것은 93다8702, 2004다25123, 2005다73020의 법리다.
* 2015다248342 전원합의체(2017. 3. 23.)는 회사에 대한 관계에서 주주명부상 주주만 주주권을 행사할 수 있다고 했다. 위 판결들을
  변경한다고 적지는 않았고, 2024다271931은 명의를 빌린 1인회사의 법리를 (방론으로) 다시 적었다. 둘의 관계를 정한 판결을 찾지 못해,
  그날 이후의 결의에서 명의를 빌렸거나 주주명부의 기재를 모르면 이 규칙은 치유된다고도(`Cured`) 치유되지 않는다고도(`Uncured`) 하지 않는다.
* 결의일로 나눈 것은 해석이다. 판례의 변경은 그 전의 결의를 다투는 사건에도 미칠 수 있다. -/
def SoleOwner (w : World) : Prop :=
  w.soleShareholder = some true ∧
  (w.registeredSole = some true ∨ ∃ d, w.meetingDate = some d ∧ d < 20170323)

/-- 주주 전원의 동의가 있거나 1인 주주의 의사로 결의해 소집절차(와 총회를 열지 않은 것)의 하자를 묻지 않는다.
내용이나 결의방법의 하자까지 고치지는 않으므로 이것만 증명하면 약한 목표다.
* [법리] 전원출석총회: 이사회 결의나 소집절차가 없어도 유효하다(92다48727, 96다24309).
* [법리] 1인회사: 소집절차가 필요 없고, 총회를 연 사실이 없어도 1인 주주의 의결이 있었던 것으로 의사록이
  작성되었으면 그 결의가 있었던 것으로 본다(93다8702, 2004다25123).
  98%를 가진 주주가 있어도 1인회사가 아니다(2005다73020): `soleShareholder`는 총 주식일 때만 참이다.
"특별한 사정이 없는 한"은 옮기지 않았다. -/
def Cured (w : World) : Prop :=
  w.allAgreed = some true ∨ (SoleOwner w ∧ w.soleDecided = some true)

/-- 전원출석도 아니고 1인 주주(명의를 빌린 경우 포함)의 의사로 결의한 것도 아니다. `¬ Cured`보다 강하다: 2017. 3. 23. 이후의
명의를 빌린 1인회사는 `Cured`도 `Uncured`도 아니다(`SoleOwner`). 하자가 남는다는 결론에는 이것을 쓴다. -/
def Uncured (w : World) : Prop :=
  w.allAgreed ≠ some true ∧ ¬ (w.soleShareholder = some true ∧ w.soleDecided = some true)

/-- 소집절차가 법령에 위반했다(제362조·제363조). -/
def ConveningDefect (w : World) : Prop :=
  w.boardDecided = some false ∨ w.convenor = some .noAuthority ∨
  w.noticeScope = some .someOmitted ∨ w.noticeScope = some .mostOmitted ∨ w.noticeScope = some .noneNotified ∨
  w.noticeWritten = some false ∨ w.agendaNotified = some false ∨ NoticeLate w

/-! ## 정족수: 제368조 제1항, 제434조, 제371조

1996. 10. 1.(법률 제5053호) 전에는 발행주식총수의 과반수 출석이 필요했고 보통결의는 출석 의결권의 과반수,
특별결의는 3분의 2 이상이었다. 그 뒤에는 출석 의결권의 과반수와 총수의 4분의 1 이상, 특별결의는
출석 의결권의 3분의 2 이상과 총수의 3분의 1 이상이다. -/

def level : Matter → Level
  | .charterAmend | .businessTransfer | .capitalReduction | .dissolution | .stockOption
  | .directorRemoval | .auditorRemoval => .special
  | .directorElection | .auditorElection | .officerPay | .accounts => .ordinary

/-- 총수 `t`, 출석 `p`, 찬성 `f`일 때 결의일 `d`의 법정 정족수를 채웠다. -/
def Meets (d : Date) (l : Level) (t p f : Nat) : Prop :=
  if d < 19961001 then
    t < 2 * p ∧ (match l with | .ordinary => p < 2 * f | .special => 2 * p ≤ 3 * f)
  else
    match l with
    | .ordinary => p < 2 * f ∧ t ≤ 4 * f
    | .special => 0 < f ∧ 2 * p ≤ 3 * f ∧ t ≤ 3 * f

instance (d : Date) (l : Level) (t p f : Nat) : Decidable (Meets d l t p f) := by
  unfold Meets; cases l <;> (dsimp only; infer_instance)

/-- 정관이 정한 의사정족수를 채웠다(정한 것이 있을 때). [법리] 정관으로 의사정족수를 둘 수 있고
집중투표로 이사를 선임할 때도 지켜야 한다(2016다217741). -/
def CharterAttendMet (w : World) (t p : Nat) : Prop :=
  ∀ a b, w.charterAttend = some (a, b) → a * t < b * p

/-- 정족수 계산의 기초가 되는 발행주식총수. 뺄 것은 현행 제368조 제1항의 판례를 따랐고 1996. 10. 1. 전의
출석 요건에도 같이 뺀 것은 해석이다(제371조 제1항, 감사 선임이면 3% 초과분, 특별이해관계가 있으면
그 주식도 뺀다). -/
def base (w : World) (t : Nat) : Nat := 
  t - w.nonvoting.getD 0 - w.auditorExcess.getD 0 - w.interestExcess.getD 0

/-- 법정 정족수를 채웠다(정관의 가중 요건은 보지 않는다). 총수에 넣지 않는 주식(`nonvoting`)을 모르면 0으로 둔다. 총수가 줄면 요건은 쉬워질 뿐이므로
채웠다는 결론은 안전하다. 채우지 못했다는 결론은 `QuorumFail`에서 그 수를 알아야만 낸다. -/
def QuorumMet (w : World) : Prop :=
  ∃ d m t p f, w.meetingDate = some d ∧ w.matter = some m ∧ w.total = some t ∧ w.present = some p ∧
    w.votesFor = some f ∧ Meets d (level m) (base w t) p f

/-- 정족수에 미달했다(법정 정족수 또는 정관의 의사정족수). 총수에서 빼는 주식의 수와 요건을 낮추는 사정이 없다는 것을
모두 알아야 선다. -/
def QuorumFail (w : World) : Prop :=
  (∃ d m t e p f, w.meetingDate = some d ∧ w.matter = some m ∧ w.total = some t ∧ w.nonvoting = some e ∧
    (m = .auditorElection → ∃ x, w.auditorExcess = some x) ∧ (∃ y, w.interestExcess = some y) ∧
    w.statutoryQuorum = some true ∧
    w.present = some p ∧ w.votesFor = some f ∧ ¬ Meets d (level m) (base w t) p f) ∨
  (w.interestExcess = some 0 ∧ (∃ m, w.matter = some m ∧ m ≠ .auditorElection) ∧
    ∃ t e p, w.total = some t ∧ w.nonvoting = some e ∧ w.present = some p ∧ ¬ CharterAttendMet w (t - e) p)

/-! ## 의결권의 제한: 제369조, 제368조 제3항, 제409조 제2항 -/

/-- 자회사다: 회사가 발행주식총수의 100분의 50(2001. 7. 24. 법률 제6488호 전에는 100분의 40)을 넘게 가졌다(제342조의2 제1항).
손자회사 등은 `isSub`로 받는다. 외국회사도 드는지는 이 규칙이 말하지 않는다. -/
def Subsidiary (w : World) : Prop :=
  w.isSub ∨ ∃ p q, w.parentShare = some (p, q) ∧
    (q < 2 * p ∨ (2 * q < 5 * p ∧ ∃ d, w.meetingDate = some d ∧ d < 20010724))

/-- 상호주: 회사·자회사가 다른 회사 발행주식총수의 10분의 1을 넘게 가지면 그 다른 회사가 가진 회사 주식은 의결권이 없다
(제369조 제3항, 1984. 9. 1. 시행 법률 제3724호). [법리] 총회일의 실제 소유로 판단한다(2006다31269). -/
def CrossHeld (w : World) : Prop :=
  (w.crossHolder = some .company ∨ (w.crossHolder = some .subsidiary ∧ Subsidiary w)) ∧
  (∃ h t, w.crossHeld = some h ∧ w.crossTotal = some t ∧ t < 10 * h) ∧
  (∃ d, w.meetingDate = some d ∧ 19840901 ≤ d)

/-- 특별한 이해관계(제368조 제3항, 2014. 5. 20. 전에는 제4항): 주주의 입장을 떠나 개인적으로 가지는 이해관계(2007다40000). -/
def SpecialInterest (w : World) : Prop := ∃ t, w.tie = some t

/-- 감사 선임에서 의결권 있는 주식 총수의 100분의 3을 넘는 부분이 있다(제409조 제2항, 1984. 9. 1.부터).
정관이 더 낮은 비율을 정한 것과 상장회사의 특례는 옮기지 않았다. -/
def OverAuditorCap (w : World) : Prop :=
  w.matter = some .auditorElection ∧ (∃ d, w.meetingDate = some d ∧ 19840901 ≤ d) ∧
  ∃ t e v, w.total = some t ∧ w.nonvoting = some e ∧ w.voterShares = some v ∧ 3 * (t - e) < 100 * v

/-- 문제된 주식의 (감사 선임이면 초과분의) 의결권이 제한되는 사유가 있다. 보수 결의의 예외(`BlockWaived`)는 보지 않는다. -/
def VoteBlocked (w : World) : Prop :=
  w.treasury = some true ∨ CrossHeld w ∨ SpecialInterest w ∨ OverAuditorCap w

/-- [법리] 보수 결의에서 이해관계 있는 주주를 빼면 의결권을 행사할 주주가 없는 등의 특별한 사정이 있으면
이해관계를 이유로 제한하지 않는다(2025다219931). -/
def BlockWaived (w : World) : Prop := w.tie = some .ownPay ∧ w.noOtherVoter = some true

/-- 문제된 주식의 의결권을 행사할 수 없다(예외까지 본 결론). -/
def VoteBarred (w : World) : Prop :=
  w.treasury = some true ∨ CrossHeld w ∨ (SpecialInterest w ∧ ¬ BlockWaived w) ∨ OverAuditorCap w

/-! ## 취소사유: 제376조 제1항 -/

/-- 결의방법이 법령·정관에 위반했다. 정족수 미달, 주주 아닌 사람의 행사, 제한된 의결권의 행사, 정당한 행사의 거부. -/
def VotingDefect (w : World) : Prop :=
  QuorumFail w ∨ w.ineligibleVoted = some true ∨ (w.limitedVoted = some true ∧ VoteBarred w) ∨
  w.eligibleRefused = some true

/-- 취소사유가 있다. 내용이 정관에 위반한 것은 1996. 10. 1.(법률 제5053호)부터 취소사유이고 그 전에는 무효사유였다. -/
def CancelGround (w : World) : Prop :=
  ConveningDefect w ∨ VotingDefect w ∨ w.unfair ∨
  (w.contentCharter ∧ ∃ d, w.meetingDate = some d ∧ 19961001 ≤ d)

/-- 결의의 날부터 2월 안에 소를 냈다. 월의 계산은 `WithinMonths`.
[법리] 같은 하자를 이유로 한 부존재·무효확인의 소를 기간 안에 냈으면 취소의 소로 바꾸거나 더한 것이 늦어도
지킨 것으로 본다(2001다45584, 2007다40000). -/
def Timely (w : World) : Prop :=
  ∃ d, w.meetingDate = some d ∧
    ((∃ f, w.suitFiled = some f ∧ WithinMonths w 2 d f) ∨
     (∃ f, w.priorSuitFiled = some f ∧ WithinMonths w 2 d f))

/-- 취소의 소를 2월이 지난 뒤에 냈다. 먼저 낸 부존재·무효확인의 소가 있는지는 보지 않는다(약한 목표). -/
def FiledLate (w : World) : Prop :=
  w.suitKind = some .cancel ∧ ∃ d f, w.meetingDate = some d ∧ w.suitFiled = some f ∧ ¬ WithinMonths w 2 d f

/-- 취소의 소가 제소기간을 지키지 못했다(먼저 낸 소까지 본 결론). -/
def TimeBarred (w : World) : Prop :=
  w.suitKind = some .cancel ∧ ∃ d f g, w.meetingDate = some d ∧ w.suitFiled = some f ∧ w.priorSuitFiled = some g ∧
    ¬ WithinMonths w 2 d f ∧ ¬ WithinMonths w 2 d g

/-- 취소의 소를 낼 수 있는 사람이다: 주주·이사, 1984. 9. 1.(법률 제3724호)부터 감사. -/
def StandingOk (w : World) : Prop :=
  w.plaintiff = some .shareholder ∨ w.plaintiff = some .director ∨
  (w.plaintiff = some .auditor ∧ ∃ d, w.meetingDate = some d ∧ 19840901 ≤ d)

/-- 취소의 소를 낼 수 없는 사람이다. [법리] 소송 중 주주의 지위를 잃은 주주도 원고적격을 잃는다(2015다66397).
부존재·무효확인의 소에는 제소권자의 제한이 없다. -/
def StandingBad (w : World) : Prop :=
  w.suitKind = some .cancel ∧ (w.plaintiff = some .creditor ∨ w.plaintiff = some .stranger ∨
    (w.plaintiff = some .shareholder ∧ w.lostShares = some true))

/-- 결의취소의 소의 요건을 갖추었다. 재량기각(제379조)과 소의 이익(`NoInterest`)은 보지 않으므로 약한 목표다. -/
def Cancelable (w : World) : Prop :=
  w.suitKind = some .cancel ∧ (∃ f, w.suitFiled = some f) ∧
  ((ConveningDefect w ∧ Uncured w) ∨ VotingDefect w ∨ w.unfair ∨
    (w.contentCharter ∧ ∃ d, w.meetingDate = some d ∧ 19961001 ≤ d)) ∧
  Timely w ∧ StandingOk w ∧ ¬ (w.plaintiff = some .shareholder ∧ w.lostShares = some true)

/-! ## 부존재와 무효: 제380조 -/

/-- [법리] 총회결의가 존재한다고 볼 수 없을 정도의 중대한 하자로 판례가 든 것.
* 총회를 연 일이 없이 의사록만 만들었다(2005다73020).
* 소집권한 없는 사람이 이사회 결의도 없이 소집했다(2010다13541). 이사회 결의가 있었으면 취소사유일 뿐이다(93도698).
* 전부 또는 대부분의 주주에게 통지하지 않았다(78다1269).
"중대한 하자"라는 결론 자체를 받는 술어는 두지 않는다(순환). -/
def NonexistGround (w : World) : Prop :=
  w.held = some false ∨ (w.convenor = some .noAuthority ∧ w.boardDecided = some false) ∨
  w.noticeScope = some .mostOmitted ∨ w.noticeScope = some .noneNotified

/-- 결의가 존재하지 않는다: 부존재사유가 있고 전원출석·1인회사의 사정이 없다. -/
def Nonexistent (w : World) : Prop := NonexistGround w ∧ Uncured w

/-- 결의가 무효다: 내용이 법령에 위반했다. 주식평등 위반, 1996. 10. 1. 전의 정관 위반만 옮겼다. -/
def Void (w : World) : Prop :=
  w.unequal ∨ (w.contentCharter ∧ ∃ d, w.meetingDate = some d ∧ d < 19961001)

/-- [법리] 그 결의로 뽑힌 임원이 모두 물러나고 후임이 새 결의로 뽑혔으면, 후임 선임 결의에 하자가 있다는 등의
특별한 사정이 없는 한 앞 결의의 부존재·무효확인이나 취소를 구할 이익이 없다(94다50427). -/
def NoInterest (w : World) : Prop :=
  w.officersLeft = some true ∧ w.successorsElected = some true ∧ ¬ w.successorDefective

/-- [법리] 피고는 회사로 한정된다(80다2425). -/
def WrongDefendant (w : World) : Prop := w.defendantCompany = some false

/-! ## 소수주주의 소집청구: 제366조 -/

/-- 100분의 3(1998. 12. 28. 법률 제5591호 전에는 100분의 5) 이상을 가졌다. 날짜를 모르면 100분의 5가 있어야 선다. -/
def MinorityShare (w : World) : Prop :=
  ∃ h t, w.holding = some h ∧ w.total = some t ∧ 0 < h ∧
    (5 * t ≤ 100 * h ∨ (3 * t ≤ 100 * h ∧ ∃ d, w.claimDate = some d ∧ 19981228 ≤ d))

/-- 법원의 소집허가 요건을 갖추었다(제366조 제1항·제2항). 권리남용이 아니라는 것은 따로다. -/
def ConveneRequisites (w : World) : Prop :=
  MinorityShare w ∧ w.requestMade = some true ∧ w.notConvened = some true

/-- 소집을 허가할 수 없다. [법리] 총회의 권한에 속하지 않는 사항은 목적사항이 될 수 없다.
다만 소집 이유와 맞지 않으면 고칠 기회를 먼저 주어야 한다(2022마5372). -/
def ConveneRefused (w : World) : Prop :=
  w.requestMade = some false ∨ w.notConvened = some false ∨ 
  (w.agendaInPower = some false ∧ w.amendOffered = some true) ∨ w.abuse

/-! ## 해임: 제385조 (감사에는 제415조로 준용) -/

/-- [법리] 해임의 정당한 이유: 법령·정관 위반, 직무 감당 곤란, 능력에 대한 근본적 신뢰의 상실
(2004다25611, 2011다42348). -/
def JustCause (w : World) : Prop := w.breach ∨ w.incapable ∨ w.competenceLost

/-- [법리] 불화 등 주관적 신뢰관계의 상실뿐이면 정당한 이유가 아니다(2004다25611). -/
def NoJustCause (w : World) : Prop := w.discordOnly

/-- 해임으로 인한 손해배상 청구의 요건 가운데 정당한 이유를 뺀 것(제385조 제1항 단서).
[법리] 정관이나 총회 결의로 임기를 정한 경우여야 하고, 상한만 있는 것은 아니다(2001다23928). -/
def RemovedInTerm (w : World) : Prop :=
  w.removedByMeeting = some true ∧ w.removedFrom = some .board ∧ w.term = some .fixed ∧ w.beforeTermEnd = some true

def RemovalDamages (w : World) : Prop := RemovedInTerm w ∧ NoJustCause w

/-- 제385조 제1항 단서의 배상을 청구할 수 없는 사유. [법리] 대표이사 지위에서만 해임된 경우에는
이사회가 했든 총회가 했든 유추적용하지 않는다(2004다25123, 2020다245552). -/
def NoRemovalDamages (w : World) : Prop :=
  w.term = some .capOnly ∨ w.term = some .unspecified ∨ w.beforeTermEnd = some false ∨
  w.removedFrom = some .repOnly ∨ JustCause w

/-- 부정행위 또는 법령·정관에 위반한 중대한 사실. [법리] 납입가장은 여기에 든다(2010다35985). -/
def Misconduct (w : World) : Prop := w.act = some .shamPayment ∨ w.graveMisconduct

/-- 해임의 소(제385조 제2항): 부결한 결의의 날부터 1월 안. -/
def RemovalSuit (w : World) : Prop :=
  Misconduct w ∧ w.removalRejected = some true ∧ MinorityShare w ∧
  ∃ d f, w.meetingDate = some d ∧ w.suitFiled = some f ∧ WithinMonths w 1 d f

/-! ## 보수: 제388조 (감사에는 제415조로 준용) -/

/-- 제388조가 미치는 돈이다. [법리] 이름을 묻지 않고 직무집행의 대가면 든다. 해직보상금에도 유추한다(2004다49570). -/
def Covered (w : World) : Prop :=
  (w.office = some .director ∨ w.office = some .auditor) ∧ w.payForOffice

/-- 정관이나 총회 결의 `b`로 그 지급이 정해졌다. [법리] 총액·한도만 정하고 개별 지급을 이사회에 맡길 수는 있으나
대표이사가 정하게 할 수 없고, 한도 안이라는 것만으로는 부족하다(2025다214605, 2018다290436). -/
def SetBy (w : World) (b : Option PayBasis) : Prop :=
  b = some .fixed ∨ (b = some .cap ∧ w.allocator = some .board)

/-- `b`로는 그 지급이 정해지지 않았다. -/
def NotSetBy (w : World) (b : Option PayBasis) : Prop :=
  b = some .absent ∨ b = some .blanket ∨ (b = some .cap ∧ w.allocator = some .notBoard)

/-- 정관으로도 주주총회 결의로도 정해지지 않았다. -/
def NoStatutoryBasis (w : World) : Prop := NotSetBy w w.charterPay ∧ NotSetBy w w.meetingPay

/-- 보수의 근거가 있다. [법리] 1인회사에서는 그 주주의 승인을 총회 결의로 본다(2004다25123). 명의를 빌린 경우는 `SoleOwner`.
청구액이 정한 범위 안인지, 그 결의가 배임적이어서 효력이 없는지는 보지 않는다(약한 목표). -/
def PayFixed (w : World) : Prop :=
  SetBy w w.charterPay ∨ SetBy w w.meetingPay ∨ (SoleOwner w ∧ w.soleApproved = some true)

/-- 근거 없는 보수여서 청구할 수 없다(받았으면 부당이득이다).
[법리] 1인회사가 아니면 주주들의 동의로 총회 결의를 갈음하지 못한다(2022다217513, 2023다269818). "특별한 사정"은 옮기지 않았다. -/
def PayBarred (w : World) : Prop :=
  Covered w ∧ NoStatutoryBasis w ∧ (w.soleShareholder = some false ∨ w.soleApproved = some false)

/-! ## 일반 정리 -/

theorem nonexistent_of_not_held (w : World) (h : w.held = some false) (hc : Uncured w) : Nonexistent w :=
  ⟨Or.inl h, hc⟩

/-- 전원출석도 아니고 1인회사도 아니면 하자가 치유되지 않는다. -/
theorem uncured (w : World) (h1 : w.allAgreed = some false) (h2 : w.soleShareholder = some false) :
    Uncured w := by simp [Uncured, h1, h2]

theorem not_cured_of_uncured (w : World) (h : Uncured w) : ¬ Cured w := by
  rintro (h1 | ⟨⟨h1, _⟩, h2⟩)
  · exact h.1 h1
  · exact h.2 ⟨h1, h2⟩

/-- 근거가 있으면 보수 청구가 막히지 않는다. -/
theorem not_barred_of_fixed (w : World) (h : PayFixed w) : ¬ PayBarred w := by
  rintro ⟨_, ⟨hc, hm⟩, ha⟩
  rcases h with (h | h) | (h | h) | ⟨⟨h, _⟩, h'⟩ <;> rcases hc with hc | hc | hc <;> rcases hm with hm | hm | hm <;>
    rcases ha with ha | ha <;> simp_all

/-- 통지기간을 지킨 것과 어긴 것은 함께 설 수 없다. -/
theorem notice_exclusive (w : World) (h : NoticeInTime w) : ¬ NoticeLate w := by
  rintro ⟨s, m, hs, hm, hl⟩
  obtain ⟨s', m', hs', hm', hi⟩ := h
  rw [hs] at hs'; rw [hm] at hm'
  cases hs'; cases hm'
  unfold Within2Weeks Within10Days at *
  rcases hi with hi | ⟨hi, hd, c, hc, hlt⟩
  · rcases hl with hl | ⟨hl, _⟩ <;> omega
  · rcases hl with hl | ⟨_, hl | ⟨c', hc', hge⟩⟩
    · omega
    · exact absurd hd (Nat.not_le.mpr hl)
    · rw [hc] at hc'; cases hc'; exact absurd hge (Int.not_le.mpr hlt)

/-- 정족수를 채운 것과 법정 정족수에 미달한 것은 함께 설 수 없다(정관의 의사정족수는 따로다). -/
theorem quorum_exclusive (w : World) (h : QuorumMet w) (hc : w.charterAttend = none) : ¬ QuorumFail w := by
  obtain ⟨d, m, t, p, f, hd, hm, ht, hp, hf, hq⟩ := h
  rintro (⟨d', m', t', e', p', f', hd', hm', ht', he', _, _, _, hp', hf', hq'⟩ | ⟨_, _, t', e', p', _, _, _, hn⟩)
  · rw [hd] at hd'; rw [hm] at hm'; rw [ht] at ht'; rw [hp] at hp'; rw [hf] at hf'
    cases hd'; cases hm'; cases ht'; cases hp'; cases hf'
    exact hq' hq
  · exact hn (by intro a b hab; rw [hc] at hab; cases hab)

/-- 모델을 적을 때 쓰는 기본값. -/
def World.base : World where
  meetingDate := none
  noticeSent := none
  capital := none
  boardDecided := none
  convenor := none
  noticeScope := none
  noticeWritten := none
  agendaNotified := none
  held := none
  allAgreed := none
  soleShareholder := none
  registeredSole := none
  soleDecided := none
  matter := none
  total := none
  nonvoting := none
  auditorExcess := none
  present := none
  votesFor := none
  charterAttend := none
  ineligibleVoted := none
  eligibleRefused := none
  treasury := none
  suitKind := none
  parentShare := none
  interestExcess := none
  limitedVoted := none
  statutoryQuorum := none
  crossHolder := none
  crossHeld := none
  crossTotal := none
  tie := none
  noOtherVoter := none
  voterShares := none
  plaintiff := none
  lostShares := none
  defendantCompany := none
  suitFiled := none
  priorSuitFiled := none
  extendedEnd := none
  officersLeft := none
  successorsElected := none
  holding := none
  claimDate := none
  requestMade := none
  notConvened := none
  agendaInPower := none
  amendOffered := none
  removedByMeeting := none
  removedFrom := none
  term := none
  beforeTermEnd := none
  removalRejected := none
  act := none
  office := none
  charterPay := none
  meetingPay := none
  allocator := none
  soleApproved := none
  unfair := False
  contentCharter := False
  unequal := False
  successorDefective := False
  isSub := False
  abuse := False
  discordOnly := False
  breach := False
  incapable := False
  competenceLost := False
  graveMisconduct := False
  payForOffice := False

end VJK.Civil.ShareholderMeeting
