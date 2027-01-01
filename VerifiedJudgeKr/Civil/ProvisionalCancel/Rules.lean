import VerifiedJudgeKr.Basic

/-!
# 가압류·가처분의 취소와 집행기간: 민사집행법 제287조·제288조·제292조·제301조·제307조 (명제 규칙)

옛 대응 조문은 구 민사소송법(2002. 1. 26. 법률 제6626호로 바뀌기 전) 제705조·제706조·제708조·제715조·제720조다.
조문 원문은 싣지 않는다. 참조는 `docs/prov288/rules_notes.md`에 있다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것(날짜, 소의 경과, 신청인의 지위 등).
2. **평가적 원시 술어**(`World`의 `Prop` 필드): 판례 파일에서는 `Assessments`에만 쓴다.
3. **법령 규칙**(`def`): 판례 법리에서 온 것은 `[법리]`로 표시하고 출처를 `docs/prov288/rules.json`에 적는다.

값을 모르는 필드는 `none`이 아니라 `Findings`에 적지 않는다. 그러면 모든 `w`에 대해 증명해야 하므로,
판결문이 말하지 않은 사실에서 취소사유의 부정(`¬ CancelGround w`)이 나오지 않는다.

`CancelGround w`는 신청인이 든 사유 하나(`ground`)가 있다는 것만 말한다. 신청인 적격(`Standing`)과 취소를 구할
이익(`NoInterest`)은 따로 본다. 압류금지, 전부명령, 소멸시효는 다루지 않는다. 사람 검토 전이다.
-/

namespace VJK.Civil.ProvisionalCancel

/-! ## 원자 사실의 어휘 -/

/-- 보전처분의 종류. -/
inductive Measure
  /-- 가압류. -/
  | attachment
  /-- 가처분(제301조로 가압류 규정을 준용한다). -/
  | injunction
  deriving Repr, DecidableEq

/-- 보전명령을 한 재판의 형식. -/
inductive Form
  | decision
  | judgment
  deriving Repr, DecidableEq

/-- 신청인이 든 취소사유. 한 쟁점에 하나만 적는다. -/
inductive Ground
  /-- 제소명령 불이행: 제287조(구 민사소송법 제705조). -/
  | order
  /-- 집행 뒤 일정 기간 본안의 소를 제기하지 않음: 제288조 제1항 제3호(2005. 7. 28. 전 제288조 제4항, 구 민사소송법 제706조 제2항). -/
  | noSuit
  /-- 사정변경: 제288조 제1항 제1호(구 민사소송법 제706조 제1항). -/
  | changed
  /-- 특별사정: 제307조(구 민사소송법 제720조). -/
  | special
  deriving Repr, DecidableEq

/-- 신청의 종류. -/
inductive Remedy
  /-- 취소신청(제소명령 신청을 포함한다). -/
  | cancel
  /-- 이의신청(제283조). -/
  | objection
  deriving Repr, DecidableEq

/-- 판결문이 제소명령·취소에 적용한 법률의 이름(사실: 인용 표기). 신법이면 `NewOrderRegime`이 명령의 날짜와 맞는지 다시 본다. -/
inductive Act
  /-- 구 민사소송법. -/
  | procedure
  /-- 민사집행법(2002. 7. 1. 시행). -/
  | execution
  deriving Repr, DecidableEq

/-- 신청인의 지위. -/
inductive Applicant
  /-- 보전처분의 채무자. -/
  | debtor
  /-- 채무자의 일반승계인. -/
  | heir
  /-- 보전처분 집행 뒤 목적물의 소유권 등 물권을 취득한 사람. -/
  | transferee
  /-- 채무자의 채권자가 채무자의 권리를 대위하여 신청했다. -/
  | subrogee
  /-- 채무자에게 등기를 넘겼다가 말소판결을 받아 확정된 전 소유자의 채권자가, 그 전 소유자의 권리를 대위하여 신청했다.
  전 소유자는 보전처분의 채무자가 아니고 아직 말소등기를 마치지 않았다. -/
  | subrogeeOfFormerOwner
  /-- 위 양수인에 대한 채권자가 자기 이름으로 신청했다. -/
  | transfereeCreditor
  /-- 물권 없이 채권만 가진 사람 그 밖의 제3자가 자기 이름으로 신청했다. -/
  | outsider
  deriving Repr, DecidableEq

/-- 기준시(심리종결 당시)의 본안의 소의 상태. 제소명령에 응해 제기하고 증명한 그 소의 상태를 적는다
(기간이 지난 뒤 따로 낸 별소가 아니다). 다만 구법 사건에서 심리종결 전에 낸 다른 본안의 소가 있거나, 신법 사건에서
기간 안에 다시 내고 증명한 소가 있으면 그 소를 적는다. -/
inductive SuitState
  /-- 제기한 적이 없다. -/
  | absent
  /-- 제기되어 있고, 취하·취하간주·각하로 끝나지 않았다. -/
  | live
  /-- 사실심 심리종결 전에 제기되었다. 그 뒤의 경과는 판결문에 없다. -/
  | filed
  /-- 취하되었다. -/
  | withdrawn
  /-- 취하된 것으로 간주되었다. -/
  | deemedWithdrawn
  /-- 소송요건 흠결로 각하한 판결이 확정되었다. -/
  | dismissed
  /-- 본안의 소는 제기하지 않았으나 피보전채권에 관하여 집행증서 등 집행권원이 이미 있다. -/
  | titled
  deriving Repr, DecidableEq

/-- 제소명령에 응하여 소를 제기한 사람. -/
inductive Suer
  /-- 보전처분 채권자 본인. -/
  | creditor
  /-- 피보전채권을 양수한 사람(대항요건을 갖췄는지는 묻지 않고 적는다). -/
  | assignee
  /-- 그 밖의 사람. -/
  | stranger
  deriving Repr, DecidableEq

/-- 제소기간(3년·5년·10년)이 시작하는 사건. -/
inductive Start
  /-- 그날 집행했다(등기 기입 등). -/
  | executed (d : Date)
  /-- 부작위를 명하는 가처분을 그날 채무자에게 고지했다. 따로 집행한 날이 있으면 `executed`로 적는다. -/
  | inactionNotice (d : Date)
  deriving Repr, DecidableEq

/-- 집행 앞뒤로 채권자가 본안에 관하여 한 일. -/
inductive Action
  /-- 피보전권리에 관한 민사 본안의 소를 처음 제기한 날(집행 전이면 그 날짜 그대로).
  기간 안에 얻은 집행권원이 따로 있으면 `title`로 적는다. -/
  | suit (d : Date)
  /-- 본안 판결이 아니라 집행증서·조정·화해 등으로 집행권원을 얻은 날. -/
  | title (d : Date)
  /-- 법원이 "그날까지 본안의 소를 제기하지 않았다"고 인정한 심리종결일. -/
  | noneThrough (d : Date)
  /-- 법원이 "집행 뒤 적어도 n년 동안 본안의 소를 제기하지 않았다"고 인정한 햇수. -/
  | noneFor (n : Nat)
  /-- 전 채권자가 피보전채권에 관하여 받은 판결이 `judged`에 확정됐고, 보전처분 채권자는 그 변론종결 뒤에 채권을 승계했다. -/
  | predecessorFinal (judged : Date)
  deriving Repr, DecidableEq

/-- 신청인이 사정변경으로 내세운 사정. 한 쟁점에 하나만 적는다. -/
inductive Circumstance
  /-- 본안에서 채권자의 청구를 실체법상 이유로 기각한 판결이 확정되었다. -/
  | lostFinal
  /-- 본안에서 채권자가 실체법상 이유로 패소했으나 아직 확정되지 않았다. -/
  | lostPending
  /-- 본안의 소가 소송법상 이유로 각하되었다. -/
  | suitDismissed
  /-- 본안의 소가 본안에 관한 종국판결 전에 취하되었거나 취하간주되었다. -/
  | suitWithdrawn
  /-- 본안에서 채권자가 패소한 종국판결(본안에 관한 것)이 선고된 뒤 상급심에서 그 소를 취하했다. 그 때문에 같은 소를 다시 낼 수 없는지는
  적지 않는다(`Changed`가 본다). -/
  | withdrawnAfterLoss
  /-- 채권자가 확정판결 등 집행권원을 얻어 본집행을 할 수 있는데 하지 않고 있다. -/
  | titleUnused
  /-- 가압류할 채권(채무자의 제3채무자에 대한 채권)이 존재하지 않는다. -/
  | targetAbsent
  /-- 보전처분 전에 제3자들 사이나 제3자와 채무자 사이에서 목적물에 관한 확정판결이 있었다. -/
  | earlierJudgment
  /-- 그 밖의 경위로 피보전권리가 소멸했거나 처음부터 없었다. -/
  | claimGone
  /-- 채무자가 채권자의 어떤 채권을 모두 변제했다. 보전처분의 피보전권리가 그 채권뿐인지는 `onlyPaidSecured`로 따로 받는다.
  원금이나 그 지연손해금이 남았으면 여기에 적지 않는다(`EffectRemains`가 본다). -/
  | securedPaid
  /-- 피보전채권 가운데 본안의 확정판결이 지급을 명한 부분에 관하여, 채무자가 채권자의 수령거절을 이유로 그 원금과 그때까지의 지연손해금
  전액을 변제공탁했다. -/
  | securedDeposited
  /-- 본안에서 채권자의 청구를 실체법상 이유로 기각한 판결이 확정되었고, 판결 이유가 이렇다.
  `base`: 피보전권리가 생길 기초인 계약 등의 법률관계는 인정했다.
  `pending`: 청구권을 생기게 할 일(이행불능 등)이 아직 일어나지 않았다는 것이 기각 이유다. -/
  | lostFinalFor (base pending : Bool)
  /-- 채무자에게 목적물을 팔아 등기를 넘긴 사람이 `rescinded`에 계약을 해제하고 말소판결을 받아 소유권을 회복했다.
  보전처분은 채무자의 소유로 있던 때인 `attached`에 집행했다. -/
  | saleRescinded (attached rescinded : Date)
  /-- 토지거래허가구역 안의 토지 매수인이 허가를 받기 전에 처분금지가처분을 집행했다. 그 뒤 허가를 받았는지는 `granted`. -/
  | unpermittedLand (granted : Bool)
  deriving Repr, DecidableEq

/-- 가처분 신청서에 특정된 피보전권리. -/
inductive SecuredRight
  /-- 매매에 기한 소유권이전등기청구권(허가를 조건으로 한 것을 포함한다). -/
  | transferRegistration
  /-- 토지거래허가신청절차의 협력을 구할 권리. -/
  | permitCooperation
  deriving Repr, DecidableEq

/-- 제소명령을 송달받은 사람. -/
inductive OrderRecipient
  /-- 채권자 본인. -/
  | creditor
  /-- 보전처분 신청사건에서 채권자의 소송위임을 받은 대리인. -/
  | applicationCounsel
  /-- 그 밖의 사람. -/
  | other
  deriving Repr, DecidableEq

/-- 본압류로 이행된 뒤 그 경매개시결정을 취소한 결정이 어떻게 되었는지. -/
inductive Revocation
  /-- 불복 중이라 아직 확정되지 않았다. -/
  | pending
  /-- 즉시항고 등으로 취소되어 개시결정이 되살아났다. -/
  | overturned
  /-- 확정되었다. -/
  | final
  deriving Repr, DecidableEq

/-- 본안판결 등으로 존재가 인정되고 소멸하지 않은 채권의 부분. -/
inductive ClaimPart
  /-- 보전처분의 피보전채권으로 적힌 원금. -/
  | namedPrincipal
  /-- 그 원금의 지연손해금. -/
  | delayInterest
  /-- 그 밖의 채권. -/
  | other
  deriving Repr, DecidableEq

/-- 취소신청 당시(심리종결 당시) 보전처분의 단계. -/
inductive Stage
  /-- 가압류·가처분으로 남아 있다. -/
  | standing
  /-- 본압류로 이행되어 본집행이 유효하게 진행되고 있다. -/
  | merged
  /-- 본압류로 이행됐으나 이미 개시된 다른 경매절차에서 배당요구 종기 뒤에 한 이중경매신청에 따른 것이다. -/
  | mergedTooLate
  /-- 본집행이 끝났다. -/
  | finished
  /-- 채권의 본압류·추심명령을 받은 채권자가 채권을 추심해 추심신고를 했고, 집행법원이 충당관계를 조사해 집행력 있는 정본에 변제의
  취지를 적어 돌려주는 조치까지 마쳤다. -/
  | collected
  /-- 가처분의 집행 뒤 가처분권자가 그 가처분에 터잡아 피보전권리인 이전등기청구권에 기한 소유권이전등기를 마쳤다.
  `whole`: 가처분 목적물 전부에 마쳤다. `excess`: 그 등기 가운데 피보전권리를 넘거나 피보전권리가 소멸한 뒤에 마쳐 부적법한 부분이 있다. -/
  | registered (whole excess : Bool)
  /-- 다른 채권자의 경매절차에서 매각되어 가압류등기가 말소됐다. -/
  | erasedBySale
  /-- 경매가 아닌 사유(가등기에 기한 본등기 등)로 가압류등기가 직권말소됐다. -/
  | erasedByRegistrar
  /-- 본압류로 이행되었고, 그 뒤 경매개시결정을 취소하는 결정이 있었다. 그 결정의 결과는 `revocation`에 적는다. -/
  | mergedRevoked
  deriving Repr, DecidableEq

/-- 집행할 재판·조서의 종류. -/
inductive Basis
  /-- 가압류·가처분을 명한 결정이나 판결. -/
  | order
  /-- 보전처분 절차에서 확정된 화해권고결정. -/
  | settlement
  /-- 가처분결정과 동시에 한 간접강제결정(배상금을 집행한다). -/
  | jointCompulsion
  deriving Repr, DecidableEq

/-- 보전처분이 명한 것과 집행 필요가 생긴 모습. -/
inductive Duty
  /-- 고지되면 바로 집행할 수 있다(가압류, 한 번에 이행하는 작위 등). -/
  | immediate
  /-- 부작위를 명했고, 채무자가 고지 전부터 위반행위를 계속하고 있다. -/
  | inactionOngoing
  /-- 부작위를 명했고, 채무자가 고지 뒤에 비로소 위반했다. -/
  | inactionLater
  /-- 일정 기간 계속되는 작위를 명했고, 채무자의 불이행으로 집행이 필요하게 되었다. -/
  | continuing
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  measure : Option Measure
  form : Option Form
  ground : Option Ground
  remedy : Option Remedy
  applicant : Option Applicant
  citedAct : Option Act
  -- 제소명령
  /-- 제소명령이 채권자에게 송달된 날. -/
  orderServed : Option Date
  /-- 법원이 제소명령을 한 날. -/
  orderMade : Option Date
  /-- 제소명령이 정한 기간(송달된 날부터 며칠). -/
  orderDays : Option Nat
  suitState : Option SuitState
  suer : Option Suer
  /-- 이 쟁점의 피보전채권(부분)에 관하여 본안의 소를 제기한 날. 청구취지 확장으로 더한 부분은 확장한 날이다. -/
  suitOn : Option Date
  /-- 소제기·소송계속을 증명하는 서류를 법원에 낸 날. -/
  proofOn : Option Date
  /-- 법원이 날짜 계산 없이 "그 서류를 기간 안에 냈다/내지 않았다"고 직접 인정했는지. -/
  proofInTime : Option Bool
  /-- 기준시가 그날보다 앞설 수 없는 날(취소신청 사건의 심리종결일, 본안의 소가 끝난 날 등). -/
  asOf : Option Date
  /-- 법원이 날짜 계산 없이 "제소명령의 기간이 지났다"고 인정했는지. -/
  periodOver : Option Bool
  -- 본안 미제소
  start : Option Start
  action : Option Action
  -- 사정변경
  circumstance : Option Circumstance
  -- 신청의 이익
  stage : Option Stage
  -- 집행기간
  basis : Option Basis
  duty : Option Duty
  /-- 보전처분 재판이 채권자에게 고지된 날(판결이면 선고된 날). -/
  notified : Option Date
  /-- 위반이나 불이행으로 집행이 필요하게 된 날. 채무자의 태도를 평가해 정한 날이면 `Assessments`에 적는다. -/
  needFrom : Option Date
  /-- 집행에 착수한 날(간접강제는 신청한 날). -/
  execOn : Option Date
  -- 평가적 원시 술어
  /-- [평가][법리] 부작위 가처분이 고지로 집행된 것과 같은 상태가 되었다(당시 위반행위가 계속되던 사정이 없다. 2010마1987). -/
  execAtNotice : Prop
  /-- [평가][법리] 집행권원에 표시된 권리와 피보전권리의 청구기초가 같다(2013마1412). -/
  sameBasis : Prop
  /-- [평가][법리] 본안 패소가 장래 청구권의 기초관계는 인정하면서 아직 발생이 확정되지 않았다는 이유뿐이다(2003다18005). -/
  notYetAccrued : Prop
  /-- [평가][법리] 본안 패소 판결이 상급심에서 취소될 염려가 없다(4294민상648, 62다575). -/
  reversalUnlikely : Prop
  /-- [평가][법리] 채권자가 보전의 의사를 포기했거나 잃었다(97다47637). -/
  abandoned : Prop
  /-- [평가][법리] 본집행을 하지 못할 장애 등 다른 사정이 있다(2006다24568, 2007마340). -/
  obstacle : Prop
  /-- [평가] 피보전권리가 소멸했거나 존재하지 않음이 분명하다(2014마1379). -/
  claimExtinguished : Prop
  /-- [평가][법리] 피보전권리가 금전적 보상으로 종국의 목적을 달할 수 있다(66다2127, 2010마459). -/
  moneySuffices : Prop
  /-- [평가][법리] 가처분 채무자가 가처분으로 특히 현저한 손해를 받고 있다(66다2127, 2010마459). -/
  grossHarm : Prop
  /-- [평가] 제288조 제1항 후문의 이해관계인에 해당한다. -/
  interested : Prop
  /-- [평가] 규칙이 정하지 않은 경우에 신청할 자격이 있다(`Standing`에 적은 경우). -/
  standingOpen : Prop
  /-- [평가] 취소를 구할 이익이 없다고 볼 다른 특별한 사정이 있다. -/
  otherMoot : Prop
  /-- [평가] 제소기간 전체에 걸쳐 본안의 소 등을 제기하지 않았다(햇수나 날짜의 인정만으로 정해지지 않을 때). -/
  noSuitThroughout : Prop
  /-- [평가][법리] 각하된 본안의 소를 흠을 보정해 다시 제기할 수 없다(2017라10116). -/
  cannotRefile : Prop
  /-- [평가] 1990. 9. 1. 전에 집행한 보전처분에도 그날 생긴 본안 미제소 취소사유가 적용된다(규칙이 정하지 않은 점). -/
  coversBefore1990 : Prop
  -- 2027-01에 더한 필드
  /-- 제소명령을 송달받은 사람. -/
  orderServedTo : Option OrderRecipient := none
  /-- 피보전권리는 어떤 일(이행불능 등)이 생기면 발생할 장래의 청구권이다. -/
  securedOnEvent : Bool := false
  /-- 가처분 신청서와 결정에 특정된 피보전권리. -/
  securedRight : Option SecuredRight := none
  /-- 전 소유자가 보전처분의 집행에 앞서 말소청구권을 보전하는 처분금지가처분등기를 해 두었다. -/
  injunctionFirst : Bool := false
  /-- [평가] 보전처분 채권자가 민법 제548조 제1항 단서의 제3자로 보호되지 않아 계약 해제로 보전처분을 유지할 수 없다. -/
  rescissionBinds : Prop := False
  /-- 경매개시결정을 취소한 결정의 결과. -/
  revocation : Option Revocation := none
  /-- 본안판결 등으로 존재가 인정되고 소멸하지 않은 채권의 부분들. -/
  leftParts : List ClaimPart := []
  /-- [평가] 그 쟁점이 기댄 법리가 "특별한 사정이 없는 한"이라고 남겨 둔 특별한 사정이 있다. 쓰는 규칙: `ValidOrder`(2주보다 짧은 제소기간을
  정할 사정), `NoSuit`의 전 채권자 확정판결, `EffectRemains`. -/
  exceptional : Prop := False
  /-- [평가] 채권자가 집행권원을 얻었어도 채권의 실현·회수의사가 있었음이 명백하지 않다(2013마1412). -/
  willUnclear : Prop := False
  /-- [평가] 보전처분의 피보전권리는 채무자가 변제한 그 채권뿐이고, 채권자의 다른 권리는 피보전권리에 들지 않는다. -/
  onlyPaidSecured : Prop := False

/-! ## 기간 계산

초일은 넣지 않고(민법 제157조) 말일이 끝나야 만료한다(제159조·제160조). 말일이 일요일이면 다음 날,
2008. 3. 22.(법률 제8720호 부칙 제1조, 민법 제161조)부터는 토요일이어도 다음 월요일에 만료한다.
일요일이 아닌 공휴일은 계산하지 않는다(`docs/prov288/rules_notes.md`의 한계). -/

/-- `YYYYMMDD` 날짜의 일련번호(그레고리력). -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

/-- 요일: 0이 월요일, 5가 토요일, 6이 일요일. -/
def weekday (n : Nat) : Nat := (n + 1) % 7

/-- 말일이 일요일이나 (2008. 3. 22.부터) 토요일이면 다음 월요일로 미룬다. -/
def rollOver (n : Nat) : Nat :=
  if weekday n = 6 then n + 1
  else if weekday n = 5 ∧ dayNum 20080322 ≤ n then n + 2
  else n

/-- 윤년이다. -/
def Leap (y : Nat) : Prop := y % 4 = 0 ∧ (y % 100 ≠ 0 ∨ y % 400 = 0)

instance (y) : Decidable (Leap y) := inferInstanceAs (Decidable (_ ∧ _))

/-- `d`의 다음 날부터 세는 `n`년 기간의 말일(기산일에 해당한 날의 전일, 민법 제160조 제2항).
2월 말일에 시작하면 기산일이 3월 1일이라 말일은 도착한 해의 2월 말일이다. -/
def addYears (d : Date) (n : Nat) : Date :=
  let r := d + n * 10000
  if r % 10000 = 229 ∧ ¬ Leap (r / 10000) then r - 1
  else if r % 10000 = 228 ∧ ¬ Leap (d / 10000) ∧ Leap (r / 10000) then r + 1
  else r

/-- 날짜 `d`부터 `n`일 기간의 말일보다 `x`가 뒤다. -/
def AfterDays (d : Date) (n : Nat) (x : Date) : Prop := rollOver (dayNum d + n) < dayNum x

/-- 날짜 `d`부터 `n`년 기간의 말일보다 `x`가 뒤다. -/
def AfterYears (d : Date) (n : Nat) (x : Date) : Prop := rollOver (dayNum (addYears d n)) < dayNum x

instance (d n x) : Decidable (AfterDays d n x) := inferInstanceAs (Decidable (_ < _))
instance (d n x) : Decidable (AfterYears d n x) := inferInstanceAs (Decidable (_ < _))

/-! ## 제소명령 불이행: 민사집행법 제287조, 구 민사소송법 제705조

2002. 7. 1. 시행 민사집행법은 기간 안에 소제기 증명서류를 내지 않으면 취소하도록 바꿨다(제287조 제1항·제3항).
부칙(법률 제6627호) 제2조 제1항은 시행 전에 신청된 집행사건에 종전 규정을 적용한다. 여기서는 판결문이 적용한 법률의
인용으로 가르고, 신법은 제소명령을 한 날이나 송달된 날이 시행 뒤일 것을 함께 요구한다. 시행 전에 한 명령을 시행 뒤에
신법으로 다룰 수 있는지는 정하지 않는다. 송달일만 아는 사건에서는 명령이 시행 전이었을 수 있다는 한계가 있다. -/

/-- 민사집행법 제287조가 적용된다. -/
def NewOrderRegime (w : World) : Prop :=
  w.citedAct = some .execution ∧ ∃ s, (w.orderServed = some s ∨ w.orderMade = some s) ∧ 20020701 ≤ s

/-- 구 민사소송법 제705조가 적용된다. -/
def OldOrderRegime (w : World) : Prop :=
  w.citedAct = some .procedure

/-- 기준시에 살아 있는 본안의 소가 없다. 취하·각하는 서류를 내지 않은 것으로 본다(제287조 제4항).
[법리 deemed_no_suit] 취하간주와 소각하 확정은 구법에서도 소를 제기하지 않은 것과 같다(99다50064).
[법리 withdrawal_refile] 청구기초가 같은 별소를 그 전에 냈더라도 마찬가지다(2008마332). 그래서 그런 별소가 있는지는 묻지 않는다.
[법리] 이미 강제집행의 기초가 되는 집행권원이 있으면 다시 본안의 소를 제기할 필요가 없다(95카단8516, 구법의 하급심).
신법은 서류를 내지 않은 것 자체를 불이행으로 하므로(`ProofMissed`) 신법에서 어떤지는 정하지 않는다. -/
def NoLiveSuit (w : World) : Prop :=
  match w.suitState with
  | some .live => False
  | some .filed => False
  | some .titled => False
  | some _ => True
  | none => False

/-- 날짜 `x`가 제소명령이 정한 기간의 말일보다 뒤다. -/
def PastOrder (w : World) (x : Date) : Prop :=
  match w.orderServed, w.orderDays with
  | some s, some n => AfterDays s n x
  | _, _ => False

/-- 제소명령의 기간이 지났다. 심리종결일, 소제기일, 서류 제출일 가운데 하나가 말일보다 뒤이거나, 법원이 그렇게 인정했다. -/
def PeriodOver (w : World) : Prop :=
  w.periodOver = some true ∨ (∃ d, w.asOf = some d ∧ PastOrder w d) ∨
  (∃ d, w.suitOn = some d ∧ PastOrder w d) ∨ (∃ d, w.proofOn = some d ∧ PastOrder w d)

/-- 기간 안에 증명서류를 내지 않았다(제287조 제3항).
[법리 proof_in_period] 기간 안에 소를 제기했어도 서류를 기간 뒤에 냈으면 불이행이다(2003마793, 2008마332).
소를 기간 뒤에 제기했으면 서류도 기간 안에 낼 수 없다.
[법리 partial_claim] 기간이 지난 뒤 청구취지의 확장·변경으로 추가한 부분도 같다(2008마260, 2023마7931). -/
def ProofMissed (w : World) : Prop :=
  w.proofInTime = some false ∨ (∃ d, w.suitOn = some d ∧ PastOrder w d) ∨ (∃ d, w.proofOn = some d ∧ PastOrder w d)

/-- 제소명령이 유효하다: 그 기간이 2주 이상이다(제287조 제2항). [법리 short_order_void] 2주보다 짧으면 특별한 사정이 없는 한 그 명령은
무효다(부산고법 2007라298). 특별한 사정은 `exceptional`로 받는다. -/
def ValidOrder (w : World) : Prop :=
  match w.orderDays with
  | some n => 14 ≤ n ∨ w.exceptional
  | none => False

/-- 소를 낸 사람이 채권자도 그 승계인도 아니다.
[법리 assignee_suit] 피보전채권 양수인은 대항요건을 갖추지 못했어도 제소명령을 받은 지위를 승계한다(2014마1284). -/
def WrongSuer (w : World) : Prop := w.suer = some .stranger

/-- 제소명령 불이행으로 취소할 사유가 있다.
구법에서는 기간이 지났어도 사실심 변론종결 때까지 본안의 소를 제기하면 취소를 면한다([법리 late_suit_old_law] 85다카1668, 90다8541).
소를 제기하지 않고 집행권원이 있는 경우에는 소를 낸 사람을 따지지 않는다. -/
def OrderDefault (w : World) : Prop :=
  (NewOrderRegime w ∧ ValidOrder w ∧ PeriodOver w ∧ (NoLiveSuit w ∨ ProofMissed w ∨ WrongSuer w)) ∨
  (OldOrderRegime w ∧ PeriodOver w ∧ (NoLiveSuit w ∨ (WrongSuer w ∧ w.suitState ≠ some .titled)))

/-- 제소명령이 채권자에게 적법하게 송달되었다(송달받은 사람만 본다).
[법리 order_counsel_service] 보전처분 신청절차에서 이루어진 소송위임의 효력은 제소명령 신청사건에도 미치므로, 그 대리인에게 한 송달은
적법하다(2003마1209). 보전처분취소 사건에는 미치지 않는다(2026마6782)는 것은 이 규칙이 다루지 않는다. -/
def ServiceValid (w : World) : Prop :=
  w.orderServedTo = some .creditor ∨ w.orderServedTo = some .applicationCounsel

/-! ## 본안 미제소: 제288조 제1항 제3호

| 기간이 시작한 날 | 기간 | 근거 |
|---|---|---|
| 1990. 9. 1. ~ 2002. 6. 30. | 10년 | 구 민사소송법 제706조 제2항(법률 제4201호로 신설), 민사집행법 부칙(제6627호) 제4조 |
| 2002. 7. 1. ~ 2005. 7. 27. | 5년 | 법률 제6627호 제288조 제4항, 민사집행규칙 부칙(2005. 7. 28.) 제3조 |
| 2005. 7. 28. 이후 | 3년 | 제288조 제1항 제3호 |

[법리] 어느 기간인지는 보전처분 신청일이나 취소신청일이 아니라 기간이 진행되기 시작한 때로 정한다(2010마1987, 2006카합44).
보전명령이 종국판결로 선고됐으면 시행 뒤의 취소신청에도 종전 규정을 적용한다(부칙 제7358호 제2조 단서).
1990. 9. 1. 전에는 이 취소사유가 없었다. 그 전에 집행한 보전처분에 미치는지는 법률 제4201호 부칙 제4조·제6조로 갈릴 수
있어 `coversBefore1990`으로 받는다. -/

/-- 날짜 `e`에 시작한 제소기간의 햇수. 2002. 7. 1. 전에 시작한 기간은 종전 규정에 따르고(민사집행법 부칙 제6627호 제4조), 그 규정은
10년이다(구 민사소송법 제706조 제2항. 이 기간의 계산에 부칙 제4조를 쓴다는 것은 민사집행규칙 부칙(2002. 6. 28.) 제9조 제3항, 2005년 개정 뒤에도
그대로라는 것은 민사집행규칙 부칙(2005. 7. 28.) 제3조). 그 뒤는 5년(민사집행법 제288조 제4항), 2005. 7. 28.부터는 3년(제288조 제1항 제3호)이다.
[법리 period_by_start] 2005. 7. 28. 앞뒤도 기간이 진행되기 시작한 때로 가른다(2010마1987). -/
def suitYears (w : World) (e : Date) : Nat :=
  if e < 20020701 then 10
  else if e < 20050728 then 5
  else if w.form = some .judgment then 5
  else 3

theorem suitYears_ten (w : World) {e : Date} (h : e < 20020701) : suitYears w e = 10 := by
  simp [suitYears, h]

theorem suitYears_five (w : World) {e : Date} (h1 : 20020701 ≤ e) (h2 : e < 20050728) : suitYears w e = 5 := by
  simp [suitYears, Nat.not_lt.mpr h1, h2]

theorem suitYears_three (w : World) {e : Date} (h : 20050728 ≤ e) (hf : w.form = some .decision) :
    suitYears w e = 3 := by
  have h1 : ¬ e < 20020701 := Nat.not_lt.mpr (Nat.le_trans (by decide) h)
  simp [suitYears, h1, Nat.not_lt.mpr h, hf]

/-- 제소기간이 `e`에 시작했다. [법리 inaction_notice] 부작위를 명하는 가처분은 고지로 집행된 것과 같은 상태에 이르러 그때부터 기간이
진행된다(2010마1987). 고지 때 위반행위가 계속되고 있었으면 다르므로 그 상태(`execAtNotice`)는 판단으로 받는다. -/
def StartsOn (w : World) (e : Date) : Prop :=
  match w.start with
  | some (.executed d) => e = d
  | some (.inactionNotice d) => e = d ∧ w.execAtNotice
  | none => False

/-- 집행 뒤 정해진 기간 동안 본안의 소를 제기하지 않았다.
* [법리 no_cure] 기간이 지난 뒤에 소를 제기해도 취소를 막지 못한다(99다37887).
* [법리 earlier_suit] 집행 전에 이미 본안의 소를 제기했으면 해당하지 않는다(2020마7039).
* [법리 other_title] 채권자가 채권의 실현·회수의사를 분명히 갖고 기간 안에 청구기초가 같은 집행권원을 얻었으면 해당하지 않는다
  (2013마1412). 회수의사가 명백하지 않은 때는 `willUnclear`로 남긴다.
* [법리 predecessor_judgment] 채권자가 집행 전에 확정된 전 채권자의 판결을 승계했으면 특별한 사정(`exceptional`)이 없는 한 해당하지
  않는다(2020마7039).
* [법리 admin_suit_not_main] 행정소송은 본안의 소가 아니므로 `suit`로 적지 않는다(2010마1987).
* `suit d`는 그 소가 나중에 취하·각하됐는지 묻지 않는다. 그렇게 끝난 소면 `suit`로 적지 않는다. -/
def NoSuit (w : World) : Prop :=
  ∃ e, StartsOn w e ∧ (19900901 ≤ e ∨ w.coversBefore1990) ∧
    match w.action with
    | some (.suit d) => AfterYears e (suitYears w e) d
    | some (.title d) => (AfterYears e (suitYears w e) d ∨ ¬ w.sameBasis ∨ w.willUnclear) ∧ w.noSuitThroughout
    | some (.noneThrough d) => AfterYears e (suitYears w e) d
    | some (.noneFor n) => suitYears w e ≤ n ∨ w.noSuitThroughout
    | some (.predecessorFinal j) => (¬ (j < e) ∨ w.exceptional) ∧ w.noSuitThroughout
    | none => False

/-! ## 사정변경: 제288조 제1항 제1호, 구 민사소송법 제706조 제1항 -/

/-- 내세운 사정이 사정변경에 해당한다.
* [법리 lost_final] 본안 패소 확정은 해당한다(63다354, 94다42211). 장래 청구권이 아직 발생하지 않았다는 이유뿐이면 아니다(2003다18005).
* [법리 no_diversion] 그 보전처분을 피보전권리와 다른 권리(다른 사람의 권리를 대위해 주장하는 것을 포함한다)의 보전에 유용할 수 없으므로
  (74다2151, 2004다53715), 채권자가 나중에 그런 권리로 다시 소를 낼 수 있는지는 묻지 않는다.
* 확정 전 패소는 상급심에서 취소될 염려가 없어야 한다(4294민상648, 62다575).
* 종국판결 전의 취하·취하간주만으로는 안 되고 보전의사를 포기했다고 볼 사정이 있어야 한다(97다47637).
* 소각하만으로는 안 된다(2004다53715, 94다42211). 흠을 보정해 다시 제기할 수 없거나 보전의사를 포기했으면 해당한다.
* [법리 withdrawn_after_loss] 본안에 관한 종국판결 뒤 소를 취하하면 같은 소를 제기하지 못하고(민사소송법 제267조 제2항, 옛 제240조 제2항),
  그래서 본안에서 패소한 채권자가 소를 취하하면 해당한다(98다12287).
* 집행권원을 얻고도 본집행을 하지 않으면 다른 사정이 없는 한 보전의 필요성이 없어진다(90다카25246, 2007마340, 2006다24568).
* 가압류할 채권이 없다는 것은 취소사유가 아니다(98다63100).
* [법리 earlier_judgment] 보전처분 전에 있던 제3자들의 확정판결만으로는 사정변경이 아니다(2011마1258).
* [법리 paid_no_diversion] 피보전권리가 변제로 소멸하면 해당하고, 보전처분을 다른 권리의 보전에 유용할 수 없다(93므1259, 2004다53715).
  피보전권리가 변제된 그 채권뿐인지는 `onlyPaidSecured`로 받는다. 채권자가 변제를 받지 않아 채무 전액을 변제공탁하면 채무를 면하므로
  (민법 제487조) 변제한 것과 같다.
* [법리 future_claim_reason] 장래 발생할 권리를 피보전권리로 한 때, 본안판결이 기초 법률관계는 인정하면서 청구권이 아직 발생하지 않았다는 이유로 기각한
  것이면 해당하지 않는다(2003다18005). 기각 이유가 다르면 본안 패소 확정과 같다.
* [법리 rescission_third_party] 해제는 제3자의 권리를 해하지 못한다(민법 제548조 제1항 단서). 해제 전에 채무자의 책임재산이 된 목적물을 가압류한 채권자도
  제3자다(99다40937). 말소청구권을 보전하는 가처분이 앞서 있으면 다르고(2003다33004), 해제 뒤에 집행했으면 제3자인지를 따로 본다.
* [법리 land_permit_claim] 토지거래허가 전의 매매에 기한 소유권이전등기청구권은 가처분의 피보전권리가 될 수 없고(96다54164), 나중에 허가를 받아도 그 가처분이
  온전해지지 않아 피보전권리 없음이 분명한 경우다(2010마818). [법리 claim_gone] 피보전권리 없음이 분명하게 된 것도 사정변경이다
  (67다1057, 2014마1379). -/
def Changed (w : World) : Prop :=
  match w.circumstance with
  | some .lostFinal => ¬ w.notYetAccrued
  | some .lostPending => w.reversalUnlikely
  | some .suitDismissed => w.cannotRefile ∨ w.abandoned
  | some .suitWithdrawn => w.abandoned
  | some .withdrawnAfterLoss => True
  | some .titleUnused => ¬ w.obstacle
  | some .targetAbsent => False
  | some .earlierJudgment => False
  | some .claimGone => w.claimExtinguished
  | some .securedPaid => w.onlyPaidSecured
  | some .securedDeposited => True
  | some (.lostFinalFor base pending) => ¬ (w.securedOnEvent = true ∧ base = true ∧ pending = true)
  | some (.saleRescinded attached rescinded) =>
    (w.injunctionFirst = true ∨ rescinded ≤ attached) ∧ w.rescissionBinds
  | some (.unpermittedLand _) => w.securedRight = some .transferRegistration
  | none => False

/-- 보전처분의 효력이 남은 채권에 미친다. 보전처분에 피보전채권액으로 적힌 액의 범위 안에서다.
[법리 same_basis_effect] 피보전권리와 청구기초가 같은 권리에는 보전의 효력이 미친다(81다1223, 92다24325). 본안에서 피보전채권의 일부만
인정돼도 특별한 사정(`exceptional`)이 없는 한 인정되는 나머지와 청구기초가 같은 채권에 미친다(2006다24568).
[법리 principal_interest] 원금채권과 그 지연손해금채권은 청구기초가 같다(95다22788). 피보전채권으로 적힌 원금이 일부라도 남은 때로
한정한다(모두 변제됐으면 유용할 수 없다, 93므1259). 신청인이 든 다른 사정까지 없다는 말은 아니다. -/
def EffectRemains (w : World) : Prop :=
  ¬ w.exceptional ∧ .namedPrincipal ∈ w.leftParts ∧ ∀ p ∈ w.leftParts, p = .namedPrincipal ∨ p = .delayInterest ∨ w.sameBasis

/-! ## 특별사정: 제307조, 구 민사소송법 제720조 -/

/-- 특별사정이 있다. 가처분에만 있는 취소사유다. [법리] 두 사정 가운데 하나면 된다(66다2127, 2010마459).
담보 제공은 취소하면서 붙이는 조건이라 여기에 넣지 않았다. -/
def SpecialReason (w : World) : Prop :=
  w.measure = some .injunction ∧ (w.moneySuffices ∨ w.grossHarm)

/-- 신청인이 든 취소사유가 있다. -/
def CancelGround (w : World) : Prop :=
  match w.ground with
  | some .order => OrderDefault w
  | some .noSuit => NoSuit w
  | some .changed => Changed w
  | some .special => SpecialReason w
  | none => False

/-! ## 신청인 적격 -/

/-- 신청할 자격이 있다.
* 채무자와 일반승계인은 할 수 있다.
* [법리 transferee] 목적물의 물권을 취득한 양수인은 제288조의 취소를 신청할 수 있다(2014마1413, 2010마818). 가압류등기가 직권말소된 뒤에
  취득한 양수인도 같다([법리 erased_not_moot], 2020카단50162 s26, 하급심). 특별사정에 의한 취소는
  채무자와 일반승계인만 신청할 수 있다(4294민상1430).
* [법리 transferee_creditor] 양수인에 대한 채권자는 제288조 제1항 후문의 이해관계인이다(2014마1413).
* [법리 subrogation] 채무자의 제소명령 신청권과 취소신청권은 대위하여 행사할 수 있다(93마1655, 2011마1258).
* [법리 subrogation_objection] 이의신청은 대위할 수 없다(67다267, 93마1655).
* [법리 subrogation_former_owner] 채무자를 상대로 말소판결을 받은 전 소유자를 대위하여 사정변경에 따른 취소를 신청할 수 있다(2011마1258).
* [법리 outsider_changed] 그 밖의 제3자는 제288조 제1항이 이해관계인에게 연 본안 미제소를 이유로 할 때만 신청할 수 있고, 사정변경을
  직접 주장할 수 없다(2011마1258).
* 말한 판결을 찾지 못한 경우는 `standingOpen`으로 받는다: 양수인의 제소명령 취소신청과 이의신청(소송참가),
  특별사정 취소의 대위, 양수인의 채권자가 다른 사유를 드는 경우. -/
def Standing (w : World) : Prop :=
  match w.applicant with
  | some .debtor => True
  | some .heir => True
  | some .transferee =>
    (w.remedy = some .cancel ∧ (w.ground = some .noSuit ∨ w.ground = some .changed)) ∨
    ((w.remedy = some .objection ∨ w.ground = some .order) ∧ w.standingOpen)
  | some .transfereeCreditor =>
    w.remedy = some .cancel ∧ (w.ground = some .noSuit ∨ w.standingOpen)
  | some .subrogee =>
    w.remedy = some .cancel ∧ (w.ground = some .order ∨ w.ground = some .noSuit ∨ w.ground = some .changed ∨
      w.standingOpen)
  | some .subrogeeOfFormerOwner => w.remedy = some .cancel ∧ (w.ground = some .changed ∨ w.standingOpen)
  | some .outsider => w.remedy = some .cancel ∧ w.ground = some .noSuit ∧ w.interested
  | none => False

/-! ## 취소를 구할 이익 -/

/-- 취소를 구할 이익이 없다.
* [법리 merged] 본압류로 이행되어 본집행이 유효하게 진행 중이다(2004다54725, 2008마950).
  [법리 merged_finished] 그 강제집행이 끝난 때에는 더욱 그렇다(2004다54725).
  [법리 collection_ends] 추심·추심신고에 이어 집행법원이 정본에 변제의 취지를 적어 돌려주는 등의 조치를 하면 채권집행은 끝난다
  (2004다54725, 민사집행법 제236조 제1항).
  배당요구 종기 뒤의 이중경매신청으로 이행된 때는 선행 경매가 취하·취소되는 등 특별한 사정이 없으면 이익이 있다(2013마1412).
* [법리 achieved] 가처분에 터잡아 피보전권리에 기한 이전등기를 목적물 전부에 마치면 가처분은 목적을 달성했고, 그 가운데 부적법한 부분이
  있어도 같다(2005다14779). 일부에만 마친 때는 정하지 않는다(`otherMoot`).
* [법리] 다른 경매절차의 매각으로 등기가 말소돼도 가압류결정의 효력은 남아 특별한 사정이 없으면 이익이 있다(2018마1006).
* [법리 merged_revocation] 경매개시결정을 취소하는 결정은 확정되어야 효력이 있고(민사집행법 제17조 제2항) 즉시항고할 수 있다(제86조 제3항). 그래서 취소결정이
  확정되지 않았거나 뒤집혔으면 본집행은 유효하게 진행 중이다(2008마950).
* 이 사정들만으로는 "이익이 있다"가 확정되지 않는다. 다른 사정(`otherMoot`)이 없다는 구절이 있어야 한다. -/
def NoInterest (w : World) : Prop :=
  match w.stage with
  | some .merged => True
  | some .finished => True
  | some .collected => True
  | some (.registered whole _) => whole = true ∨ w.otherMoot
  | some .standing => w.otherMoot
  | some .mergedTooLate => w.otherMoot
  | some .erasedBySale => w.otherMoot
  | some .erasedByRegistrar => w.otherMoot
  | some .mergedRevoked => w.revocation = some .pending ∨ w.revocation = some .overturned ∨ w.otherMoot
  | none => False

/-- 보전처분의 단계만으로 취소를 구할 이익이 없어진다.
[법리 erased_not_moot] 가압류등기가 직권말소돼도 가압류결정의 효력은 그대로 남아, 집행의 존속 여부에 관계없이 취소를 신청할 수 있다(2018마1006은 경매 매각으로
말소된 때다. 그 밖의 사유로 직권말소된 때까지는 2020카단50162 s26의 말이다).
다른 특별한 사정(`otherMoot`)은 보지 않으므로 부정은 약한 목표다. -/
def StageMoots (w : World) : Prop :=
  match w.stage with
  | some .merged => True
  | some .finished => True
  | some .collected => True
  | some (.registered whole _) => whole = true
  | some .mergedRevoked => w.revocation = some .pending ∨ w.revocation = some .overturned
  | some .standing => False
  | some .mergedTooLate => False
  | some .erasedBySale => False
  | some .erasedByRegistrar => False
  | none => False

/-! ## 집행기간: 제292조 제2항, 구 민사소송법 제708조 제2항 -/

/-- 2주의 집행기간이 `d`에 시작한다.
[법리 exec_start] 부작위 가처분은 위반한 때부터, 고지 전부터 위반이 계속되면 고지된 날부터 센다(2010마985).
[법리 exec_start_continuing] 계속되는 작위는 불이행으로 간접강제가 필요하게 된 때부터 센다(99마6107, 2010마985).
82마카50은 단순한 부작위 가처분에 이 규정이 준용되지 않는다고 했다. 더 나중의 2010마985를 따랐다. -/
def ExecStarts (w : World) (d : Date) : Prop :=
  match w.duty with
  | some .immediate => w.notified = some d
  | some .inactionOngoing => w.notified = some d
  | some .inactionLater => w.needFrom = some d
  | some .continuing => w.needFrom = some d ∧ ∃ n, w.notified = some n ∧ n ≤ d
  | none => False

/-- 2주를 넘겨 집행했다(제292조 제2항). [법리 settlement_no_limit] 보전처분 절차의 화해권고결정에는 이 제한이 없다(2022마5873).
[법리 joint_compulsion] 가처분결정과 동시에 한 간접강제결정으로 배상금을 집행하는 데에도 없다(2008마1608.
판결은 부대체적 작위를 명한 가처분에 관한 것이다). -/
def ExecLate (w : World) : Prop :=
  w.basis = some .order ∧ ∃ d x, ExecStarts w d ∧ w.execOn = some x ∧ AfterDays d 14 x

/-! ## 모델의 기본값 -/

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  measure := none
  form := none
  ground := none
  remedy := none
  applicant := none
  citedAct := none
  orderServed := none
  orderMade := none
  orderDays := none
  suitState := none
  suer := none
  suitOn := none
  proofOn := none
  proofInTime := none
  asOf := none
  periodOver := none
  start := none
  action := none
  circumstance := none
  stage := none
  basis := none
  duty := none
  notified := none
  needFrom := none
  execOn := none
  execAtNotice := False
  sameBasis := False
  notYetAccrued := False
  reversalUnlikely := False
  abandoned := False
  obstacle := False
  claimExtinguished := False
  moneySuffices := False
  grossHarm := False
  interested := False
  standingOpen := False
  otherMoot := False
  noSuitThroughout := False
  cannotRefile := False
  coversBefore1990 := False

/-! ## 경계와 반례 -/

section Checks

/-- 요일 계산: 2000. 1. 1.은 토요일, 2008. 7. 6.은 일요일이다. -/
example : weekday (dayNum 20000101) = 5 ∧ weekday (dayNum 20080706) = 6 := by decide

/-- 제소명령 30일: 2002. 12. 18. 송달이면 2003. 1. 17.까지이고 1. 18.은 늦다. -/
example : ¬ AfterDays 20021218 30 20030117 ∧ AfterDays 20021218 30 20030118 := by decide

/-- 집행기간 2주: 2009. 9. 24. 고지면 10. 8.까지다. -/
example : ¬ AfterDays 20090924 14 20091008 ∧ AfterDays 20090924 14 20091009 := by decide

/-- 말일이 토요일이면 2008. 3. 22.부터만 월요일로 밀린다(2008. 3. 15.과 3. 22.은 토요일). -/
example : AfterDays 20080301 14 20080316 ∧ ¬ AfterDays 20080308 14 20080324 ∧
    AfterDays 20080308 14 20080325 := by decide

/-- 2월 말일 집행: 말일은 도착한 해의 2월 말일이다. -/
example : addYears 20080229 3 = 20110228 ∧ addYears 20080229 4 = 20120229 ∧ addYears 20090228 3 = 20120229 ∧
    addYears 20080228 3 = 20110228 ∧ addYears 19940228 10 = 20040229 := by decide

/-- 제소기간 햇수의 경계(결정으로 한 보전처분). -/
example : suitYears World.base 20020630 = 10 ∧ suitYears World.base 20020701 = 5 ∧
    suitYears World.base 20050727 = 5 ∧ suitYears World.base 20050728 = 3 := by decide

/-- 심리종결일이 말일 당일이면 아직 기간이 지나지 않았다. -/
example : ¬ AfterYears 20090703 3 20120703 := by decide

/-- 3년의 말일에 낸 소는 늦지 않고 다음 날은 늦다(2009. 7. 3.은 금요일). -/
example : ¬ AfterYears 20060703 3 20090703 ∧ AfterYears 20060703 3 20090704 := by decide

/-- 반례: 사유만 알고 나머지를 모르면 취소사유의 부정은 증명되지 않는다(부정되지 않는 세계가 있다). -/
example : ¬ ∀ w : World, w.ground = some .noSuit → ¬ CancelGround w := fun h =>
  h { World.base with ground := some .noSuit, start := some (.executed 20060703), action := some (.noneFor 3) } rfl
    ⟨20060703, rfl, Or.inl (by decide), Or.inl (by decide)⟩

/-- 반례: 집행일만 알면 취소사유도 증명되지 않는다. -/
example : ¬ ∀ w : World, w.ground = some .noSuit → w.start = some (.executed 20060703) → CancelGround w := fun h => by
  obtain ⟨_, _, _, h2⟩ := h { World.base with ground := some .noSuit, start := some (.executed 20060703) } rfl rfl
  exact h2

/-- 반례: 소가 없다는 것만으로는 제소명령 불이행이 아니다(기간이 아직 남은 세계). -/
example : ¬ ∀ w : World, NewOrderRegime w → ValidOrder w → w.suitState = some .absent → OrderDefault w := fun h => by
  have := h { World.base with citedAct := some .execution, orderServed := some 20240102, orderDays := some 30,
                              suitState := some .absent, asOf := some 20240110 }
    ⟨rfl, _, Or.inl rfl, by decide⟩ (by simp [ValidOrder]) rfl
  simp [OrderDefault, OldOrderRegime, PeriodOver, PastOrder, World.base] at this
  exact absurd this.2.2.1 (by decide)

/-- 반례: 5년 동안 제소하지 않았다는 인정만으로는 10년 기간의 미제소도, 그 부정도 나오지 않는다. -/
example : (¬ ∀ w : World, w.start = some (.executed 19960816) → w.action = some (.noneFor 5) → NoSuit w) ∧
    (¬ ∀ w : World, w.start = some (.executed 19960816) → w.action = some (.noneFor 5) → ¬ NoSuit w) := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · obtain ⟨e, he, _, h2⟩ := h { World.base with start := some (.executed 19960816), action := some (.noneFor 5) } rfl rfl
    simp only [StartsOn] at he
    subst he
    revert h2; simp [suitYears, World.base]
  · exact h { World.base with start := some (.executed 19960816), action := some (.noneFor 5), noSuitThroughout := True }
      rfl rfl ⟨19960816, rfl, Or.inl (by decide), Or.inr trivial⟩

/-- 반례: 본안 패소가 확정됐다는 사실만으로는 모든 세계에서 사정변경이 서지 않는다. -/
example : ¬ ∀ w : World, w.circumstance = some .lostFinal → Changed w := fun h =>
  h { World.base with circumstance := some .lostFinal, notYetAccrued := True } rfl trivial

/-- 집행권원: 구법에서 소가 없고 집행권원이 있으면 불이행이 아니고, 집행권원도 없으면 불이행이다. -/
example : ¬ OrderDefault { World.base with citedAct := some .procedure, periodOver := some true, suitState := some .titled } ∧
    OrderDefault { World.base with citedAct := some .procedure, periodOver := some true, suitState := some .absent } := by
  simp [OrderDefault, NewOrderRegime, OldOrderRegime, PeriodOver, NoLiveSuit, World.base]

/-- 장래 청구권: 기초 관계를 부정했거나, 장래 청구권이 아니었으면 본안 패소 확정과 같이 사정변경이다. -/
example : Changed { World.base with circumstance := some (.lostFinalFor false true), securedOnEvent := true } ∧
    Changed { World.base with circumstance := some (.lostFinalFor true true) } ∧
    ¬ Changed { World.base with circumstance := some (.lostFinalFor true true), securedOnEvent := true } := by
  simp [Changed, World.base]

/-- 해제: 앞선 가처분이 있거나 해제 뒤에 집행했으면 부정이 서지 않는 세계가 있다. -/
example : Changed { World.base with circumstance := some (.saleRescinded 19900430 19910115), injunctionFirst := true, rescissionBinds := True } ∧
    Changed { World.base with circumstance := some (.saleRescinded 19910116 19910115), rescissionBinds := True } ∧
    ¬ Changed { World.base with circumstance := some (.saleRescinded 19900430 19910115), rescissionBinds := True } := by
  simp [Changed, World.base]

/-- 토지거래허가: 피보전권리가 허가신청절차의 협력을 구할 권리였으면 이 법리로는 사정변경이 아니다. -/
example : ¬ Changed { World.base with circumstance := some (.unpermittedLand true), securedRight := some .permitCooperation } := by
  simp [Changed]

/-- 개시결정의 취소가 확정됐으면 취소를 구할 이익이 없다고 할 수 없다. -/
example : ¬ NoInterest { World.base with stage := some .mergedRevoked, revocation := some .final } ∧
    NoInterest { World.base with stage := some .mergedRevoked, revocation := some .overturned } := by
  simp [NoInterest, World.base]

/-- 보전의 효력: 청구기초가 다른 채권이 섞이면 서지 않고, 남은 원금이 없어도 서지 않는다. -/
example : ¬ EffectRemains { World.base with leftParts := [.namedPrincipal, .other] } ∧ ¬ EffectRemains World.base ∧
    ¬ EffectRemains { World.base with leftParts := [.other], sameBasis := True } := by
  simp [EffectRemains, World.base]

/-- 송달: 다른 사람에게 한 송달은 이 법리로 적법하지 않다. -/
example : ¬ ServiceValid { World.base with orderServedTo := some .other } := by simp [ServiceValid]

/-- 2주보다 짧은 제소기간: 특별한 사정이 있으면 유효할 수 있다. -/
example : ¬ ValidOrder { World.base with orderDays := some 10 } ∧
    ValidOrder { World.base with orderDays := some 10, exceptional := True } := by
  simp [ValidOrder, World.base]

/-- 변제한 채권 말고 다른 피보전권리가 있으면 변제만으로는 사정변경이 서지 않는다. -/
example : ¬ Changed { World.base with circumstance := some .securedPaid } := by simp [Changed, World.base]

/-- 가처분에 터잡은 등기가 목적물 일부에만 마쳐졌으면 취소를 구할 이익이 없다고 하지 못한다. -/
example : ¬ NoInterest { World.base with stage := some (.registered false false) } ∧
    NoInterest { World.base with stage := some (.registered true true) } := by simp [NoInterest, World.base]

/-- 단계를 모르면 이익이 있다고도 없다고도 하지 못한다. -/
example : (¬ ∀ w : World, StageMoots w) ∧ ¬ ∀ w : World, ¬ StageMoots w :=
  ⟨fun h => h { World.base with stage := some .erasedByRegistrar }, fun h => h { World.base with stage := some .finished } trivial⟩

end Checks

end VJK.Civil.ProvisionalCancel
