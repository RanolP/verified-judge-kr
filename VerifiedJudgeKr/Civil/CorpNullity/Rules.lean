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
  /-- 주식을 모두 넘겨 더 이상 주주가 아닌 사람. -/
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
  /-- 분할로 설립되거나 분할합병으로 출자를 받은 회사. -/
  | recipient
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
  /-- 책임 제한이 적혀 있지 않다. -/
  | absent
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  -- 무효의 소
  act : Option Act
  form : Option Form
  plaintiff : Option Party
  /-- 신주·사채를 발행한 날, 합병·분할은 등기한 날. 전환권·신주인수권 행사로 낸 신주는 그 신주의 발행일. -/
  actOn : Option Date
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
  /-- [평가] 2016. 3. 2. 전 분할에서 `designated` 조항이 "출자한 재산에 관한 채무"만 부담한다는 정함에 해당한다. -/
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
  /-- 시효가 중단·정지된 일이 있다. -/
  interrupted : Option Bool
  -- 주식 양도
  /-- 회사 성립일 또는 신주의 납입기일. -/
  baseOn : Option Date
  transferOn : Option Date
  /-- 주식 양도의 합의가 있었다. -/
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
  /-- 확정일자 있는 증서로 한 양도통지가 도달하거나 승낙을 받은 날. -/
  perfectedOn : Option Date
  /-- 경합하는 양수인이 확정일자 있는 통지·승낙을 갖춘 날, 압류채권자는 압류명령이 회사에 송달된 날. -/
  rivalOn : Option Date
  /-- 경합하는 양수인이 확정일자 있는 통지·승낙을 갖추었다. -/
  rivalPerfected : Option Bool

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
([법리] 2000다37326, 2015다202919). -/
def IssuanceAct (w : World) : Prop :=
  w.act = some .shares ∨ w.act = some .bond ∨ w.act = some .exercise

/-- 합병·분할이다(제529조, 분할은 제530조의11 제1항이 준용). -/
def ReorgAct (w : World) : Prop := w.act = some .merger ∨ w.act = some .split

/-- 무효의 소를 발행일·등기일부터 6월 안에 냈다. 발행부존재 확인의 소에는 기간 제한이 없다([법리] 2003다9636, 87다카2316).
전환권·신주인수권 행사로 낸 신주는 그 신주의 발행일부터 센다([법리] 2021다201054). -/
def Timely (w : World) : Prop :=
  (w.form = some .nullity ∧ (IssuanceAct w ∨ ReorgAct w) ∧
    ∃ a f, w.actOn = some a ∧ w.filedOn = some f ∧ InPeriod a f 6) ∨
  (w.form = some .nonexistence ∧ IssuanceAct w)

/-- 무효의 소를 6월이 지난 뒤에 냈다. -/
def Late (w : World) : Prop :=
  w.form = some .nullity ∧ (IssuanceAct w ∨ ReorgAct w) ∧
    ∃ a f, w.actOn = some a ∧ w.filedOn = some f ∧ PastPeriod a f 6

/-- 회사가 알고 있는 채권자다. [법리] 장부 등으로 성명과 주소가 회사에 알려진 사람과 대표이사 개인이 아는
채권자가 든다(2011다38516). -/
def Known (w : World) : Prop := w.onBooks = some true ∨ w.knownToRep = some true ∨ w.knownCreditor

/-- 합병·분할합병을 승인하지 않은 채권자다. 이의기간 안에 이의를 냈거나, 따로 최고받아야 하는데 받지 못해
승인한 것으로 볼 수 없다(제527조의5 제3항, 제232조 제2항. 뒤의 갈래는 조문 구조에서 읽은 것이다). -/
def NotApproved (w : World) : Prop :=
  w.objected = some true ∨ (Known w ∧ w.individualNotice = some false)

/-- 원고적격. 신주발행은 주주·이사·감사(감사는 1984. 9. 1. 시행 법률 제3724호부터), 합병·분할은 청산인·파산관재인·승인하지
않은 채권자를 더한다. [법리] 주식 양수인은 사실심 변론종결 전에 명의개서를 마쳐야 회사에 대항한다(2000다42786). -/
def Standing (w : World) : Prop :=
  (IssuanceAct w ∨ ReorgAct w) ∧
  (w.plaintiff = some .shareholder ∨ (w.plaintiff = some .transferee ∧ w.onRegister = some true) ∨
   w.plaintiff = some .director ∨
   (w.plaintiff = some .auditor ∧ ∃ a, w.actOn = some a ∧ 19840901 ≤ a) ∨
   (ReorgAct w ∧ (w.plaintiff = some .liquidator ∨ w.plaintiff = some .bankruptcyTrustee ∨
     (w.plaintiff = some .creditor ∧ NotApproved w))))

/-! ## 주장할 수 없는 무효사유와 다투는 방법 -/

/-- [법리] 6월이 지난 뒤에 새로 주장한 무효사유다(2000다37326, 2010다49380). 발행일이 없으면 소를 낸 날부터 센다.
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
  IssuanceAct w ∧ w.form = some .indirect ∧ HasSubstance w

/-- 발행부존재 확인 청구는 발행의 실체가 있으면 이유 없다([법리] 2003다9636). -/
def ExistenceShown (w : World) : Prop :=
  IssuanceAct w ∧ w.form = some .nonexistence ∧ HasSubstance w

/-! ## 신주인수권 침해와 무효: 제418조, 제513조 제3항, 제516조의2 제4항 -/

/-- 제3자배정이다. [법리] 주주들에게 가진 주식 수에 따라 먼저 인수할 기회를 주었는지로 정한다. 실권한 신주를
제3자에게 처분해도 주주배정이다(2010다49380). -/
def ThirdParty (w : World) : Prop := w.offeredProRata = some false

/-- 주주의 신주인수권을 침해했다. 2001. 7. 24. 시행 법률 제6488호부터는 정관의 근거에 더해 경영상 목적이 필요하다.
그 전 발행은 정관의 근거만 본다(부칙 제3항 단서: 종전 규정으로 생긴 효력은 그대로다). -/
def InfringesPreemption (w : World) : Prop :=
  ThirdParty w ∧
    (¬ w.articlesBasis ∨ (¬ w.businessNeed ∧ ∃ a, w.actOn = some a ∧ 20010724 ≤ a))

/-- 무효다. 발행은 법령·정관 위반이나 현저한 불공정이 있고 그것이 묵과할 수 없는 정도여야 한다
([법리] 2008다65860, 2008다50776). 합병·분할은 현저하게 불공정한 비율([법리] 2007다64136)이나 절차의 흠이 있고
제189조의 재량기각 사유가 없어야 한다(제240조, 제530조 제2항, 제530조의11 제1항). -/
def Void (w : World) : Prop :=
  (IssuanceAct w ∧ (InfringesPreemption w ∨ w.otherBreach ∨ w.unfair) ∧ w.gross) ∨
  (ReorgAct w ∧ (w.ratioUnfair ∨ w.procFlaw) ∧ ¬ w.discretion)

/-! ## 분할 당사회사의 책임: 제530조의9, 제530조의11 제2항, 제527조의5 -/

/-- 분할 전에 성립한 채무다. 분할은 등기로 효력이 생긴다(제530조의11 제1항, 제234조). -/
def PreSplit (w : World) : Prop :=
  w.debtBefore = some true ∨ ∃ d s, w.debtOn = some d ∧ w.splitOn = some s ∧ d < s

/-- 책임 제한 조항이 법이 허용하는 것이다. 2016. 3. 2. 시행 법률 제13523호 전에는 "출자한 재산에 관한 채무"만
부담한다고 정할 수 있었고, 그 뒤에는 승계하기로 정한 채무만 부담한다고 정할 수 있다. -/
def ClauseValid (w : World) : Prop :=
  w.clause = some .contributed ∨
  (w.clause = some .designated ∧ ((∃ s, w.splitOn = some s ∧ 20160302 ≤ s) ∨ w.designatedOk))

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
  w.route = some .rehabPlan ∧ (w.clause = some .contributed ∨ w.clause = some .designated) ∧
    (w.claimPublic = some false ∨ w.publicConsent = some true)

/-- 연대책임이 배제되었다(제530조의9 제2항·제3항). -/
def Limited (w : World) : Prop := LimitedByNotice w ∨ LimitedNoSurprise w ∨ LimitedByPlan w

/-- 상대방 회사가 분할 전 채무를 갚을 책임을 진다. 그 채무를 부담하기로 된 회사이거나, 연대책임이 배제되지 않았다. -/
def SplitLiable (w : World) : Prop :=
  PreSplit w ∧ ∃ r, w.respondent = some r ∧ (w.assignedTo = some r ∨ ¬ Limited w)

/-! ## 연대채무의 소멸시효: 민법 제165조, 제178조 -/

/-- 시효가 `s`부터 `p`년 동안 진행한다. [법리] 받는 회사의 연대채무는 분할 전 회사의 채무와 시효의 기산점·기간이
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

/-- 6월이 경과한 뒤의 양도다. -/
def AfterSix (w : World) : Prop :=
  w.sixPassed = some true ∨
  ∃ b t, w.baseOn = some b ∧ w.transferOn = some t ∧ dayNum (periodEnd b 6) < dayNum t

/-- [법리] 6월 전의 양도라도 6월이 지나도록 주권이 발행되지 않았으면 흠이 치유된다(2000두1850). -/
def Cured (w : World) : Prop :=
  w.sixPassedLater = some true ∨
  ∃ b u, w.baseOn = some b ∧ w.noCertThrough = some u ∧ dayNum (periodEnd b 6) < dayNum u

/-- 주식 양도가 제335조 제3항·제336조의 제한에 걸리지 않는다. 6월 경과 단서는 1984. 9. 1. 시행 법률 제3724호가
두었고 부칙 제6조가 그 전의 양도에도 적용했다. 이사회 승인(제335조 제2항)은 따로 보지 않는다. -/
def TransferOk (w : World) : Prop :=
  (w.certIssued = some false ∧ (AfterSix w ∨ Cured w)) ∨ (w.certIssued = some true ∧ w.delivered = some true)

/-- 양수인이 주주다. [법리] 주권발행 전 주식은 의사표시만으로 양도되고, 명의개서는 대항요건일 뿐 양도의 효력
요건이 아니다(99다67529, 2017다221501). 주권발행 전 양수인은 양수 사실을 증명해 혼자 명의개서를 청구할 수 있다. -/
def HoldsShares (w : World) : Prop := w.transferMade = some true ∧ TransferOk w

/-! ## 명의개서와 경합: 제337조 제1항 -/

/-- 회사에 대하여 주주권을 행사할 수 있다. [법리] 적법한 주주명부에 적힌 사람만 할 수 있고, 명의개서 청구가 부당하게
거절되거나 미루어졌으면 다르다(2015다248342 전원합의체. 회사가 명부 밖의 양수인을 스스로 인정할 수 있다던
종전 법리는 폐기되었다). -/
def MayExercise (w : World) : Prop :=
  w.onRegister = some true ∨ (w.refused = some true ∧ w.refusalUnjust)

/-- [법리] 경합하는 양수인·압류채권자보다 앞선다: 확정일자 있는 통지·승낙을 먼저 갖추었다(94다36421, 2009다88631,
2017다221501). 같은 날이면 앞뒤를 말하지 않는다. -/
def Prior (w : World) : Prop :=
  ∃ a, w.perfectedOn = some a ∧ (w.rivalPerfected = some false ∨ ∃ b, w.rivalOn = some b ∧ a < b)

/-- 경합하는 사람이 앞선다. -/
def Loses (w : World) : Prop := ∃ a b, w.perfectedOn = some a ∧ w.rivalOn = some b ∧ b < a

/-! ## 일반 정리 -/

theorem not_standing_of_former (w : World) (h : w.plaintiff = some .formerShareholder) : ¬ Standing w := by
  simp [Standing, h]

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

/-- 양도 당시 주권이 없고 6월 뒤에도 나중에도 요건을 채우지 못하면 제한에 걸린다. -/
theorem not_transferOk (w : World) (hc : w.certIssued = some false) (h1 : ¬ AfterSix w) (h2 : ¬ Cured w) :
    ¬ TransferOk w := by
  simp [TransferOk, hc, h1, h2]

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
    offeredProRata := some false, articlesBasis := True, actOn := some 20010723 } := by
  rintro ⟨_, h | ⟨_, a, ha, h⟩⟩
  · exact h trivial
  · cases ha; exact absurd h (by decide)
example : InfringesPreemption { World.base with
    offeredProRata := some false, articlesBasis := True, actOn := some 20010724 } :=
  ⟨rfl, Or.inr ⟨id, _, rfl, by decide⟩⟩

/-- 승계하기로 정한 채무만 부담한다는 조항은 2016. 3. 2. 분할부터 그것만으로 유효하다. -/
example : ¬ ClauseValid { World.base with clause := some .designated, splitOn := some 20160301 } := by
  rintro (h | ⟨_, ⟨s, hs, h⟩ | h⟩)
  · cases h
  · cases hs; exact absurd h (by decide)
  · exact h
example : ClauseValid { World.base with clause := some .designated, splitOn := some 20160302 } :=
  Or.inr ⟨rfl, Or.inl ⟨_, rfl, by decide⟩⟩

/-- 알고 있는 채권자가 아니면 공고만으로 책임 제한이 선다. -/
example : Limited { World.base with
    route := some .resolution, clause := some .contributed, publicNotice := some true } := by
  refine Or.inl ⟨rfl, Or.inl rfl, rfl, ?_⟩
  simp [Known, World.base]

/-- 감사의 제소는 1984. 9. 1. 뒤의 발행부터다. -/
example : ¬ Standing { World.base with
    act := some .shares, plaintiff := some .auditor, actOn := some 19840831 } := by
  simp [Standing, World.base, ReorgAct]

/-- 아무 사실도 없는 세계에서는 어느 쪽 기간 결론도 서지 않는다. -/
example : ¬ Timely World.base ∧ ¬ Late World.base ∧ ¬ GroundBarred World.base := by
  simp [Timely, Late, GroundBarred, GroundLate, GroundMisplaced, World.base]

end VJK.Civil.CorpNullity
