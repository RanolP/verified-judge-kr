import VerifiedJudgeKr.Basic

/-!
# 신주발행무효·합병·분할: 상법 제418조·제429조·제513조·제516조·제527조의5·제529조·제530조의9·제530조의11, 제335조·제337조 (명제 규칙)

조문 원문은 싣지 않는다. 조문 위치·시행일·확인 범위는 `docs/corpnull429/rules.json`과 `docs/corpnull429/versions.md`에 있다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `rules.json`의 `evaluative`): 원자 사실로 풀지 못한 판단.
   다툰 점에 대한 법원의 평가는 전제로 받지 않는다(받으면 순환). 그런 쟁점은 미증명으로 둔다.
3. **법령 규칙**(이 파일의 `def`). 판례에서 온 것은 `[법리]`로 표시하고 출처를 `rules.json`의 `doctrines`에 적는다.

값 필드의 `none`은 "판결문이 말하지 않음"이다. 전제로 `= none`을 적을 수 없으므로(`whole_text_fields`가 비어 있다)
판결문의 침묵에서는 어느 쪽 결론도 나오지 않는다. 사람 검토 전이다.

다루지 않는 것: 주주총회 소집·결의취소, 과점주주 세금, 1984. 9. 1. 전에 선고된 주권발행 전 양도 판결,
전자등록주식(제356조의2), 유한회사의 증자무효, 신주발행유지청구.
-/

namespace VJK.Civil.CorpNullity

/-! ## 어휘 -/

/-- 효력을 다투는 행위. -/
inductive Act
  /-- 신주발행(제416조). -/
  | shares
  /-- 전환사채·신주인수권부사채의 발행(제513조, 제516조의2). -/
  | bond
  /-- 전환권·신주인수권의 행사로 한 신주발행. -/
  | exercise
  /-- 합병(제522조). -/
  | merger
  /-- 분할 또는 분할합병(제530조의2). -/
  | split
  deriving Repr, DecidableEq

/-- 다투는 방법. -/
inductive Form
  /-- 무효의 소(제429조, 제529조). -/
  | nullity
  /-- 발행의 전제인 이사회·주주총회 결의의 무효·부존재 확인을 구하는 소, 또는 다른 소송의 공격방어방법. -/
  | indirect
  /-- 발행부존재 확인의 소. -/
  | nonexistence
  deriving Repr, DecidableEq

/-- 무효의 소의 원고. -/
inductive Party
  /-- 주주명부상 주주. -/
  | shareholder
  /-- 주식을 양수해 소송을 승계하거나 소를 낸 사람. 명의개서는 `onRegister`가 말한다. -/
  | transferee
  /-- 주식을 모두 넘긴 사람. 주주명부에 아직 남아 있는지는 `onRegister`가 말한다. -/
  | formerShareholder
  | director
  | auditor
  | liquidator
  | bankruptcyTrustee
  | creditor
  /-- 위 어디에도 들지 않는 사람. -/
  | outsider
  deriving Repr, DecidableEq

/-- 분할 당사회사. -/
inductive Side
  /-- 분할되는 회사(분할 뒤 존속). -/
  | divided
  /-- 분할로 설립되거나 분할합병으로 출자를 받은 회사 가운데 책임이 문제 되는 회사. -/
  | recipient
  /-- 받는 회사가 여럿일 때 `recipient`가 아닌 다른 받는 회사. -/
  | otherRecipient
  deriving Repr, DecidableEq

/-- 분할의 근거 절차. -/
inductive Route
  /-- 주주총회 승인결의(제530조의3 제2항). -/
  | resolution
  /-- 회생계획(채무자회생법 제272조). -/
  | rehabPlan
  deriving Repr, DecidableEq

/-- 승인된 분할계획서·분할합병계약서(또는 회생계획)에 적힌 책임 제한. -/
inductive Clause
  /-- 받는 회사가 출자받은 재산에 관한 채무만 부담한다. -/
  | contributed
  /-- 받는 회사가 승계하기로 따로 정한 채무만 부담한다. -/
  | designated
  /-- 받는 회사가 분할되는 회사의 채무를 아무것도 승계하지 않는다. -/
  | nothing
  /-- 책임 제한이 적혀 있지 않다. -/
  | absent
  deriving Repr, DecidableEq

/-- 주권발행 전 양도와 1984. 9. 1.(6월 경과 단서의 시행일)의 앞뒤. -/
inductive Era
  /-- 양도가 시행일 이후에 있었다. -/
  | transferAfter
  /-- 양도는 시행일 전이지만 시행일까지 주권이 발행되지 않았다. -/
  | noCertAtAct
  /-- 양도도 시행일 전이고, 시행일 전에 주권이 발행되어 양수인이 아닌 사람에게 교부되었다. -/
  | issuedBefore
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  -- 무효의 소
  act : Option Act
  form : Option Form
  plaintiff : Option Party
  /-- 신주·사채를 발행한 날, 합병·분할은 등기한 날. 전환권·신주인수권 행사로 낸 신주는 그 신주의 발행일. -/
  actOn : Option Date
  /-- 전환권·신주인수권 행사로 낸 신주에서, 그 사채를 발행한 날. -/
  bondOn : Option Date
  /-- 소를 낸 날. 승계참가는 원래의 소를 낸 날([법리] 2000다42786). -/
  filedOn : Option Date
  /-- 문제 된 무효사유를 처음 주장한 날. -/
  groundOn : Option Date
  /-- 문제 된 무효사유가 사채 발행에 관한 것일 뿐이다(행사나 신주발행에 관한 것이 아니다). -/
  bondGroundOnly : Option Bool
  /-- 전환권·신주인수권을 행사한 사람이 사채나 그 권리를 양수한 대주주·경영진 쪽이다. -/
  exercisedByController : Option Bool
  /-- 인수(청약·배정)가 있었다. -/
  subscribed : Option Bool
  /-- 대금을 납입했다(회사와 합의한 상계·대체 포함). -/
  paid : Option Bool
  /-- 발행 등기를 했다. -/
  registered : Option Bool
  /-- 주주들에게 가진 주식 수에 따라 먼저 인수할 기회를 주었다. -/
  offeredProRata : Option Bool
  /-- [평가] 주주 외의 자에게 배정할 근거가 정관에 있고 그 사유에 해당한다(구 상법 제513조 제3항의 결의를 포함한다). -/
  articlesBasis : Prop
  /-- [평가] 신기술 도입, 재무구조 개선 등 경영상 목적을 달성하기 위하여 필요하다. -/
  businessNeed : Prop
  /-- [평가] 발행의 절차적·실체적 흠이 극히 중대하여 발행이 존재하지 않는 정도다. -/
  graveDefect : Prop
  /-- [평가] 신주인수권 침해가 아닌 그 밖의 법령·정관 위반이 있다. -/
  otherBreach : Prop
  /-- [평가] 현저하게 불공정한 방법으로 발행했다. -/
  unfair : Prop
  /-- [평가] 그 흠이 회사법의 기본원칙에 반하거나 주주의 이익·지배권에 중대한 영향을 미쳐, 거래 안전을 고려해도
  묵과할 수 없는 정도다. -/
  gross : Prop
  /-- [평가] 합병비율·분할합병비율이 현저하게 불공정하다. -/
  ratioUnfair : Prop
  /-- [평가] 합병·분할 절차에 무효 원인이 되는 흠이 있다. -/
  procFlaw : Prop
  /-- [평가] 제189조에 따라 청구를 기각할 사정이 있다. -/
  discretion : Prop
  /-- 회생계획에 따른 합병·분할에서 원고가 회생채무자가 아닌 상대방 회사의 주주·이사 등이다. -/
  counterparty : Option Bool
  /-- 분할합병이다(`some false`는 단순분할). -/
  splitMerger : Option Bool
  /-- 채권자가 이의기간 안에 이의를 냈다. -/
  objected : Option Bool
  -- 분할 책임
  respondent : Option Side
  /-- 채무가 성립한 날. -/
  debtOn : Option Date
  /-- 분할등기를 한 날(여럿이면 책임이 문제 되는 회사의 등기일). -/
  splitOn : Option Date
  /-- 분할 전에 성립한 채무라고 인정되었다. -/
  debtBefore : Option Bool
  /-- 채무를 낳은 계약을 체결한 날. -/
  basisOn : Option Date
  /-- 채무를 낳은 계약이 분할 전에 체결되었다. -/
  basisBefore : Option Bool
  /-- 합병·분할의 근거 절차. -/
  route : Option Route
  clause : Option Clause
  /-- 계획서·계약서에 따라 그 채무를 부담하기로 된 회사. -/
  assignedTo : Option Side
  publicNotice : Option Bool
  /-- 그 채권자에게 따로 최고했다. -/
  individualNotice : Option Bool
  /-- 채권자의 성명·주소와 채권 내용이 회사의 장부 등으로 회사에 알려져 있었다. -/
  onBooks : Option Bool
  /-- 회사의 대표이사 개인이 그 채권자를 알고 있었다. -/
  knownToRep : Option Bool
  /-- [평가] 회사가 알고 있는 채권자다. -/
  knownCreditor : Prop
  /-- [평가] 채권자가 분할에 관여하고 미리 알아 예측하지 못한 손해를 입을 우려가 없다. -/
  noSurprise : Prop
  /-- [평가] 책임 제한 조항이 법이 허용하는 정함에 해당한다(2016. 3. 2. 전 분할의 `designated`, 그 뒤 분할의 `nothing`). -/
  designatedOk : Prop
  /-- 회생절차의 공익채권이다. -/
  claimPublic : Option Bool
  /-- 공익채권자가 책임 제한에 동의했다. -/
  publicConsent : Option Bool
  -- 소멸시효
  /-- 분할 전 회사를 상대로 한 판결이 확정된 날. -/
  finalJudgmentOn : Option Date
  prescStart : Option Date
  prescYears : Option Nat
  suitOn : Option Date
  /-- 책임이 문제 되는 회사에 효력이 미치는 시효의 중단·정지가 있었다. -/
  interrupted : Option Bool
  -- 주식 양도
  /-- 회사 성립일 또는 신주의 납입기일. -/
  baseOn : Option Date
  transferOn : Option Date
  era : Option Era
  /-- 주식 양도의 합의가 있었다(매매이든 채권의 담보로 한 양도이든 같다. `HoldsShares`의 [법리 security_transfer]). -/
  transferMade : Option Bool
  /-- 양도 당시 주권이 발행되어 있었다. -/
  certIssued : Option Bool
  /-- 양수인에게 주권을 교부했다. -/
  delivered : Option Bool
  /-- 양도가 회사 성립 후 또는 신주의 납입기일 후 6월이 경과한 뒤에 있었다고 인정되었다. -/
  sixPassed : Option Bool
  /-- 그날까지 주권이 발행되지 않았다. -/
  noCertThrough : Option Date
  /-- 양도 뒤 6월이 경과했고 그때까지 주권이 발행되지 않았다고 인정되었다. -/
  sixPassedLater : Option Bool
  /-- 적법한 주주명부(실질주주명부 포함)에 주주로 적혀 있다. -/
  onRegister : Option Bool
  /-- 명의개서를 청구했으나 회사가 거절하거나 미루었다. -/
  refused : Option Bool
  /-- [평가] 그 거절·지연이 부당하다. -/
  refusalUnjust : Prop
  /-- 확정일자 있는 증서로 한 양도통지가 도달하거나 승낙을 받은 날. 우열을 따지는 때까지 갖춘 것만 적는다
  ([법리] 뒤에 갖춘 대항력은 소급하지 않는다. 2009다88631). -/
  perfectedOn : Option Date
  /-- 우열을 따지는 때까지 확정일자 있는 통지·승낙을 갖추었다. -/
  perfected : Option Bool
  /-- 경합하는 사람이 양수인이다(`some false`는 압류·가압류채권자). -/
  rivalIsTransferee : Option Bool
  /-- 경합하는 양수인이 확정일자 있는 통지·승낙을 갖춘 날, 압류·가압류채권자는 그 결정이 회사에 송달된 날.
  우열을 따지는 때까지의 것만 적는다. -/
  rivalOn : Option Date
  /-- 경합하는 양수인이 우열을 따지는 때까지 확정일자 있는 통지·승낙을 갖추었다. -/
  rivalPerfected : Option Bool
  /-- 경합하는 양수인이 먼저 명의개서를 마쳤다. -/
  rivalRegisteredFirst : Option Bool
  -- 가압류·압류의 범위
  /-- 가압류·압류 결정이 양도인이 가진 주식 전부를 목적물로 적었고, 그 가운데 일부로 범위를 제한하지 않았다. -/
  attachedWhole : Option Bool := none
  /-- 양수한 주식이 그 목적물로 적힌 주식 가운데 일부다. -/
  boughtFromAttached : Option Bool := none
  /-- 양수인 쪽의 양도통지가 처음 회사에 도달한 날. 그 통지가 적법한 대항요건인지는 말하지 않는다(그것은 `perfectedOn`). -/
  noticeArrivedOn : Option Date := none
  -- 신주발행의 결의와 대표
  /-- 문제 된 양도의 양수인과 그에게서 다시 주식을 넘겨받은 사람들만 모여 주주총회를 열었고, 종전 주주들에게는
  통지하지 않았으며 그들은 참석하지 않았다. -/
  onlyTransfereesMet : Option Bool := none
  /-- 그 총회에서 이사로 선임된 사람들로 구성된 이사회가 신주 발행을 결의했다. -/
  boardFromMeeting : Option Bool := none
  /-- 신주를 발행한 대표이사도 그 이사들이 선임했다. -/
  repFromBoard : Option Bool := none
  /-- 회생계획이 아니라 당사회사가 맺은 계약으로 한 합병·분할합병이다. -/
  byContract : Option Bool := none
  -- 주식 양도계약의 해제
  /-- 양수인이 (일부) 대금을 지급하기로 한 날. -/
  priceDueOn : Option Date := none
  /-- 양도인이 그 대금의 지급을 청구한 것이 양수인에게 닿은 날. -/
  demandOn : Option Date := none
  /-- 계약이 불이행을 바로잡을 기간으로 정한 날수. -/
  cureDays : Option Nat := none
  /-- 계약을 해제한다는 의사표시가 양수인에게 닿은 날. -/
  rescindedOn : Option Date := none
  /-- 해제할 때까지 그 대금이 지급되지 않았다. -/
  priceUnpaid : Option Bool := none
  /-- 양수인이 해제 전에 그 주식을 다시 넘겼다. -/
  resold : Option Bool := none
  /-- 그 재양도에 확정일자 있는 통지·승낙이 있었다고 인정되었다(`some false`: 그렇게 볼 증거가 없다고 법원이 판단했다). -/
  resalePerfected : Option Bool := none
  -- 명의개서 청구
  /-- [평가] 그 양도계약이 통정허위표시여서 무효다. -/
  sham : Prop := False
  -- 신주의 배정
  /-- 회사가 신주를 주주명부에 기재된 주주에게 배정했다(실질상의 주주가 따로 있는지는 말하지 않는다). -/
  allottedToRegistered : Option Bool := none
  -- 주주총회의 참석
  /-- 총회가 열릴 무렵 주주명부에 주주로 적혀 있던 사람들. -/
  registerNames : Option (List String) := none
  /-- 그 총회를 함께 연 사람들. -/
  metBy : Option (List String) := none

/-! ## 기간 계산: 민법 제157조·제159조·제160조·제161조 -/

/-- `YYYYMMDD` 날짜의 일련번호(그레고리력). -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

/-- 그달의 날수. -/
def monthLen (y m : Nat) : Nat :=
  if m = 2 then (if y % 4 = 0 ∧ (y % 100 ≠ 0 ∨ y % 400 = 0) then 29 else 28)
  else if m = 4 ∨ m = 6 ∨ m = 9 ∨ m = 11 then 30 else 31

/-- `d`부터 `k`개월의 말일. 초일을 빼므로 기산일은 `d` 다음 날이고, `k`개월 뒤 기산일에 해당하는 날의 전날이 말일이다.
기산일이 달의 첫날이면(`d`가 월말) `k`개월 뒤 달의 월말이 말일이고, 해당하는 날이 없으면 그달의 월말이다. -/
def periodEnd (d : Date) (k : Nat) : Date :=
  let y := d / 10000
  let m := d / 100 % 100
  let t := m - 1 + k
  let y' := y + t / 12
  let m' := t % 12 + 1
  let len := monthLen y' m'
  y' * 10000 + m' * 100 + (if d % 100 = monthLen y m then len else min (d % 100) len)

/-- `u`가 `d`부터 `k`개월의 말일 이전이다. -/
def InPeriod (d u : Date) (k : Nat) : Prop := dayNum d ≤ dayNum u ∧ dayNum u ≤ dayNum (periodEnd d k)

/-- `u`가 `d`부터 `k`개월의 말일보다 10일 넘게 늦다. 말일이 공휴일이면 다음 날로 늘어나는데(민법 제161조) 판결문이
공휴일을 적지 않으면 알 수 없다. 가장 긴 연휴(2017. 9. 30.~10. 9.)로도 닿지 않는 날만 기간이 지난 것으로 본다.
말일 뒤 10일 안의 날에는 `InPeriod`도 `PastPeriod`도 서지 않는다. -/
def PastPeriod (d u : Date) (k : Nat) : Prop := dayNum (periodEnd d k) + 10 < dayNum u

instance (d u k) : Decidable (InPeriod d u k) := by unfold InPeriod; infer_instance
instance (d u k) : Decidable (PastPeriod d u k) := by unfold PastPeriod; infer_instance

/-! ## 제소기간과 원고적격: 제429조, 제529조, 제530조의11 제1항 -/

/-- 신주·사채 발행이다. 제429조는 신주발행에 적용되고, 전환사채·신주인수권부사채 발행에는 유추적용된다
([법리 bond_analogy] 2000다37326, 2003다9636. 신주인수권부사채는 2015다202919). -/
def IssuanceAct (w : World) : Prop :=
  w.act = some .shares ∨ w.act = some .bond ∨ w.act = some .exercise

/-- 합병·분할이다(제529조, 분할은 제530조의11 제1항이 준용). -/
def ReorgAct (w : World) : Prop := w.act = some .merger ∨ w.act = some .split

/-- 상법의 무효의 소가 있는 합병·분할이다. 회생계획에 따른 것에는 제529조 등이 적용되지 않고(채무자회생법 제271조·
제272조), 상대방 회사 쪽만 예외다. -/
def ReorgSuit (w : World) : Prop :=
  ReorgAct w ∧ (w.route = some .resolution ∨ (w.route = some .rehabPlan ∧ w.counterparty = some true))

/-- 무효의 소를 발행일·등기일부터 6월 안에 냈다. 발행부존재 확인의 소에는 기간 제한이 없다([법리 nonexistence_no_period] 2003다9636, 87다카2316).
전환권·신주인수권 행사로 낸 신주는 그 신주의 발행일부터 센다([법리 exercise_period] 2021다201054). -/
def Timely (w : World) : Prop :=
  (w.form = some .nullity ∧ (IssuanceAct w ∨ ReorgSuit w) ∧
    ∃ a f, w.actOn = some a ∧ w.filedOn = some f ∧ InPeriod a f 6) ∨
  (w.form = some .nonexistence ∧ IssuanceAct w)

/-- 무효의 소를 6월이 지난 뒤에 냈다. -/
def Late (w : World) : Prop :=
  w.form = some .nullity ∧ (IssuanceAct w ∨ ReorgSuit w) ∧
    ∃ a f, w.actOn = some a ∧ w.filedOn = some f ∧ PastPeriod a f 6

/-- 회사가 알고 있는 채권자다. [법리] 장부 등으로 성명과 주소가 회사에 알려진 사람과 대표이사 개인이 아는
채권자가 든다(2011다38516). -/
def Known (w : World) : Prop := w.onBooks = some true ∨ w.knownToRep = some true ∨ w.knownCreditor

/-- 회사에 대하여 주주권을 행사할 수 있다. [법리 register_only] 적법한 주주명부에 적힌 사람만 할 수 있고, 명의개서 청구가 부당하게
거절되거나 미루어졌으면 다르다(2015다248342 전원합의체. 회사가 명부 밖의 양수인을 스스로 인정할 수 있다던
종전 법리는 폐기되었다). -/
def MayExercise (w : World) : Prop :=
  w.onRegister = some true ∨ (w.refused = some true ∧ w.refusalUnjust)

/-- 채권자에게 이의를 낼 기회를 주어야 한다. 합병·분할합병은 언제나, 단순분할은 책임을 제한할 때만이다
(제530조의9 제4항, 제530조의11 제2항). -/
def NoticeDue (w : World) : Prop :=
  w.act = some .merger ∨ (w.act = some .split ∧
    (w.splitMerger = some true ∨ w.clause = some .contributed ∨ w.clause = some .designated ∨ w.clause = some .nothing))

/-- 합병·분할을 승인하지 않은 채권자다. 이의기간 안에 이의를 냈거나, 공고나 필요한 개별 최고가 없어 승인한 것으로 볼 수
없다(제527조의5 제3항, 제232조 제2항. 뒤의 갈래는 조문 구조에서 읽은 것이고, 분할에
관여해 미리 안 채권자는 뺀다). -/
def NotApproved (w : World) : Prop :=
  w.objected = some true ∨
  (NoticeDue w ∧ ¬ w.noSurprise ∧ (w.publicNotice = some false ∨ (Known w ∧ w.individualNotice = some false)))

/-- 무효의 소의 원고적격. 신주발행은 주주·이사·감사(감사는 1984. 9. 1. 시행 법률 제3724호부터. 부칙 제2조가 시행 전에
생긴 사항에도 적용하므로 제소일로 가른다), 합병·분할은 청산인·파산관재인·승인하지 않은 채권자를 더한다.
[법리] 주식 양수인은 사실심 변론종결 전에 명의개서를 마쳐야 회사에 대항한다(2000다42786). 부당하게 거절당한 양수인은
다르다(2015다248342). 주식을 넘겼어도 주주명부에 남아 있는 사람은 회사에 대하여 주주권을 행사하므로 원고가 된다고 본다
(같은 판결에서 끌어낸 해석). 적격이 없다는 결론은 `form = some .nullity`와 함께 적는다. 다른 소의 적격은 이 규칙이 말하지 않는다. -/
def Standing (w : World) : Prop :=
  (IssuanceAct w ∨ ReorgSuit w) ∧
  (w.plaintiff = some .shareholder ∨ (w.plaintiff = some .transferee ∧ MayExercise w) ∨
   (w.plaintiff = some .formerShareholder ∧ w.onRegister = some true) ∨
   w.plaintiff = some .director ∨
   (w.plaintiff = some .auditor ∧ ∃ f, w.filedOn = some f ∧ 19840901 ≤ f) ∨
   (ReorgSuit w ∧ (w.plaintiff = some .liquidator ∨ w.plaintiff = some .bankruptcyTrustee ∨
     (w.plaintiff = some .creditor ∧ NotApproved w))))

/-! ## 주장할 수 없는 무효사유와 다투는 방법 -/

/-- [법리 new_ground_barred] 6월이 지난 뒤에 새로 주장한 무효사유다(2000다37326, 2010다49380). 발행일이 없으면 소를 낸 날부터 센다.
소는 발행 뒤에 내므로 발행일부터 세면 더 일찍 끝난다. 합병·분할에는 이 법리를 말한 판결을 확인하지 못해 넣지 않았다. -/
def GroundLate (w : World) : Prop :=
  IssuanceAct w ∧ w.form = some .nullity ∧ ∃ g, w.groundOn = some g ∧
    ((∃ a, w.actOn = some a ∧ PastPeriod a g 6) ∨ (∃ f, w.filedOn = some f ∧ PastPeriod f g 6))

/-- [법리] 전환권·신주인수권 행사로 낸 신주의 무효의 소에서는 사채 발행의 무효사유를 주장할 수 없다. 대주주 등이
사채나 권리를 양수해 행사했으면 신주발행의 무효사유에 준한다(2021다205650, 2021다201054). -/
def GroundMisplaced (w : World) : Prop :=
  w.act = some .exercise ∧ w.form = some .nullity ∧ w.bondGroundOnly = some true ∧
    w.exercisedByController = some false

/-- 그 무효사유는 이 소에서 주장할 수 없다. -/
def GroundBarred (w : World) : Prop := GroundLate w ∨ GroundMisplaced w

/-- 발행의 실체가 있다: 인수와 납입이 있고 등기했다([법리] 2003다9636이 본 사정). -/
def HasSubstance (w : World) : Prop :=
  w.subscribed = some true ∧ w.paid = some true ∧ w.registered = some true

/-- [법리] 발행의 효력이 생긴 뒤에는 무효의 소로만 다툴 수 있어, 전제인 결의의 무효확인 등으로 다투는 것은
부적법하다. 발행이 존재하지 않는 정도의 흠이 있으면 다르다(87다카2316, 2003다9636). -/
def ImproperForm (w : World) : Prop :=
  IssuanceAct w ∧ w.form = some .indirect ∧ HasSubstance w ∧ ¬ w.graveDefect

/-- 발행부존재 확인 청구는 발행의 실체가 있고 흠이 극히 중대하지 않으면 이유 없다([법리] 2003다9636, 87다카2316). -/
def ExistenceShown (w : World) : Prop :=
  IssuanceAct w ∧ w.form = some .nonexistence ∧ HasSubstance w ∧ ¬ w.graveDefect

/-! ## 신주인수권 침해와 무효: 제418조, 제513조 제3항, 제516조의2 제4항 -/

/-- 제3자배정이다. [법리 pro_rata_test] 주주들에게 가진 주식 수에 따라 먼저 인수할 기회를 주었는지로 정한다. 실권한 신주를
제3자에게 처분해도 주주배정이다(2010다49380, 2007도4949 전원합의체). -/
def ThirdParty (w : World) : Prop := w.offeredProRata = some false

/-- 주주의 신주인수권을 침해했다. 2001. 7. 24. 시행 법률 제6488호부터는 정관의 근거에 더해 경영상 목적이 필요하다.
그 전 발행은 정관의 근거만 본다(부칙 제3항 단서: 종전 규정으로 생긴 효력은 그대로다). [법리] 행사로 낸 신주는 대주주 등이
양수해 행사했으면 회사가 경영상 목적 없이 신주를 발행한 것과 같다(2021다201054). 이때의 시기는 사채 발행일로 본다. -/
def InfringesPreemption (w : World) : Prop :=
  ThirdParty w ∧
    (¬ w.articlesBasis ∨ (¬ w.businessNeed ∧ (w.act = some .shares ∨ w.act = some .bond) ∧
      ∃ a, w.actOn = some a ∧ 20010724 ≤ a) ∨
     (¬ w.businessNeed ∧ w.act = some .exercise ∧ w.exercisedByController = some true ∧
      ∃ b, w.bondOn = some b ∧ 20010724 ≤ b))

/-- 무효사유가 있다(본안만. 제소기간·적격·주장할 수 있는 사유인지는 따로 본다). 발행은 법령·정관 위반이나 현저한 불공정이 있고 그것이 묵과할 수 없는 정도여야 한다
([법리] 2008다65860, 2008다50776). 합병·분할은 현저하게 불공정한 비율([법리] 2007다64136)이나 절차의 흠이 있어야
한다. 어느 쪽이든 제189조의 재량기각 사유가 없어야 한다(제430조, 제240조, 제530조 제2항, 제530조의11 제1항). -/
def Void (w : World) : Prop :=
  (IssuanceAct w ∧ (InfringesPreemption w ∨ w.otherBreach ∨ w.unfair) ∧ w.gross ∧ ¬ w.discretion) ∨
  (ReorgSuit w ∧ (w.ratioUnfair ∨ w.procFlaw) ∧ ¬ w.discretion)

/-! ## 분할 당사회사의 책임: 제530조의9, 제530조의11 제2항, 제527조의5 -/

/-- 분할 전에 성립한 채무다. 분할은 등기로 효력이 생긴다(제530조의11 제1항, 제234조).
[법리 contract_before_split] 분할 전에 체결된 계약에서 생긴 채무이면 공급과 변제기가 분할 뒤여도 든다(2007다73321). -/
def PreSplit (w : World) : Prop :=
  w.debtBefore = some true ∨ w.basisBefore = some true ∨
  (∃ d s, w.debtOn = some d ∧ w.splitOn = some s ∧ d < s) ∨
  (∃ d s, w.basisOn = some d ∧ w.splitOn = some s ∧ d < s)

/-- 책임 제한 조항이 법이 허용하는 것이다. 2016. 3. 2. 시행 법률 제13523호 전에는 "출자한 재산에 관한 채무"만
부담한다고 정할 수 있었고, 그 뒤에는 승계하기로 정한 채무만 부담한다고 정할 수 있다. [법리 clause_required] 그런 취지가 적힌
계획서·계약서를 승인결의로 정해야 한다(제530조의9 제2항·제3항, 2009다95769). [법리 no_assumption_void] 채무를 전혀 승계하지 않는다는 정함은 구법 제530조의9에
어긋나 채권자에게 효력이 없다(2008다96291). 새 법에서는 확인한 판결이 없어 `designatedOk` 평가에 맡긴다. -/
def ClauseValid (w : World) : Prop :=
  w.clause = some .contributed ∨
  (w.clause = some .designated ∧ ((∃ s, w.splitOn = some s ∧ 20160302 ≤ s) ∨ w.designatedOk)) ∨
  (w.clause = some .nothing ∧ w.designatedOk ∧ ∃ s, w.splitOn = some s ∧ 20160302 ≤ s)

/-- 채권자보호절차를 지켰다: 공고했고, 알고 있는 채권자이면 따로 최고했다(제527조의5 제1항). -/
def NoticeOk (w : World) : Prop :=
  w.publicNotice = some true ∧ (Known w → w.individualNotice = some true)

/-- 주주총회 승인결의에 따른 책임 제한이 절차까지 갖추었다. [법리] 알고 있는 채권자에게 개별 최고를 빠뜨리면
그 채권자에게는 제한이 미치지 않는다(2003다25973). -/
def LimitedByNotice (w : World) : Prop :=
  w.route = some .resolution ∧ ClauseValid w ∧ NoticeOk w

/-- [법리] 개별 최고가 없어도 채권자가 분할을 미리 알아 예측하지 못한 손해를 입을 우려가 없으면 책임 제한이
미친다(2008다74963). -/
def LimitedNoSurprise (w : World) : Prop :=
  w.route = some .resolution ∧ ClauseValid w ∧ w.noSurprise

/-- 회생계획에 따른 책임 제한. 채권자보호절차가 필요 없으나(채무자회생법 제272조 제1항·제4항), [법리] 공익채권자에게는
동의가 없으면 미치지 않는다(2014다31806, 2015다10868). -/
def LimitedByPlan (w : World) : Prop :=
  w.route = some .rehabPlan ∧
    (w.clause = some .contributed ∨ w.clause = some .designated ∨ w.clause = some .nothing) ∧
    (w.claimPublic = some false ∨ w.publicConsent = some true)

/-- 연대책임이 배제되었다(제530조의9 제2항·제3항). -/
def Limited (w : World) : Prop := LimitedByNotice w ∨ LimitedNoSurprise w ∨ LimitedByPlan w

/-- 상대방 회사가 분할 전 채무를 갚을 책임을 진다. 그 채무를 부담하기로 된 회사이거나, 연대책임이 배제되지 않았다. -/
def SplitLiable (w : World) : Prop :=
  PreSplit w ∧ ∃ r, w.respondent = some r ∧ (w.assignedTo = some r ∨ ¬ Limited w)

/-! ## 연대채무의 소멸시효: 민법 제165조, 제178조 -/

/-- 시효가 `s`부터 `p`년 동안 진행한다(판결로 확정된 채권은 민법 제165조 제1항·제178조 제2항). [법리 same_prescription] 받는 회사의 연대채무는 분할 전 회사의 채무와 시효의 기산점·기간이
같다. 분할 전에 그 회사를 상대로 판결이 확정되었으면 확정된 때부터 10년이다(2017다213197, 2016다34687). -/
def RunsFrom (w : World) (s : Date) (p : Nat) : Prop :=
  (w.finalJudgmentOn = some s ∧ p = 10 ∧ ∃ t, w.splitOn = some t ∧ s < t) ∨
  (w.prescStart = some s ∧ w.prescYears = some p)

/-- 시효가 완성되기 전에 소를 냈다. -/
def NotPrescribed (w : World) : Prop :=
  ∃ s p u, RunsFrom w s p ∧ w.suitOn = some u ∧ InPeriod s u (12 * p)

/-- 시효가 완성되었다(중단·정지가 없었다고 인정된 때만). -/
def Prescribed (w : World) : Prop :=
  ∃ s p u, RunsFrom w s p ∧ w.suitOn = some u ∧ PastPeriod s u (12 * p) ∧ w.interrupted = some false

/-! ## 주권발행 전 주식 양도: 제335조 제3항, 제336조 제1항 -/

/-- 6월 경과 단서가 적용되는 양도다. 단서는 1984. 9. 1. 시행 법률 제3724호가 두었고 부칙 제6조가 그 전의 양도에도
적용했다. [법리 era_limit] 시행 전에 이미 주권이 발행되어 양수인이 아닌 사람에게 교부되었으면 적용하지 않는다(87다카2316). -/
def EraOk (w : World) : Prop :=
  (∃ t, w.transferOn = some t ∧ 19840901 ≤ t) ∨ w.era = some .transferAfter ∨ w.era = some .noCertAtAct

/-- 6월이 경과한 뒤의 양도다. -/
def AfterSix (w : World) : Prop :=
  w.sixPassed = some true ∨
  ∃ b t, w.baseOn = some b ∧ w.transferOn = some t ∧ dayNum (periodEnd b 6) < dayNum t

/-- [법리 cure_after_six] 6월 전의 양도라도 6월이 지나도록 주권이 발행되지 않았으면 흠이 치유된다(2000두1850, 2011다62076). -/
def Cured (w : World) : Prop :=
  w.sixPassedLater = some true ∨
  ∃ b u, w.baseOn = some b ∧ w.noCertThrough = some u ∧ dayNum (periodEnd b 6) < dayNum u

/-- 주식 양도가 제335조 제3항·제336조의 제한에 걸리지 않는다. 주권이 발행되었으면 그 교부가 있어야 하고(제336조 제1항), 발행되기
전이면 [법리 transfer_by_intent] 지명채권 양도의 일반원칙에 따라 의사표시만으로 양도된다. 이사회 승인(제335조 제2항)은 따로 보지 않는다. -/
def TransferOk (w : World) : Prop :=
  (w.certIssued = some false ∧ EraOk w ∧ (AfterSix w ∨ Cured w)) ∨ (w.certIssued = some true ∧ w.delivered = some true)

/-- 회사에 대한 관계에서 양수인이 (명의개서와 별개로) 주주가 되었다. 경합하는 양수인·압류채권자와의 우열은 따로 본다(`Prior`, `Loses`).
양도계약의 무효(`sham`)와 그 뒤에 권리를 잃은 사정은 말하지 않는다. [법리 transfer_by_intent] 주권발행 전 주식은 의사표시만으로 양도되고,
명의개서는 대항요건일 뿐 양도의 효력 요건이 아니다(99다67529, 2017다221501). [법리 security_transfer] 채권의 담보로 한 양도도 바로
양도담보의 효력이 생겨 양도담보권자가 대외적으로 주주다(2017다221501, 93다8719). -/
def HoldsShares (w : World) : Prop := w.transferMade = some true ∧ TransferOk w

/-- 주권발행 전 주식의 양수인이 회사에 명의개서를 청구할 수 있다. [법리 register_demand] 양도인의 협력 없이 양수 사실을 증명해 혼자
청구할 수 있다(92다16386, 2005다45537). 양도계약이 통정허위표시이면 다르다. [법리 attachment_no_bar] 그 주식이 가압류되어 있어도
청구를 배척하지 못하므로 가압류가 있는지는 묻지 않는다(채권 2001다59033, 주식 2021다238711). -/
def RegistrationDue (w : World) : Prop := w.certIssued = some false ∧ HoldsShares w ∧ ¬ w.sham

/-- 주주명부상의 주주가 배정받은 신주의 주주가 되었다. [법리 new_shares_to_registered] 회사가 명부에 기재된 주주에게 배정하기로 한 신주의
인수권은 실질상의 주주인지와 관계없이 명부에 기재된 주주에게 귀속되고(94다25735, 2008다96963), 인수하여 대금을 납입하면 주주가 된다
(제423조 제1항). -/
def AcquiresNewShares (w : World) : Prop :=
  w.allottedToRegistered = some true ∧ w.onRegister = some true ∧ w.subscribed = some true ∧ w.paid = some true

/-- 주주명부상의 주주 전원이 모인 총회가 아니다. [법리 register_only] 누가 주주로서 모였는지는 명부로 정하므로, 명의를 복구하지 않은 종전
주주가 모인 것은 명부상 주주의 참석이 아니다. 전원이 모여 동의했다면 소집절차의 흠이 치유되는지는 이 정의가 말하지 않는다. -/
def NotAllRegisteredMet (w : World) : Prop :=
  ∃ r m x, w.registerNames = some r ∧ w.metBy = some m ∧ x ∈ r ∧ x ∉ m

/-! ## 경합하는 양수인·압류채권자 -/

/-- 주권발행 전 주식에서 경합하는 사람보다 앞선다. [법리 dated_certificate] 회사 이외의 제3자에게 대항하려면 지명채권의 양도와 마찬가지로
확정일자 있는 통지·승낙이 있어야 하고(94다36421, 2005다45537), [법리 order_by_arrival] 지명채권의 이중양수인·(가)압류채권자와의 우열은
통지의 도달 또는 승낙과 결정 송달의 앞뒤로 정한다(93다24223 전원합의체). 그래서 확정일자 있는 통지·승낙을 갖춘 날이 상대방의 그것이나 압류명령 송달일보다
빠르거나, 상대방 양수인이 갖추지 못했다(94다36421, 2009다88631, 2017다221501). 같은 날이면 앞뒤를 말하지 않는다. -/
def Prior (w : World) : Prop :=
  w.certIssued = some false ∧ ∃ a, w.perfectedOn = some a ∧
    ((w.rivalIsTransferee = some true ∧ w.rivalPerfected = some false) ∨ ∃ b, w.rivalOn = some b ∧ a < b)

/-- 주권발행 전 주식에서 경합하는 사람이 앞선다. [법리] 둘 다 확정일자가 없으면 먼저 통지·승낙과 명의개서를 갖춘 양수인에게 앞선다고
주장할 수 없다(2009다88631). -/
def Loses (w : World) : Prop :=
  w.certIssued = some false ∧
  ((∃ a b, w.perfectedOn = some a ∧ w.rivalOn = some b ∧ b < a) ∨
   (w.perfected = some false ∧ ((∃ b, w.rivalOn = some b) ∨ w.rivalPerfected = some true ∨
     (w.rivalPerfected = some false ∧ w.rivalRegisteredFirst = some true))))

/-- 갖춘 날과 갖추지 못했다는 값이 서로 어긋나지 않는다. -/
def Coherent (w : World) : Prop :=
  (w.perfected = some false → w.perfectedOn = none) ∧ (w.rivalPerfected = some false → w.rivalOn = none)

/-- 어긋나지 않는 사실에서는 앞선다와 뒤진다가 함께 서지 않는다. -/
theorem not_prior_and_loses (w : World) (hc : Coherent w) : ¬ (Prior w ∧ Loses w) := by
  rintro ⟨⟨_, a, ha, h⟩, _, ⟨a', b', ha', hb', hlt⟩ | ⟨hp, _⟩⟩
  · rw [ha] at ha'; cases ha'
    rcases h with ⟨_, hr⟩ | ⟨b, hb, h⟩
    · rw [hc.2 hr] at hb'; cases hb'
    · rw [hb] at hb'; cases hb'; exact absurd h (Nat.not_lt.mpr (Nat.le_of_lt hlt))
  · rw [hc.1 hp] at ha; cases ha

/-- 가압류·압류가 양수한 주식에 미친다. [법리: attachment_whole] 목적물의 범위에 특별한 제한을 두지 않았으면 효력은 그 전부에 미치고
(금전채권의 압류 91다12233, 주식 가압류 2021다238711 s23. 청구금액이 목적물의 가액보다 적어도 같다),
[법리: attachment_before_notice] 양도의 합의가 먼저 있었어도 대항요건을 갖추기 전에 가압류되면 양수인은 권리가 제한된 상태로
양수한다(채권 2001다59033, 주식 2021다238711 s25. 주권발행 전 주식의 양도는 지명채권 양도의 일반원칙에 따르고 확정일자 있는 통지·승낙을 갖추어야
제3자에게 대항한다. [법리 dated_certificate]). 효력은 회사에 송달된 때 생긴다(민사집행법 제227조 제3항, 제251조, 제291조).
처음 도달한 양도통지가 송달보다 늦으면 그 통지가 적법한 대항요건인지와 상관없이 결론이 같다. -/
def AttachmentReaches (w : World) : Prop :=
  w.certIssued = some false ∧ w.rivalIsTransferee = some false ∧
  w.attachedWhole = some true ∧ w.boughtFromAttached = some true ∧
  ∃ b n, w.rivalOn = some b ∧ w.noticeArrivedOn = some n ∧ b < n

/-! ## 존재하지 않는 신주발행 -/

/-- [법리: meeting_nonexistent] 주주들은 참석하지 않고 주주 아닌 사람들만 모여 한 총회 결의는 존재하지 않는다(93다61338).
모인 사람들이 주주가 아니라는 것은 그들이 기댄 양도에서 양수인이 주주가 되지 못했다는 것(`¬ HoldsShares`)으로 끌어낸다. -/
def MeetingNonexistent (w : World) : Prop := w.onlyTransfereesMet = some true ∧ ¬ HoldsShares w

/-- [법리: issuance_nonexistent] 존재하지 않는 총회에서 선임된 이사들의 이사회는 존재하지 않고, 그 이사회의 결의와 그들이 선임한
대표이사에 의한 신주발행은 흠이 극히 중대하여 존재하지 않는다(92다21692, 2024다321829, 87다카2316). -/
def IssuanceNonexistent (w : World) : Prop :=
  w.act = some .shares ∧ MeetingNonexistent w ∧ w.boardFromMeeting = some true ∧ w.repFromBoard = some true

/-- [법리: exclusive_suit] 신주발행이 존재하지 않으면 그 전제인 결의의 부존재 확인을 무효의 소나 6월의 기간에 매이지 않고 구할 수
있다(87다카2316. 존재하지 않는 정도의 흠이 있으면 무효의 소로만 다툴 수 있다는 제한이 풀린다는 법리는 2003다20060·2003다9636에도 있다). -/
def FreeOfNullitySuit (w : World) : Prop := w.form = some .indirect ∧ IssuanceNonexistent w

/-! ## 합병·분할의 무효를 주장하는 방법 -/

/-- 등기한 합병·분할의 무효는 소만으로 주장할 수 있어 다른 소송의 항변으로는 주장할 수 없다: 제529조 제1항("소만으로"),
제530조의11 제1항(분할·분할합병에 준용), 제234조(등기로 효력이 생긴다). 합병등기 뒤에 합병결의 무효확인만을 독립한 소로 구할 수
없다는 92누14908도 같은 취지다. 회생계획에 따른 것에는 제529조가 적용되지 않아(채무자회생법 제271조·제272조) 당사회사의 계약으로
한 것만 본다. 조문에는 예외가 없어 그대로 옮겼다. 신주발행처럼(`graveDefect`) 존재하지 않는 정도의 흠이 있으면 달리 볼지는
확인한 판결이 없어 반영하지 않았으므로, 그런 흠을 다툰 쟁점에는 쓰지 않는다. -/
def ReorgImproperForm (w : World) : Prop :=
  ReorgAct w ∧ w.byContract = some true ∧ w.form = some .indirect ∧ w.registered = some true

/-! ## 주식 양도계약의 해제 -/

/-- 양도인이 이행지체로 양도계약을 해제했다: 민법 제544조, 제543조 제1항. 양도인은 자기 의무(주식의 양도)를 이미 이행했다
(`HoldsShares`에서 본다). [법리: rescission] 약정해제권을 두었어도 법정해제권에 영향이 없고, 최고에 기간을 밝히지 않아도 상당한
기간이 지나면 해제권이 생긴다(89다카14110, 94다35930). "상당한 기간"은 계약이 스스로 불이행을 바로잡을 기간으로 정한 날수로만
읽는다. 그런 정함이 없는 계약에서는 이 규칙이 서지 않는다. -/
def Rescinded (w : World) : Prop :=
  ∃ p m k r, w.priceDueOn = some p ∧ w.demandOn = some m ∧ w.cureDays = some k ∧ w.rescindedOn = some r ∧
    p < m ∧ dayNum m + k < dayNum r ∧ w.priceUnpaid = some true

/-- 해제 전에 다시 양수한 사람이 있어도 양도인에게 맞설 수 없다. [법리: rescission_third_party] 민법 제548조 제1항 단서의 제3자는
해제 전에 완전한 권리를 취득한 사람이고(2002다33502), 주권발행 전 주식에서는 확정일자 있는 통지·승낙을 갖추어야 한다(2009다88631).
그것은 보호를 주장하는 쪽이 보일 사정이므로 인정할 증거가 없으면 보호되지 않는 것으로 본다(해석). -/
def NoProtectedBuyer (w : World) : Prop := w.resold = some false ∨ w.resalePerfected = some false

/-- 양도인이 다시 주주다. [법리: rescission_returns] 회사 성립 뒤 6월이 지난 주권발행 전 주식의 양도계약이 해제되면 이전된 주식은
당연히 양도인에게 돌아온다(2002다29411). `HoldsShares`는 해제 전에 양도로 양수인이 주주가 되었다는 것만 말하고, 해제 뒤의 귀속은
이 정의가 말한다. -/
def ReturnsToTransferor (w : World) : Prop :=
  w.certIssued = some false ∧ HoldsShares w ∧ Rescinded w ∧ NoProtectedBuyer w

/-! ## 일반 정리 -/

/-- 대항요건을 갖춘 날은 통지가 처음 도달한 날보다 이르지 않다. -/
def NoticeCoherent (w : World) : Prop := ∀ a n, w.perfectedOn = some a → w.noticeArrivedOn = some n → n ≤ a

/-- 어긋나지 않는 사실에서는 가압류·압류가 미친다는 것과 양수인이 앞선다는 것이 함께 서지 않는다. -/
theorem not_prior_of_attachment (w : World) (hc : NoticeCoherent w) (h : AttachmentReaches w) : ¬ Prior w := by
  obtain ⟨_, hr, _, _, b, n, hb, hn, hlt⟩ := h
  rintro ⟨_, a, ha, ⟨h', _⟩ | ⟨b', hb', hab⟩⟩
  · rw [hr] at h'; cases h'
  · rw [hb] at hb'; cases hb'
    exact absurd (Nat.lt_of_le_of_lt (hc a n ha hn) hab) (Nat.not_lt.mpr (Nat.le_of_lt hlt))

/-- 존재하지 않는 발행을 흠이 극히 중대한 것으로 적은 세계에서는, 무효의 소로만 다툴 수 있다는 결론과 함께 서지 않는다. -/
theorem not_improper_of_free (w : World) (hg : IssuanceNonexistent w → w.graveDefect) (h : FreeOfNullitySuit w) :
    ¬ ImproperForm w := fun h' => h'.2.2.2 (hg h.2)

/-- 양수인이 주주이면 그들만 모인 총회라도 이 사유로는 부존재가 아니다. -/
theorem not_free_of_holds (w : World) (h : HoldsShares w) : ¬ FreeOfNullitySuit w := fun h' => h'.2.2.1.2 h


/-- 법률 제3724호 시행 전에 양도하고 주권도 시행 전에 다른 사람에게 발행되었으면 6월 경과 단서가 없다(87다카2316).
양수인이 뒤에 주권을 교부받으면 새 양도(`certIssued = some true`)로 적는다. -/
theorem not_transferOk_of_era (w : World) {t : Date} (hc : w.certIssued = some false) (he : w.era = some .issuedBefore)
    (ht : w.transferOn = some t) (h : t < 19840901) : ¬ TransferOk w := by
  rintro (⟨_, ⟨t', ht', h'⟩ | h' | h', _⟩ | ⟨h', _⟩)
  · rw [ht] at ht'; cases ht'; exact absurd h (Nat.not_lt.mpr h')
  · rw [he] at h'; cases h'
  · rw [he] at h'; cases h'
  · rw [hc] at h'; cases h'

/-- 채무를 전혀 승계하지 않는다는 정함은 2016. 3. 2. 전 분할에서 연대책임을 배제하지 못한다. -/
theorem not_limited_of_nothing (w : World) {s : Date} (hr : w.route = some .resolution) (h : w.clause = some .nothing)
    (hs : w.splitOn = some s) (hlt : s < 20160302) : ¬ Limited w := by
  have hv : ¬ ClauseValid w := by
    rintro (h' | ⟨h', _⟩ | ⟨_, _, s', hs', h'⟩)
    · rw [h] at h'; cases h'
    · rw [h] at h'; cases h'
    · rw [hs] at hs'; cases hs'; exact absurd hlt (Nat.not_lt.mpr h')
  rintro (h' | h' | ⟨h', _⟩)
  · exact hv h'.2.1
  · exact hv h'.2.1
  · rw [hr] at h'; cases h'

theorem not_standing_of_former (w : World) (h : w.plaintiff = some .formerShareholder)
    (hr : w.onRegister = some false) : ¬ Standing w := by
  simp [Standing, h, hr]

theorem not_standing_of_outsider (w : World) (h : w.plaintiff = some .outsider) : ¬ Standing w := by
  simp [Standing, h]

theorem not_infringes_of_proRata (w : World) (h : w.offeredProRata = some true) : ¬ InfringesPreemption w := by
  simp [InfringesPreemption, ThirdParty, h]

/-- 책임 제한이 적혀 있지 않으면 어느 길로도 연대책임이 배제되지 않는다(2009다95769). -/
theorem not_limited_of_absent (w : World) (h : w.clause = some .absent) : ¬ Limited w := by
  simp [Limited, LimitedByNotice, LimitedNoSurprise, LimitedByPlan, ClauseValid, h]

/-- 회생계획의 책임 제한은 동의하지 않은 공익채권자에게 미치지 않는다. -/
theorem not_limited_of_public (w : World) (hr : w.route = some .rehabPlan) (hp : w.claimPublic = some true)
    (hc : w.publicConsent = some false) : ¬ Limited w := by
  simp [Limited, LimitedByNotice, LimitedNoSurprise, LimitedByPlan, hr, hp, hc]

theorem liable_of_not_limited (w : World) (r : Side) (hr : w.respondent = some r) (hp : PreSplit w)
    (hl : ¬ Limited w) : SplitLiable w := ⟨hp, r, hr, Or.inr hl⟩

/-- 연대책임이 배제되면 그 채무를 맡은 다른 회사만 책임진다. -/
theorem not_liable_of_limited (w : World) (r s : Side) (hr : w.respondent = some r) (ha : w.assignedTo = some s)
    (hne : s ≠ r) (hl : Limited w) : ¬ SplitLiable w := by
  rintro ⟨_, r', hr', h | h⟩
  · rw [hr] at hr'; rw [ha] at h; cases hr'; exact hne (Option.some.inj h)
  · exact h hl

/-- 기간 안과 기간 뒤는 함께 서지 않는다. -/
theorem not_in_and_past (d u : Date) (k : Nat) : ¬ (InPeriod d u k ∧ PastPeriod d u k) := by
  unfold InPeriod PastPeriod; omega

/-- 제소기간을 지킨 무효의 소는 늦은 소가 아니다. -/
theorem not_late_of_timely (w : World) (h : Timely w) : ¬ Late w := by
  rintro ⟨hf, _, a, f, ha, hfi, hp⟩
  rcases h with ⟨_, _, a', f', ha', hf', hi⟩ | ⟨hn, _⟩
  · rw [ha] at ha'; rw [hfi] at hf'; cases ha'; cases hf'
    exact not_in_and_past _ _ _ ⟨hi, hp⟩
  · rw [hf] at hn; cases hn

/-- 모델을 적을 때 쓰는 기본값. -/
def World.base : World where
  act := none
  form := none
  plaintiff := none
  actOn := none
  filedOn := none
  bondOn := none
  groundOn := none
  bondGroundOnly := none
  exercisedByController := none
  subscribed := none
  paid := none
  registered := none
  offeredProRata := none
  articlesBasis := False
  businessNeed := False
  otherBreach := False
  unfair := False
  gross := False
  ratioUnfair := False
  procFlaw := False
  discretion := False
  objected := none
  respondent := none
  debtOn := none
  splitOn := none
  debtBefore := none
  route := none
  clause := none
  assignedTo := none
  publicNotice := none
  individualNotice := none
  onBooks := none
  knownToRep := none
  knownCreditor := False
  noSurprise := False
  designatedOk := False
  claimPublic := none
  publicConsent := none
  finalJudgmentOn := none
  prescStart := none
  prescYears := none
  suitOn := none
  interrupted := none
  baseOn := none
  transferOn := none
  transferMade := none
  certIssued := none
  delivered := none
  sixPassed := none
  noCertThrough := none
  sixPassedLater := none
  onRegister := none
  refused := none
  refusalUnjust := False
  perfectedOn := none
  rivalOn := none
  rivalPerfected := none
  graveDefect := False
  counterparty := none
  splitMerger := none
  basisOn := none
  basisBefore := none
  era := none
  perfected := none
  rivalIsTransferee := none
  rivalRegisteredFirst := none

/-! ## 날짜 경계와 반례 -/

-- 6월의 말일: 보통 날, 월말(다음 달 1일이 기산일), 해당일이 없는 달, 윤년, 해를 넘김.
example : periodEnd 20191021 6 = 20200421 := by decide
example : periodEnd 20190228 6 = 20190831 := by decide
example : periodEnd 20190831 6 = 20200229 := by decide
example : periodEnd 20180830 6 = 20190228 := by decide
example : periodEnd 20190630 6 = 20191231 := by decide
example : periodEnd 20050817 120 = 20150817 := by decide
-- 말일 당일은 기간 안이고, 다음 날부터 10일은 어느 쪽도 아니며, 11일째부터 기간이 지났다.
example : InPeriod 20191021 20200421 6 ∧ ¬ PastPeriod 20191021 20200421 6 := by decide
example : ¬ InPeriod 20191021 20200422 6 ∧ ¬ PastPeriod 20191021 20200422 6 := by decide
example : ¬ PastPeriod 20191021 20200501 6 ∧ PastPeriod 20191021 20200502 6 := by decide
-- 발행 전의 날은 기간 안이 아니다.
example : ¬ InPeriod 20191021 20191020 6 := by decide

/-- 6월의 말일 당일 양도는 아직 6월이 경과한 뒤의 양도가 아니고, 다음 날부터 그렇다. -/
example : ¬ AfterSix { World.base with baseOn := some 20200110, transferOn := some 20200710 } := by
  rintro (h | ⟨b, t, hb, ht, h⟩)
  · cases h
  · cases hb; cases ht; exact absurd h (by decide)
example : AfterSix { World.base with baseOn := some 20200110, transferOn := some 20200711 } :=
  Or.inr ⟨_, _, rfl, rfl, by decide⟩

/-- 2001. 7. 24. 전의 발행은 경영상 목적이 없다는 것만으로는 침해가 아니다. -/
example : ¬ InfringesPreemption { World.base with
    act := some .shares, offeredProRata := some false, articlesBasis := True, actOn := some 20010723 } := by
  rintro ⟨_, h | ⟨_, _, a, ha, h⟩ | ⟨_, h, _⟩⟩
  · exact h trivial
  · cases ha; exact absurd h (by decide)
  · cases h
example : InfringesPreemption { World.base with
    act := some .shares, offeredProRata := some false, articlesBasis := True, actOn := some 20010724 } :=
  ⟨rfl, Or.inr (Or.inl ⟨id, Or.inl rfl, _, rfl, by decide⟩)⟩

/-- 승계하기로 정한 채무만 부담한다는 조항은 2016. 3. 2. 분할부터 그것만으로 유효하다. -/
example : ¬ ClauseValid { World.base with clause := some .designated, splitOn := some 20160301 } := by
  rintro (h | ⟨_, ⟨s, hs, h⟩ | h⟩ | ⟨h, _⟩)
  · cases h
  · cases hs; exact absurd h (by decide)
  · exact h
  · cases h
example : ClauseValid { World.base with clause := some .designated, splitOn := some 20160302 } :=
  Or.inr (Or.inl ⟨rfl, Or.inl ⟨_, rfl, by decide⟩⟩)

/-- 알고 있는 채권자가 아니면 공고만으로 책임 제한이 선다. -/
example : Limited { World.base with
    route := some .resolution, clause := some .contributed, publicNotice := some true } := by
  refine Or.inl ⟨rfl, Or.inl rfl, rfl, ?_⟩
  simp [Known, World.base]

/-- 감사는 1984. 9. 1. 뒤에 낸 소부터 원고가 된다. 발행이 그 전이어도 같다. -/
example : ¬ Standing { World.base with act := some .shares, plaintiff := some .auditor, filedOn := some 19840831 } := by
  simp [Standing, World.base, ReorgSuit, ReorgAct]
example : Standing { World.base with
    act := some .shares, plaintiff := some .auditor, actOn := some 19840801, filedOn := some 19840901 } :=
  ⟨Or.inl (Or.inl rfl), Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, _, rfl, by decide⟩))))⟩

/-- 재량기각 사유가 있으면 신주발행도 무효로 하지 않는다(제430조, 제189조). -/
example : ¬ Void { World.base with act := some .shares, unfair := True, gross := True, discretion := True } := by
  simp [Void, World.base, ReorgSuit, ReorgAct]

/-- 회생계획에 따른 분할에는 주주의 무효의 소가 없다. -/
example : ¬ Standing { World.base with
    act := some .split, route := some .rehabPlan, plaintiff := some .shareholder } := by
  simp [Standing, World.base, ReorgSuit, ReorgAct, IssuanceAct]

/-- 책임이 제한되면 다른 받는 회사가 맡은 채무로는 책임지지 않는다. -/
example : ¬ SplitLiable { World.base with
    debtBefore := some true, respondent := some .recipient, assignedTo := some .otherRecipient,
    route := some .resolution, clause := some .contributed, publicNotice := some true } := by
  refine not_liable_of_limited _ .recipient .otherRecipient rfl rfl (by decide) (Or.inl ⟨rfl, Or.inl rfl, rfl, ?_⟩)
  simp [Known, World.base]

/-- 압류가 먼저 송달되었으면 앞서지 않는다. -/
example : ¬ Prior { World.base with
    certIssued := some false, perfectedOn := some 20200102, rivalOn := some 20200101, rivalIsTransferee := some false } := by
  rintro ⟨_, a, ha, ⟨h, _⟩ | ⟨b, hb, h⟩⟩
  · cases h
  · cases ha; cases hb; exact absurd h (by decide)

/-- 1984. 9. 1. 전의 양도는 6월이 지난 뒤였다는 것만으로는 회사에 효력이 없다. -/
example : ¬ TransferOk { World.base with
    certIssued := some false, baseOn := some 19720307, transferOn := some 19730830 } := by
  rintro (⟨_, ⟨t, ht, h⟩ | h | h, _⟩ | ⟨h, _⟩)
  · cases ht; exact absurd h (by decide)
  all_goals cases h

/-- 대주주가 양수해 행사한 신주도 경영상 목적이 없으면 신주인수권을 침해한다. -/
example : InfringesPreemption { World.base with
    act := some .exercise, exercisedByController := some true, bondOn := some 20160630,
    offeredProRata := some false, articlesBasis := True } :=
  ⟨rfl, Or.inr (Or.inr ⟨id, rfl, rfl, _, rfl, by decide⟩)⟩

/-- 아무 사실도 없는 세계에서는 어느 쪽 기간 결론도 서지 않는다. -/
example : ¬ Timely World.base ∧ ¬ Late World.base ∧ ¬ GroundBarred World.base := by
  simp [Timely, Late, GroundBarred, GroundLate, GroundMisplaced, World.base]

/-- 양도통지가 가압류 송달보다 먼저 도달했으면 이 규칙으로 가압류가 미친다고 하지 않는다. -/
example : ¬ AttachmentReaches { World.base with
    certIssued := some false, rivalIsTransferee := some false, attachedWhole := some true, boughtFromAttached := some true,
    rivalOn := some 20170523, noticeArrivedOn := some 20170522 } := by
  rintro ⟨_, _, _, _, b, n, hb, hn, h⟩
  cases hb; cases hn; exact absurd h (by decide)

/-- 목적물의 범위를 일부로 제한했으면 전부에 미친다고 하지 않는다. -/
example (w : World) (h : w.attachedWhole = some false) : ¬ AttachmentReaches w := by
  rintro ⟨_, _, h', _⟩; rw [h] at h'; cases h'

/-- 등기 전의 합병·분할에는 소로만 주장할 수 있다는 제한을 말하지 않는다. 회생계획에 따른 것도 같다. -/
example (w : World) (h : w.registered = some false ∨ w.byContract = some false) : ¬ ReorgImproperForm w := by
  rintro ⟨_, hb, _, hr⟩; rcases h with h | h
  · rw [h] at hr; cases hr
  · rw [h] at hb; cases hb

/-- 무효의 소를 낸 경우에는 방법이 잘못되었다고 하지 않는다. -/
example (w : World) (h : w.form = some .nullity) : ¬ ReorgImproperForm w ∧ ¬ ImproperForm w := by
  constructor
  · rintro ⟨_, _, h', _⟩; rw [h] at h'; cases h'
  · rintro ⟨_, h', _⟩; rw [h] at h'; cases h'

/-- 청구한 날부터 계약이 정한 7일이 되는 날의 해제는 아직 서지 않고, 다음 날부터 선다. -/
example : ¬ Rescinded { World.base with
    priceDueOn := some 20160922, demandOn := some 20161011, cureDays := some 7,
    rescindedOn := some 20161018, priceUnpaid := some true } := by
  rintro ⟨p, m, k, r, hp, hm, hk, hr, _, h, _⟩
  cases hp; cases hm; cases hk; cases hr; exact absurd h (by decide)
example : Rescinded { World.base with
    priceDueOn := some 20160922, demandOn := some 20161011, cureDays := some 7,
    rescindedOn := some 20161019, priceUnpaid := some true } :=
  ⟨_, _, _, _, rfl, rfl, rfl, rfl, by decide, by decide, rfl⟩

/-- 재양수인이 확정일자 있는 통지·승낙을 갖추었으면 주식이 돌아온다고 하지 않는다. -/
example (w : World) (h1 : w.resold = some true) (h2 : w.resalePerfected = some true) : ¬ ReturnsToTransferor w := by
  rintro ⟨_, _, _, h | h⟩
  · rw [h1] at h; cases h
  · rw [h2] at h; cases h

/-- 아무 사실도 없는 세계에서는 더한 결론이 서지 않는다. -/
example : ¬ AttachmentReaches World.base ∧ ¬ FreeOfNullitySuit World.base ∧ ¬ ReorgImproperForm World.base ∧
    ¬ ReturnsToTransferor World.base := by
  simp [AttachmentReaches, FreeOfNullitySuit, ReorgImproperForm, ReturnsToTransferor, World.base]
example : ¬ RegistrationDue World.base ∧ ¬ AcquiresNewShares World.base ∧ ¬ NotAllRegisteredMet World.base := by
  simp [RegistrationDue, AcquiresNewShares, NotAllRegisteredMet, World.base]

/-- 통정허위표시이면 명의개서를 청구할 수 있다고 하지 않는다. -/
example (w : World) (h : w.sham) : ¬ RegistrationDue w := fun h' => h'.2.2 h

/-- 명부에 없는 실질상의 주주가 대금을 냈다는 것만으로는 이 규칙으로 신주를 취득하지 않는다. -/
example (w : World) (h : w.onRegister = some false) : ¬ AcquiresNewShares w := by
  rintro ⟨_, h', _⟩; rw [h] at h'; cases h'

/-- 명부상 주주가 모두 모였으면 서지 않는다. -/
example (w : World) (r : List String) (h1 : w.registerNames = some r) (h2 : w.metBy = some r) : ¬ NotAllRegisteredMet w := by
  rintro ⟨r', m, x, h3, h4, hx, hn⟩
  rw [h1] at h3; rw [h2] at h4; cases h3; cases h4; exact hn hx

end VJK.Civil.CorpNullity
