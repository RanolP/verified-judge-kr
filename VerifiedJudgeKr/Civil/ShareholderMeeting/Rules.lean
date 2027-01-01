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
  /-- 액은 총회에 맡기면서 퇴직금의 하한을 셈할 수 있게 정했다(예: "근로기준법의 금액 이상"). 이때는 `blanket`으로 적지 않는다. -/
  | floor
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
  | unspecified
  deriving Repr, DecidableEq

/-- 임기에 관한 정관의 문구(사실). 그것이 임기를 정한 것인지는 `NoTermSet`이 정한다. -/
inductive TermClause
  /-- "이사의 임기는 3년을 초과하지 못한다"(제383조 제2항과 같은 문구). -/
  | notOver
  /-- "이사의 임기는 3년으로 한다". -/
  | years
  deriving Repr, DecidableEq

/-- 회사가 임원에게 어떤 이름으로 돈을 주었나(사실). -/
inductive PaidAs
  /-- 재직 중의 보수·급여. -/
  | salary
  /-- 그 밖의 이름. 규칙은 판단하지 않는다. -/
  | other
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

/-- 의결권을 대리행사하려는 사람이 총회에 낸 위임장(사실). -/
inductive ProxyPaper
  | original
  | photocopy
  /-- 팩스로 받아 출력한 것. -/
  | fax
  deriving Repr, DecidableEq

/-- 주주명부에서 문제된 사람의 상태(사실). 둘은 함께 있을 수 없다. 이름이 적힌 명부가 적법하게 작성된 것인지 다툼이면 어느 쪽으로도 적지 않는다. -/
inductive Entry
  /-- 그 주식의 주주로 올라 있다. -/
  | listed
  /-- 주주로 올라 있지 않다. 명의개서를 했다고 인정되지 않은 것을 포함한다. -/
  | notListed
  deriving Repr, DecidableEq

/-- 회사가 해산한 사유(사실). -/
inductive Dissolution
  /-- 법원의 해산명령·해산판결(제227조 제6호, 제517조 제1호). -/
  | court
  /-- 존립기간의 만료. -/
  | term
  deriving Repr, DecidableEq

/-- 부존재확인으로 얻는다고 원고가 내세운 이익의 내용(사실). 그것이 법률상 이익인지는 `IndirectInterest`가 정한다. -/
inductive Benefit
  /-- 원고가 주주로 있을 뿐인 회사(다투는 결의를 한 회사의 완전모회사 등)의 재산이 느는 것. -/
  | wealthOfOwned
  /-- 그 밖의 이익. 규칙은 판단하지 않는다. -/
  | other
  deriving Repr, DecidableEq

/-- 결의의 하자로 내세운 것(사실). -/
inductive Alleged
  /-- 정관변경에 종류주주총회의 결의(제435조 제1항)가 없었다는 것뿐이다. -/
  | noClassVote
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
  -- 2027-01에 더한 필드. 기본값은 "판결문이 말하지 않음"(평가는 거짓)이다.
  -- "문제된 사람"은 쟁점마다 한 사람(무리)이다: 소를 낸 사람, 통지를 받지 못한 사람, 서면으로 동의했다는 사람.
  -- 문제된 사람과 주주명부
  /-- 문제된 사람은 주식을 양수·상속·담보 등으로 남에게서 취득했다(고 하는) 사람이다. `some false`는 회사 설립·신주발행 때의 인수인이라는 것이다. -/
  transferee : Option Bool := none
  entry : Option Entry := none
  /-- [평가] 명의개서청구가 부당하게 지연되거나 거절되었다는 등의 극히 예외적인 사정이 있다. -/
  renameRefused : Prop := False
  /-- 그 주식에 주권이 발행되어 있다. -/
  certIssued : Option Bool := none
  /-- 문제된 사람이 주권(1984. 9. 1. 전에는 배서한 주권 또는 주권과 양도증서)을 교부받았다. -/
  certGiven : Option Bool := none
  /-- 문제된 사람 이름으로 주주명부에 적힌 주식의 수(담보로 양도받은 것인지를 묻지 않는다). -/
  registeredHolding : Option Nat := none
  /-- 문제된 사람이 이름만 빌려준 형식주주라는 사실이 인정되었다. `some false`는 인정할 증거가 없다고 한 것을 포함한다. -/
  nomineeShown : Option Bool := none
  /-- 문제된 명의개서 바로 앞의 주주명부에 그 사람이 주주로 적혀 있었다. -/
  priorRegistered : Option Bool := none
  /-- 그 사람이 주식을 양도한 적이 없고 새 명의인이 취득을 증명하지도 않았는데, 회사가 그것을 알면서 명의를 바꾸었다. -/
  renamedUnproven : Option Bool := none
  /-- 그 사람이 가졌던 주식의 수. -/
  holderShares : Option Nat := none
  /-- 그 사람에게 소집통지를 하지 않았다. -/
  unnotified : Option Bool := none
  -- 소의 이익
  /-- 그 쟁점에서 원고가 소를 낼 근거로 내세운 지위 전부. 그 지위가 다툼이면 `plaintiff`에 적지 않고 여기에 적는다. -/
  claimsAs : Option (List Party) := none
  /-- 원고를 이사(감사)로 뽑았다는 결의가 실제로 있었다. `some false`는 의사록만 임의로 만든 것이다. -/
  elected : Option Bool := none
  /-- 채권자인 원고가 그 결의로 자기의 권리·법적 지위에 어떤 구체적이고 직접적인 영향을 받는지를 주장했다.
  `some false`는 그런 주장이 없었다는 것이다(영향이 있는지의 평가가 아니다). -/
  effectPleaded : Option Bool := none
  /-- 다투는 결의가 있었다고 볼 외관적 징표(그 결의를 한 총회, 의사록·결의서·등기의 기재 등)가 있다. -/
  trace : Option Bool := none
  /-- 다투는 결의 뒤에 새로 총회를 열어 그 결의를 추인하거나 같은 안건을 다시 결의했다. -/
  ratified : Option Bool := none
  /-- [평가] 그 새 결의가 하자로 부존재·무효이거나 취소되었다는 등의 특별한 사정이 있다. -/
  ratifyDefective : Prop := False
  dissolvedBy : Option Dissolution := none
  /-- 해산 뒤 법원이 청산인을 선임했다. -/
  courtLiquidator : Option Bool := none
  /-- 청구에 청산인을 선임한 결의의 효력을 다투는 것이 들어 있다. -/
  liquidatorClaim : Option Bool := none
  /-- 원고는 다투는 그 결의로 이사(감사)직에서 해임되었다고 된 사람이다. -/
  removedByThis : Option Bool := none
  /-- 원고가 확인판결로 그 이익을 얻는다고 내세웠다(또는 법원이 그 이익이 있는지를 따졌다). -/
  benefit : Benefit → Option Bool := fun _ => none
  -- 총회의 진행과 소집
  /-- 결의가 소집통지한 일시의 총회에서 이루어졌다. `some false`는 그 총회가 개회하지 못했거나 산회된 뒤 따로 모여 한 결의다. -/
  heldAsNoticed : Option Bool := none
  /-- 따로 모인 그 자리에 새 소집통지나 앞 총회의 연기·속행 결의가 있었다. `some false`는 찾아볼 수 없다는 것을 포함한다. -/
  reconvened : Option Bool := none
  /-- 주주가 (직접 또는 대리로) 한 사람이라도 출석했다. `some false`는 주주 아닌 사람들만 모였다는 것이다. -/
  holdersAttended : Option Bool := none
  /-- 앞 회의에서 기일을 정해 속행(연기)하기로 결의하고 그에 따라 이어서 연 회의다. -/
  continued : Option Bool := none
  /-- 앞 회의와 같은 안건을 다루었다. -/
  sameAgenda : Option Bool := none
  /-- 앞 회의에서 그 안건의 가부를 의결했다. -/
  votedEarlier : Option Bool := none
  /-- [평가] 당초의 회의일부터 상당한 기간 안에 이어서 열렸다. -/
  gapReasonable : Prop := False
  /-- 개회를 선언한 뒤 의안을 다 다루지 않았는데, 주주들이 연기·폐회를 결의하지 않은 채 의장이 스스로 퇴장했다. -/
  chairLeft : Option Bool := none
  /-- 퇴장 때 남아 있던 주주들이 임시의장을 뽑아 회의를 이어 갔다. -/
  remainingContinued : Option Bool := none
  /-- 이사 직무집행정지 가처분으로 선임된 직무대행자가 총회를 소집했다. -/
  convenedByActing : Option Bool := none
  /-- 그 소집에 법원의 허가가 있었다. `some false`는 허가를 받았다고 인정되지 않은 것을 포함한다. -/
  courtLeave : Option Bool := none
  /-- 종류주주총회의 결의가 있었다. -/
  classVote : Option Bool := none
  alleged : Option Alleged := none
  -- 의결권의 행사
  proxyPaper : Option ProxyPaper := none
  /-- 신분증 사본·인감증명서·참석장처럼 회사가 위임장에 더해 요구한 서류가 없다는 이유로 회사가 대리행사를 거부했다. -/
  refusedForExtra : Option Bool := none
  /-- 그 의결권은 주식을 취득한 것이 아니라 특정한 총회에 한정해 위임받은 것이다. -/
  proxyForMeeting : Option Bool := none
  /-- 위임장에 개별 안건에 대한 찬부의 의견을 적게 했다. -/
  proxyWithViews : Option Bool := none
  /-- 주주가 특약으로 주주권을 포기하거나 의결권의 행사를 남에게 맡기기로 했을 뿐이고 주식을 양도·소각한 것은 아니다. -/
  waivedByDeal : Option Bool := none
  /-- 의결권행사금지 가처분(같은 효력의 조정)을 어긴 표까지 넣은 찬성 의결권의 수. 그 표의 효력이 다툼이면 `votesFor`는 적지 않는다. -/
  castFor : Option Nat := none
  /-- 그 가처분의 본안소송에서 가처분채권자가 져서 판결이 확정되었다. -/
  mainSuitLost : Option Bool := none
  /-- 정관이 (최대주주가 아닌) 주주에게도 특수관계인 등의 주식을 합산해 100분의 3을 넘는 의결권을 제한한다. -/
  charterPools : Option Bool := none
  /-- 문제된 주주가 최대주주다. -/
  largest : Option Bool := none
  /-- 합산된 주주와 특수관계인 등이 각각 가진 의결권 있는 주식의 수. -/
  pooledHoldings : Option (List Nat) := none
  /-- 회사가 그 전원에게 합계로 허용한 의결권의 수. -/
  allowedVotes : Option Nat := none
  -- 소집청구
  /-- 청구하는 주주가 구 증권거래법 제191조의13 제5항의 6월 보유 요건을 갖추었다. -/
  heldSixMonths : Option Bool := none
  /-- 청구한 목적사항이 대표이사의 선임·해임이다. -/
  agendaRep : Option Bool := none
  /-- 정관이 대표이사의 선임·해임을 주주총회의 결의사항으로 정했다. -/
  charterGivesRep : Option Bool := none
  -- 해임
  /-- 임기만료·사임으로 퇴임했으나 후임이 취임할 때까지 이사의 권리의무를 행사하고 있는 사람이다(제386조 제1항). -/
  holdover : Option Bool := none
  -- 2027-01 강도 점검에서 더한 필드
  /-- [평가][법리] 기댄 법리가 "특별한 사정이 없는 한"으로 남긴 예외에 드는 사정이 있다(직무대행자의 소집이면 가처분명령에 다른 정함이
  있는 것도 넣는다). 규칙이 따로 적은 예외(전원출석, 1인회사, 후임 선임의 하자, 명의개서의 부당한 거절 등)는 넣지 않는다. 판결문이 이런 사정이
  없다고 말하지 않으면 목표를 `w.special ∨ …`로 적어 드러낸다. -/
  special : Prop := False
  /-- 선임할 때 주주총회 결의로 임기를 정했다. -/
  termAtElection : Option Bool := none
  termClause : Option TermClause := none
  /-- 후임을 선임한 새 결의가 (무권리자의 소집 밖의) 하자로 부존재·무효이거나 취소되었다는 것이 드러났다. `some false`는 그렇게 볼 자료가 없다는 것이다. -/
  successorFlawShown : Option Bool := none
  /-- 앞 결의를 추인한 새 결의가 부존재·무효이거나 취소되었다는 것이 드러났다. `some false`는 그렇게 볼 자료가 없다는 것이다. -/
  ratifyFlawShown : Option Bool := none
  /-- 회사가 명의개서청구를 받고도 부당하게 거절·지체한 사실이 인정되었다. `some false`는 그런 사실을 인정할 증거가 없다는 것을 포함한다. -/
  refusalShown : Option Bool := none
  paidAs : Option PaidAs := none
  /-- 의장이 퇴장할 때 주주들 쪽이 폭력·점거 등으로 의사진행을 방해했다고 인정되었다. `some false`는 인정하기에 부족하다는 것을 포함한다. -/
  obstructed : Option Bool := none
  /-- 결의할 때 주주 전원이 총회장에 나와 있었다. 투표를 했는지는 묻지 않는다. -/
  allAttended : Option Bool := none
  /-- 문제된 사람이 그 총회에 출석했다. `some false`는 출석해 결의한 사람들 가운데 그 사람이 없다는 것이다. -/
  holderAttended : Option Bool := none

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
두 법리 모두 "특별한 사정이 없는 한"이라는 예외를 남기므로 `special`로 드러낸다. -/
def Cured (w : World) : Prop :=
  (w.allAgreed = some true ∨ (SoleOwner w ∧ w.soleDecided = some true)) ∧ ¬ w.special

/-- [법리 whole_meeting][법리 one_person] 하자를 묻지 않는 예외(전원출석총회 92다48727·96다24309, 1인회사 93다8702)에 들지 않는다: 전원출석도 아니고
1인 주주(명의를 빌린 경우 포함)의 의사로 결의한 것도 아니다. `¬ Cured`보다 강하다: 2017. 3. 23. 이후의
명의를 빌린 1인회사는 `Cured`도 `Uncured`도 아니다(`SoleOwner`). 하자가 남는다는 결론에는 이것을 쓴다. -/
def Uncured (w : World) : Prop :=
  w.allAgreed ≠ some true ∧ ¬ (w.soleShareholder = some true ∧ w.soleDecided = some true)

/-- 직무대행자는 법원의 허가 없이 회사의 상무에 속하지 않는 행위를 하지 못한다(제408조 제1항). [법리] 이사회의 구성을 바꾸는 안건이나
제374조의 특별결의사항으로 총회를 소집하는 것은 상무가 아니어서, 허가 없이 소집한 총회의 결의는 취소사유가 있다(2006다62362).
가처분명령에 다른 정함이 있으면 다르다(같은 항. `special`로 드러낸다). 정기총회면 그 안건의 결의에만 미친다. -/
def ActingDefect (w : World) : Prop :=
  w.convenedByActing = some true ∧ w.courtLeave = some false ∧ ¬ w.special ∧
  (w.matter = some .directorElection ∨ w.matter = some .directorRemoval ∨ w.matter = some .businessTransfer)

/-- 소집절차가 법령에 위반했다. 이사회가 소집을 결정하고(제362조), 회일 2주 전에 목적사항을 적은 서면으로 각 주주에게 통지해야 한다(제363조).
[법리] 통지한 목적사항이 아닌 안건을 결의한 것은 특별한 사정이 없는 한 법령에 위반한 것이다(79다19).
직무대행자가 허가 없이 상무 밖의 안건으로 소집한 것(`ActingDefect`)도 소집절차의 하자다. -/
def ConveningDefect (w : World) : Prop :=
  w.boardDecided = some false ∨ w.convenor = some .noAuthority ∨
  w.noticeScope = some .someOmitted ∨ w.noticeScope = some .mostOmitted ∨ w.noticeScope = some .noneNotified ∨
  w.noticeWritten = some false ∨ (w.agendaNotified = some false ∧ ¬ w.special) ∨ NoticeLate w ∨ ActingDefect w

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

/-- 정관의 의사정족수를 채웠다: 결의할 때 주주 전원이 나와 있었으므로 정관이 총수의 얼마를 요구하든 찬다. [법리 charter_quorum] 집중투표로
이사를 선임할 때도 정관의 의사정족수를 채워야 하고, 출석해 투표하지 않고 기권한 주주도 출석한 것으로 센다(2016다217741). -/
def CharterQuorumMet (w : World) : Prop :=
  w.allAttended = some true ∧ ∃ a b, w.charterAttend = some (a, b) ∧ ∀ t, 0 < t → a * t < b * t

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

/-! ### 대리행사의 거부와 합산조항(2027-01에 더한 규칙) -/

/-- 대리권을 증명하는 서면(제368조 제2항, 2014. 5. 20. 전에는 제3항)은 위임장이다. [법리] 회사가 더 요구한 서류가 없다는 이유로 위임장 원본을 낸
대리인의 행사를 거부할 수 없다(2005다22701). 그 판결은
다른 방법으로 위임을 증명할 수 있으면 그렇다고 했다. 원본이면 일응 증명된다는 것은 2003다29616이다. 위임이 진정한지 의심할 만한 특별한 사정은
`special`로 드러낸다. -/
def ProxyRefusal (w : World) : Prop := w.proxyPaper = some .original ∧ w.refusedForExtra = some true ∧ ¬ w.special

/-- 1주 1의결권(제369조 제1항)은 강행규정이다. [법리] 최대주주가 아닌 주주에게 특수관계인 등의 주식을 합산해 감사 선임의 의결권을 제한하는
정관조항은 법률에 근거가 없어 무효다(2009다51820). 구 증권거래법 제191조의11은 2000. 1. 21.(법률 제6176호) 전에는 모든 주주에게 합산을
적용했으므로 그날부터만 선다. 각 주주가 혼자서 100분의 3을 넘는 부분의 제한(제409조 제2항)은 남는다. -/
def PoolClauseVoid (w : World) : Prop :=
  w.matter = some .auditorElection ∧ w.charterPools = some true ∧ w.largest = some false ∧
  ∃ d, w.meetingDate = some d ∧ 20000121 ≤ d

/-- 주주마다 의결권 있는 주식 총수 `v`의 100분의 3까지만 세어 더한 의결권의 수(제409조 제2항). -/
def cappedSum (v : Nat) : List Nat → Nat
  | [] => 0
  | h :: hs => min h (3 * v / 100) + cappedSum v hs

theorem le_cappedSum {v x : Nat} {hs : List Nat} (hx : x ∈ hs) : min x (3 * v / 100) ≤ cappedSum v hs := by
  induction hs with
  | nil => cases hx
  | cons h t ih =>
    rcases List.mem_cons.mp hx with rfl | hx
    · exact Nat.le_add_right _ _
    · exact Nat.le_trans (ih hx) (Nat.le_add_left _ _)

/-- 가진 수가 서로 다른 두 주주만 보아도 그 둘에게 허용할 의결권의 합보다 작을 수 없다. -/
theorem two_le_cappedSum {v x y : Nat} {hs : List Nat} (hx : x ∈ hs) (hy : y ∈ hs) (hne : x ≠ y) :
    min x (3 * v / 100) + min y (3 * v / 100) ≤ cappedSum v hs := by
  induction hs with
  | nil => cases hx
  | cons h t ih =>
    rcases List.mem_cons.mp hx with rfl | hx' <;> rcases List.mem_cons.mp hy with rfl | hy'
    · exact absurd rfl hne
    · exact Nat.add_le_add_left (le_cappedSum hy') _
    · rw [Nat.add_comm]; exact Nat.add_le_add_left (le_cappedSum hx') _
    · exact Nat.le_trans (ih hx' hy') (Nat.le_add_left _ _)

/-- 무효인 합산조항에 따라 주주마다 제한한 것보다 적은 의결권만 허용했다: 결의방법이 법령에 위반했다. 취소의 소의 다른 요건은 보지 않는다. -/
def PoolOverLimited (w : World) : Prop :=
  PoolClauseVoid w ∧ ∃ t e hs a, w.total = some t ∧ w.nonvoting = some e ∧ w.pooledHoldings = some hs ∧
    w.allowedVotes = some a ∧ a < cappedSum (t - e) hs

/-! ## 취소사유: 제376조 제1항 -/

/-- 결의방법이 법령·정관에 위반했다. 정족수 미달, 주주 아닌 사람의 행사, 제한된 의결권의 행사, 정당한 행사의 거부(추가 서류가 없다는 이유로
위임장 원본을 물리친 것, 무효인 합산조항으로 넘치게 제한한 것 포함). -/
def VotingDefect (w : World) : Prop :=
  QuorumFail w ∨ w.ineligibleVoted = some true ∨ (w.limitedVoted = some true ∧ VoteBarred w) ∨
  w.eligibleRefused = some true ∨ ProxyRefusal w ∨ PoolOverLimited w

/-- 취소사유가 있다(제376조 제1항): 소집절차나 결의방법이 법령·정관에 위반하거나 현저하게 불공정하다. 내용이 정관에 위반한 것은 1996. 10. 1.(법률 제5053호)부터 취소사유이고 그 전에는 무효사유였다. -/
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

/-- 취소의 소가 제소기간(제376조 제1항의 2월)을 지키지 못했다. 먼저 낸 부존재·무효확인의 소의 날로 따져도 그렇다([법리 prior_suit], `Timely`). -/
def TimeBarred (w : World) : Prop :=
  w.suitKind = some .cancel ∧ ∃ d f g, w.meetingDate = some d ∧ w.suitFiled = some f ∧ w.priorSuitFiled = some g ∧
    ¬ WithinMonths w 2 d f ∧ ¬ WithinMonths w 2 d g

/-- 취소의 소를 낼 수 있는 사람이다(제376조 제1항): 주주·이사, 1984. 9. 1.(법률 제3724호)부터 감사.
[법리 any_shareholder_sues] 참석권을 침해받지 않은 주주도 다른 주주에 대한 소집절차의 하자를 이유로 낼 수 있다(2001다45584). -/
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

/-- [법리 minor_defects] 소집권한 있는 사람(법원의 허가를 받은 소수주주 포함)이 소집해 실제로 연 총회에, 총 주식의 과반수를 가진 주주가 출석해
출석한 주주 전원의 찬성으로 결의했으면, 일부 주주에게 통지를 빠뜨린 것은 취소사유일 뿐이고 부존재·무효사유가 아니다(80다2745, 86다카553). -/
def MinorDefectOnly (w : World) : Prop :=
  (w.convenor = some .authorized ∨ w.convenor = some .courtPermitted) ∧ w.held = some true ∧
  w.noticeScope = some .someOmitted ∧
  ∃ t p, w.total = some t ∧ w.present = some p ∧ w.votesFor = some p ∧ t < 2 * p

/-- 결의가 무효다: 내용이 법령에 위반했다. 주식평등 위반, 1996. 10. 1. 전의 정관 위반만 옮겼다. -/
def Void (w : World) : Prop :=
  w.unequal ∨ (w.contentCharter ∧ ∃ d, w.meetingDate = some d ∧ d < 19961001)

/-- [법리] 그 결의로 뽑힌 임원이 모두 물러나고 후임이 새 결의로 뽑혔으면, 후임 선임 결의에 하자가 있다는 등의
특별한 사정이 없는 한 앞 결의의 부존재·무효확인이나 취소를 구할 이익이 없다(94다50427). 그런 하자가 있다고 볼 자료가 없으면 특별한 사정이
없는 것으로 다룬다. -/
def NoInterest (w : World) : Prop :=
  w.officersLeft = some true ∧ w.successorsElected = some true ∧
  (w.successorFlawShown = some false ∨ ¬ w.successorDefective)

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
[법리] 정관이나 총회 결의로 임기를 정한 경우여야 한다(2001다23928). [법리 removal_by_meeting] 단서는 주주총회 결의로 해임한 경우에만 적용되고,
의원면직의 형식으로 해임된 경우에는 적용되지 않는다(92다3298). -/
def RemovedInTerm (w : World) : Prop :=
  w.removedByMeeting = some true ∧ w.removedFrom = some .board ∧ w.term = some .fixed ∧ w.beforeTermEnd = some true

/-- 제385조 제1항 단서의 배상책임이 있다: 임기를 정한 이사를 주주총회 결의로 임기 전에 정당한 이유 없이 해임했다. -/
def RemovalDamages (w : World) : Prop := RemovedInTerm w ∧ NoJustCause w

/-- 임기를 정하지 않았다. [법리 term_fixed] "임기를 정한 경우"란 정관이나 주주총회 결의로 정한 경우이고, 정하지 않았으면 최장기인 3년이 지나기 전에
해임해도 배상을 청구할 수 없다(2001다23928, 2020다285697). [법리 term_cap_clause] 제383조 제2항과 같은 "3년을 초과하지 못한다"는 정관
문구는 임기를 3년으로 정한 것이 아니다(2001다23928). -/
def NoTermSet (w : World) : Prop := w.termAtElection = some false ∧ w.termClause = some .notOver

/-- 제385조 제1항 단서의 배상을 청구할 수 없는 사유. [법리] 대표이사 지위에서만 해임된 경우에는
이사회가 했든 총회가 했든 유추적용하지 않는다(2004다25123, 2020다245552). -/
def NoRemovalDamages (w : World) : Prop :=
  NoTermSet w ∨ w.term = some .unspecified ∨ w.beforeTermEnd = some false ∨
  w.removedFrom = some .repOnly ∨ JustCause w

/-- 부정행위 또는 법령·정관에 위반한 중대한 사실(제385조 제2항). [법리] 납입가장은 "특별한 다른 사정이 없는 한" 여기에 든다(2010다35985). -/
def Misconduct (w : World) : Prop := (w.act = some .shamPayment ∧ ¬ w.special) ∨ w.graveMisconduct

/-- 해임의 소(제385조 제2항): 부결한 결의의 날부터 1월 안. -/
def RemovalSuit (w : World) : Prop :=
  Misconduct w ∧ w.removalRejected = some true ∧ MinorityShare w ∧
  ∃ d f, w.meetingDate = some d ∧ w.suitFiled = some f ∧ WithinMonths w 1 d f

/-! ## 보수: 제388조 (감사에는 제415조로 준용) -/

/-- 이사·감사의 보수다. 재직 중의 보수·급여라는 이름으로 준 돈은 제388조가 말하는 보수 그 자체다. [법리 pay_scope] 다른 이름의 돈도 직무집행의
대가면 든다(2018다290436). [법리] 해직보상금에도 유추한다(2004다49570). 이름만으로 정해지지 않는 것은 `payForOffice`로 받는다. -/
def PaidForOffice (w : World) : Prop := w.payForOffice ∨ w.paidAs = some .salary

/-- 제388조가 미치는 돈이다. -/
def Covered (w : World) : Prop :=
  (w.office = some .director ∨ w.office = some .auditor) ∧ PaidForOffice w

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
[법리 pay_consent] 1인회사가 아니면 "특별한 사정이 없는 한" 주주들의 동의로 총회 결의를 갈음하지 못한다(2016다241515, 2022다217513,
2023다269818). 그 예외는 `special`로 드러낸다. -/
def PayBarred (w : World) : Prop :=
  Covered w ∧ NoStatutoryBasis w ∧ ((w.soleShareholder = some false ∧ ¬ w.special) ∨ w.soleApproved = some false)

/-! ## 2027-01에 더한 규칙

기존 정의는 고치지 않았다. 근거가 이 영역의 어느 판결인지는 `rules.json`의 `doctrines`에 있다. "특별한 사정"의 예외를 옮기지 못한 것은
약한 목표로 센다. -/

/-! ### 주주명부와 주주권 -/

/-- 문제된 사람은 취득한 주식을 회사에 대항하지 못한다: 취득자의 이름이 주주명부에 없으면 회사에 대항하지 못한다
(제337조 제1항, 1984. 9. 1. 전에는 제337조). 이름이 적힌 명부가 적법한지(작성 권한, 청구의 유무)는 말하지 않는다.
부당한 거절의 예외(2015다248342 전원합의체)는 `renameRefused`로 따로 본다. -/
def Unregistered (w : World) : Prop :=
  w.transferee = some true ∧ w.entry = some .notListed

/-- 주권이 발행된 주식을 산 사람이 주권을 교부받지 않았다: 주식을 취득하지 못했다(제336조 제1항). -/
def NoCert (w : World) : Prop := w.certIssued = some true ∧ w.certGiven = some false

/-- [법리 register_entry] 명의개서청구가 부당하게 지연·거절되었다는 극히 예외적인 사정(2015다248342 전원합의체)이 없다: 그런 사실을 인정할 증거가
없거나, 없다는 판단이 있다. -/
def RefusalExcluded (w : World) : Prop := w.refusalShown = some false ∨ ¬ w.renameRefused

/-- 원고가 내세운 지위 하나가 결의를 다툴 근거가 되지 못한다.
* 주주: 명의개서가 없고 부당한 거절의 예외도 없거나(2015다248342, 90다6774, 2015다255258), 주식을 취득하지 못했다(제336조 제1항).
* 이사·감사: 그를 뽑았다는 결의가 의사록에만 있다(이사는 주주총회에서 선임한다. 제382조 제1항).
* 채권자: [법리] 결의가 채권자의 권리나 법적 지위를 구체적으로 침해하고 직접 영향을 미치는 때에만 부존재확인을 구할 이익이 있다
  (76다878, 79다2267, 91다45141). 여기서는 그런 영향을 주장하지도 않은 때만 다룬다. 주장한 영향이 충분한지는 말하지 않는다. -/
def CapacityFails (w : World) : Party → Prop
  | .shareholder => (Unregistered w ∧ RefusalExcluded w) ∨ NoCert w
  | .director | .auditor => w.elected = some false
  | .creditor => w.effectPleaded = some false
  | .stranger => False

/-- 원고가 내세운 지위가 하나도 결의를 다툴 근거가 되지 못한다. 부당한 명의개서 거절이 있었는지를 판결문이 말하지 않으면 목표를
`w.renameRefused ∨ ClaimFails w`로 적는다(약한 목표). -/
def ClaimFails (w : World) : Prop :=
  ∃ l, w.claimsAs = some l ∧ l ≠ [] ∧ ∀ c ∈ l, CapacityFails w c

/-- [법리] 주주명부에 주주로 올라 있으면 주주로 추정되고, 이름만 빌려주었다는 것은 부인하는 쪽이 증명해야 한다(84다카2082).
2015다248342 전원합의체 뒤에는 명의만 빌려준 사람도 주주권을 행사하므로 이 결론은 그대로 선다. -/
def RegisterStanding (w : World) : Prop := w.entry = some .listed ∧ w.nomineeShown = some false

/-- 명의개서를 하지 않은 취득자에게 통지하지 않은 것은 소집절차의 하자가 아니다(제337조 제1항, 제353조 제1항). 명의개서청구를 부당하게
거절했다는 극히 예외적인 사정이 있으면 다르다(2015다248342 전원합의체). -/
def OmissionHarmless (w : World) : Prop := w.unnotified = some true ∧ Unregistered w ∧ RefusalExcluded w

/-- [법리] 취득의 증명 없이 한 명의개서는 적법하지 않다(회사의 형식적 심사의무, 2017다231980). 그때에는 바로 앞의 적법한 주주명부에 적힌
주주가 주주권을 행사한다(2018다261322 s30, 2024다321829 s39). 앞 명부의 기재가 적법하다는 것은 그 사람이 회사에서 인수한 사람인 때만 다룬다. -/
def HolderStands (w : World) : Prop :=
  w.transferee = some false ∧ w.priorRegistered = some true ∧ w.renamedUnproven = some true

/-- 주주권을 행사할 주주이면서 총수의 100분의 68 이상을 가진 사람에게 통지하지 않았다. "대부분의 주주"(78다1269)를 수로 정한 판례는 없다.
100분의 68은 대법원이 부존재로 본 가장 낮은 비율(92다40952)이다. 그 아래는 말하지 않는다(92다11008은 41%를 부존재가 아니라고 했다). -/
def MajorHolderOmitted (w : World) : Prop :=
  HolderStands w ∧ w.unnotified = some true ∧
  ∃ h t, w.holderShares = some h ∧ w.total = some t ∧ 0 < t ∧ 68 * t ≤ 100 * h

/-- [법리] 대부분의 주식을 가진 주주에게 통지하지 않은 채 연 총회의 결의는 "특별한 사정이 없는 한" 성립했다고 볼 수 없다(78다1269, 92다40952).
판례가 그런 사정으로 인정한 전원출석과 1인회사는 여기서 배제한다: 그 주주가 출석하지 않았고, 주식이 두 사람 이상에게 나뉘어 있다. -/
def HolderOmittedNonexistent (w : World) : Prop :=
  MajorHolderOmitted w ∧ w.holderAttended = some false ∧ w.soleShareholder = some false

/-! ### 결의를 다툴 이익 -/

/-- [법리] 부존재확인은 결의의 존재나 외관을 없앨 필요가 있을 때 구할 수 있다. 결의가 있었다고 볼 외관적 징표가 없으면 그 이익이 없다
(92다32876, 2018다261322). -/
def NoTrace (w : World) : Prop := w.suitKind = some .declare ∧ w.trace = some false

/-- [법리] 새 총회가 앞 결의를 추인하거나 같은 안건을 다시 결의했으면, 새 결의에 하자가 있다는 등의 특별한 사정이 없는 한
앞 결의를 다툴 이익이 없다(2017다260902). -/
def Reconfirmed (w : World) : Prop :=
  w.ratified = some true ∧ (w.ratifyFlawShown = some false ∨ ¬ w.ratifyDefective)

/-- 임원을 뽑거나 해임한 결의다. -/
def OfficerMatter (w : World) : Prop :=
  w.matter = some .directorElection ∨ w.matter = some .directorRemoval ∨
  w.matter = some .auditorElection ∨ w.matter = some .auditorRemoval

/-- 법원의 재판으로 해산한 회사에서는 이사가 청산인이 되지 않고 법원이 청산인을 선임한다(제542조 제1항, 제252조, 제227조 제6호).
[법리] 해산 전 임원 결의를 다투는 이익은 청산인이 될 지위에 관한 것이므로(81다358), 법원이 청산인을 선임했으면 그 이익이 없다(91다22131 s8·s9). -/
def NoOfficeLeft (w : World) : Prop :=
  w.suitKind = some .declare ∧ OfficerMatter w ∧ w.dissolvedBy = some .court ∧ w.courtLiquidator = some true

/-- 존립기간의 만료로 해산하면 이사가 청산인이 된다(제531조 제1항). [법리] 그래서 이사·주주가 청산인 선임결의까지 함께 다투면 해산 전의
임원 선임결의라는 것만으로 이익이 없다고 할 수 없다(81다358, 91다22131). -/
def LiquidatorInterest (w : World) : Prop :=
  w.suitKind = some .declare ∧ OfficerMatter w ∧ w.dissolvedBy = some .term ∧ w.liquidatorClaim = some true ∧
  ∃ l, w.claimsAs = some l ∧ (.shareholder ∈ l ∨ .director ∈ l)

/-- [법리] 다투는 결의로 이사직에서 해임된 사람은 주주인지와 관계없이 그 부존재·무효확인을 구할 수 있다
(4294민상525, 66다980, 82다카957). 후임이 새로 뽑혔는지(`NoInterest`), 법원의 재판으로
해산했는지(`NoOfficeLeft`), 뒤에 추인되었는지(`Reconfirmed`)는 보지 않으므로 이것만으로 이익이 있다고 하지 않는다(약한 목표). -/
def RemovedMaySue (w : World) : Prop := w.suitKind = some .declare ∧ w.removedByThis = some true

/-- 원고가 내세운 이익이 부존재확인의 이익이 되지 못한다.
* [법리] 주주는 회사의 재산관계에 사실상·경제상의 이해관계만 가진다(2000마7839). 자기가 주주로 있을 뿐인 회사의 재산이 느는 것은
  법률상 이익이 아니다. -/
inductive IndirectInterest : Benefit → Prop
  | wealth : IndirectInterest .wealthOfOwned

/-- 원고가 내세운 이익 `b`는 부존재확인의 이익이 되지 못한다. 내세운 이익이 그것뿐인지는 말하지 않는다(약한 목표). -/
def BenefitRejected (w : World) (b : Benefit) : Prop :=
  w.suitKind = some .declare ∧ w.benefit b = some true ∧ IndirectInterest b

/-! ### 총회의 성립과 진행 -/

/-- [법리] 소집통지한 총회가 열리지 못했거나 산회된 뒤, 새 소집절차나 연기·속행의 결의 없이 일부 주주만 따로 모여 한 것은 총회의 결의가
아니다(92다28235, 63다670). -/
def StrayMeeting (w : World) : Prop :=
  w.heldAsNoticed = some false ∧ w.reconvened = some false ∧ w.allAgreed = some false

/-- [법리] 주주가 한 사람도 출석하지 않고 주주 아닌 사람들만 모여 한 결의는 부존재한다(79다71, 87다카2316). -/
def NoHolderMeeting (w : World) : Prop := w.holdersAttended = some false

/-- 총회의 결의로 회의를 속행(연기)하면 제363조의 소집절차가 필요 없다(제372조). [법리] 같은 안건을 상당한 기간 안에 이어서 다루어야
당초의 회의와 동일성이 있다(87다카3200). 앞 회의에서 이미 의결한 안건이면 서지 않는다. -/
def Continuation (w : World) : Prop :=
  w.continued = some true ∧ w.sameAgenda = some true ∧ w.votedEarlier = some false ∧ w.gapReasonable

/-- [법리] 의장이 의안을 다 다루지 않은 채 주주들의 의사에 반해 스스로 퇴장해도 총회는 끝나지 않고, 남은 주주들이 임시의장을 뽑아 한 결의도
적법하다(83도748). 그 판결은 "법률상으로나 사실상으로 의사를 진행할 수 있는 상태"였어야 한다고 했다. 주주들이 폭력·점거 등으로 진행을 방해했다는
것이 인정되지 않아야 한다는 요건(`obstructed`)으로 옮겼다. -/
def ChairReplaced (w : World) : Prop :=
  w.chairLeft = some true ∧ w.remainingContinued = some true ∧ w.obstructed = some false

/-- [법리 class_vote_outside] 종류주주총회의 결의(제435조 제1항)는 정관변경이 효력을 내기 위한 특별요건이다. 그것이 없으면 정관변경의 효력이 아직 나지 않을 뿐이고
정관변경을 결의한 주주총회결의에는 그것으로 인한 하자가 없다(2004다44575). -/
def ClassVoteOutside (w : World) : Prop :=
  w.matter = some .charterAmend ∧ w.classVote = some false ∧ w.alleged = some .noClassVote

/-- 후임 취임 때까지 권리의무를 행사할 뿐인 퇴임이사(제386조 제1항)를 제385조 제1항으로 해임한 결의다. [법리] 해임할 '이사'에 들지 않아 효력이
없다(2020다285406). -/
def HoldoverRemoval (w : World) : Prop :=
  w.matter = some .directorRemoval ∧ w.holdover = some true ∧ w.beforeTermEnd = some false

/-! ### 의결권 -/

/-- [법리] 대리권을 증명하는 서면은 원본이어야 하고 "특별한 사정이 없는 한" 사본(94다34579), 팩스본(2003다29616)은 아니다. 회사가 위임을 이미
알고 있었다는 등의 특별한 사정(94다34579)은 `special`로 드러낸다. -/
def ProxyPaperLacking (w : World) : Prop :=
  (w.proxyPaper = some .photocopy ∨ w.proxyPaper = some .fax) ∧ ¬ w.special

/-- [법리] 특정한 총회에 한정해 개별 안건의 의견을 표시하게 하여 의결권을 위임받은 것은 주식의 취득이 아니어서, 발행주식총수의 10분의 1을 넘어도
제342조의3의 통지의무가 유추적용되지 않는다(2001다12973). -/
def ProxyNotAcquisition (w : World) : Prop := w.proxyForMeeting = some true ∧ w.proxyWithViews = some true

/-- [법리] 주주권은 양도·소각 등 법정사유로만 잃고, 특약이나 포기의 의사표시로 잃지 않으며(99다14808) 특별한 사정이 없는 한 그 행사가
제한되지도 않는다(2002다54691). -/
def RightsKept (w : World) : Prop := w.waivedByDeal = some true ∧ ¬ w.special

/-- [법리] 의결권행사금지 가처분을 어긴 의결권 행사는, 본안에서 피보전권리가 없음이 확정되면 유효하다(2009다3920). 그 표까지 넣어 센 법정·정관의
정족수를 채웠다. -/
def EnjoinedQuorum (w : World) : Prop :=
  w.mainSuitLost = some true ∧
  ∃ d m t p f, w.meetingDate = some d ∧ w.matter = some m ∧ w.total = some t ∧ w.present = some p ∧
    w.castFor = some f ∧ Meets d (level m) (base w t) p f ∧ CharterAttendMet w t p

/-! ### 소수주주의 소집청구 -/

/-- 주주명부에 적힌 주식으로 센 100분의 3(5). [법리] 담보로 양도받은 사람도 주주명부상 주주이면 주주권을 행사하고 회사는 이를 부인하지 못한다
(92다84, 2015다248342). -/
def RegisterMinority (w : World) : Prop :=
  ∃ h t, w.registeredHolding = some h ∧ w.total = some t ∧ 0 < h ∧
    (5 * t ≤ 100 * h ∨ (3 * t ≤ 100 * h ∧ ∃ d, w.claimDate = some d ∧ 19981228 ≤ d))

/-- 구 증권거래법 제191조의13 제5항의 지분·보유기간 요건(1000분의 30을 6월 전부터 계속 보유). -/
def SecuritiesRoute (w : World) : Prop := MinorityShare w ∧ w.heldSixMonths = some true

/-- [법리] 구 증권거래법 제191조의13 제5항은 제366조의 적용을 배제하지 않는다. 상장회사의 주주도 둘 가운데 하나의 요건을 갖추면 된다
(2003다41715). 2009. 2. 4.부터의 상장회사 특례(제542조의6)는 다루지 않는다. -/
def EitherRoute (w : World) : Prop := MinorityShare w ∨ SecuritiesRoute w

/-- 총회는 상법이나 정관이 정한 사항만 결의할 수 있고(제361조) 대표이사는 정관으로 총회에서 선정하기로 하지 않는 한 이사회가 선정한다
(제389조 제1항). [법리] 총회의 권한이 아닌 사항은 소집청구의 목적사항이 될 수 없다(2022마5372). 목적사항과 소집 이유가 어긋날 때 고칠
기회를 주어야 하는지(`ConveneRefused`)와 이사회가 없는 회사(제383조 제6항)는 보지 않는다. -/
def AgendaBarred (w : World) : Prop := w.agendaRep = some true ∧ w.charterGivesRep = some false

/-! ### 보수 -/

/-- [법리] 정관이 이사의 퇴직금의 하한을 구체적으로 정했으면, 총회가 지급규정을 만들지 않았거나 결의하지 않았어도 회사는 그 하한의 범위에서
지급을 거절할 수 없다(2022다223273). 하한을 넘는 부분은 말하지 않는다. -/
def PayFloor (w : World) : Prop :=
  w.office = some .director ∧ w.charterPay = some .floor

/-! ## 일반 정리 -/

theorem nonexistent_of_not_held (w : World) (h : w.held = some false) (hc : Uncured w) : Nonexistent w :=
  ⟨Or.inl h, hc⟩

/-- 전원출석도 아니고 1인회사도 아니면 하자가 치유되지 않는다. -/
theorem uncured (w : World) (h1 : w.allAgreed = some false) (h2 : w.soleShareholder = some false) :
    Uncured w := by simp [Uncured, h1, h2]

theorem not_cured_of_uncured (w : World) (h : Uncured w) : ¬ Cured w := by
  rintro ⟨h1 | ⟨⟨h1, _⟩, h2⟩, _⟩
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
