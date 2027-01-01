import VerifiedJudgeKr.Basic

/-!
# 디자인 신규성·무효: 디자인보호법 제33조·제36조·제46조·제121조·제122조·제151조·제166조 (명제 규칙)

옛 의장법의 대응 조문(제5조, 제7조→제8조, 제16조, 제68조, 제69조)을 함께 다룬다. 조문 원문은 싣지 않는다.
버전과 부칙, 확인하지 못한 것은 `docs/design33/versions.md`에 있다.

1. **원자 사실**: `World`의 값 필드. 판결문의 인정사실이 직접 말하는 것(출원일, 공지일, 납품, 서류 제출 등).
2. **평가적 원시 술어**: `World`의 `Prop` 필드. 유사 여부, 용이창작 등. `Assessments`에만 쓴다.
   그 쟁점에서 다툰 평가를 전제로 받아 결론을 내면 순환이므로 미증명으로 둔다(`docs/design33/README.md`).
3. **규칙**: 이 파일의 `def`. 판례에서 온 것은 `[법리]`로 표시하고 출처를 `docs/design33/rules.json`에 적는다.

판결 파일은 `∀ w, Findings w → …` 꼴로 증명하므로, 판결이 말하지 않은 필드는 어떤 값이든 될 수 있고 그 필드에 기대는
결론은 나오지 않는다. `World.base` 하나만 놓고 부정문이 참인 것은 판결에 관한 결론이 아니다. 예외가 아예 거론되지 않은 판결은
`priority`·`graceInvoked`·`earlierStatus`가 `none`이라는 것을 "판결문 전체에 표기 없음"으로 적어야 쓸 수 있다.

## 다루는 범위
* 1974. 1. 1. 전의 출원은 옛 조문을 보지 못해 국내 공지·간행물을 빼고는 규칙이 서지 않는다(`Covered`).
* 확대된 선출원(제33조 제3항), 관련·유사디자인(제35조), 등록받을 수 없는 디자인(제34조), 침해·손해배상은 다루지 않는다.
-/

namespace VJK.Design

/-! ## 어휘 -/

/-- 선행디자인이 드러난 방식(제33조 제1항 제1호·제2호). -/
inductive Channel
  /-- 공지되었거나 공연히 실시되었다. -/
  | known
  /-- 간행물에 실렸다. -/
  | printed
  /-- 전기통신회선(인터넷 등)에 올랐다. -/
  | online
  deriving Repr, DecidableEq

inductive Place
  | domestic
  | foreign
  deriving Repr, DecidableEq

/-- 먼저 한 출원이 그 뒤 어떻게 되었는지(사실). -/
inductive EarlierStatus
  /-- 등록되었다(무효로 되지 않았다). -/
  | registered
  /-- 출원이 무효로 되거나 취하되었다. -/
  | withdrawn
  /-- 출원이 포기되었다. -/
  | abandoned
  /-- 거절결정(거절사정)이나 거절 취지의 심결이 확정되었다. -/
  | refused
  /-- 같은 날 출원의 협의가 이루어지지 않아 거절이 확정되었다(제46조 제3항 단서). -/
  | refusedNoAgreement
  deriving Repr, DecidableEq

/-- 신규성 상실 예외의 취지를 출원 뒤에 주장한 단계(2014. 7. 1. 뒤의 제36조 제2항). -/
inductive LaterStage
  /-- 심사 단계: 거절이유통지에 대한 의견서(2017. 9. 22. 뒤 출원은 등록여부결정 통지 전까지). -/
  | examination
  /-- 일부심사등록 이의신청에 대한 답변서. -/
  | opposition
  /-- 무효심판청구에 대한 답변서. -/
  | invalidityAnswer
  deriving Repr, DecidableEq

/-- 용이창작 주장의 바탕(제33조 제2항). -/
inductive Basis
  /-- 공지·공용·간행물 디자인 또는 그 결합(제1호). -/
  | priorDesigns
  /-- 국내에서 널리 알려진 형상·모양·색채(제2호). -/
  | wellKnownDomestic
  /-- 국외에서만 널리 알려진 형상·모양·색채(제2호). -/
  | wellKnownForeign
  /-- 공지디자인과 국내에서 널리 알려진 형상 등을 합친 것(제1호와 제2호). -/
  | combined
  deriving Repr, DecidableEq

inductive ScopeKind
  /-- 권리자가 청구하는 적극적 심판. -/
  | positive
  /-- 상대방이 청구하는 소극적 심판. -/
  | negative
  deriving Repr, DecidableEq

/-- 앞선 확정 심결의 종류(일사부재리). -/
inductive PriorFinal
  /-- 무효심판·권리범위확인심판의 본안 심결. -/
  | merits
  /-- 각하 심결. -/
  | dismissed
  /-- 거절결정(사정) 불복 심판의 심결. -/
  | refusalAppeal
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 대상 디자인(출원·등록디자인) 하나, 선행디자인 하나, 심판·소송 하나를 담는다. -/
structure World where
  -- 대상 디자인
  /-- 대상 디자인의 출원일. -/
  filed : Option Date
  /-- 조약 우선권 주장의 기초가 된 첫 출원일. 우선권이 거론되지 않으면 `none`. -/
  priority : Option Date
  /-- [평가] 우선권 주장이 적법하다(제51조). -/
  priorityOk : Prop
  -- 선행디자인
  channel : Option Channel
  place : Option Place
  /-- 선행디자인이 드러난(공지·반포·게재된) 날. 월만 나오면 `none`. -/
  priorDate : Option Date
  /-- 법원이 날짜 대신 "출원 전"의 일(납품·발행·게재 등)이라고 인정했다. `some false`는 출원 전이 아니라고 인정한 것. -/
  priorBeforeFiling : Option Bool
  /-- 카탈로그를 제작했다(그 밖의 간행물에는 쓰지 않는다). -/
  catalogMade : Bool
  /-- 신문·잡지·공보처럼 공중에 내는 간행물에 실려 발행되었다. -/
  publiclyIssued : Bool
  /-- 누구나 볼 수 있는 웹페이지(쇼핑몰·블로그 등)에 게시되었다. -/
  openWebPosting : Bool
  /-- 물품을 동종업자에게 납품·판매했다. -/
  deliveredToTrade : Bool
  /-- 비밀로 유지하기로 하는 약정이나 조치가 있었는지. `some false`는 법원이 없었다고 인정했거나, 그런 증거가 없다고
  한 것이다(비밀이라는 점은 공지를 부인하는 쪽이 밝힌다. 81후74). -/
  secrecyArranged : Option Bool
  /-- [평가] 불특정 다수인이 인식할 수 있는 상태에 놓였다. -/
  openToPublic : Prop
  /-- [평가] 본 사람이 모두 비밀을 지킬 의무(신의칙상 의무 포함)를 지는 사람이다. -/
  confined : Prop
  /-- [평가] 그 매체·장소의 공개를 당시 조문이 센다(국외 공지는 2004. 10. 4., 전기통신회선은 2012. 9. 28. 전 출원의
  문언을 보지 못했다). -/
  oldChannelOk : Prop
  -- 대비
  /-- 법원이 같은 종류의 물품이고 그 형상·모양이 (다툼 없이) 동일하다고 인정했다. -/
  sameShape : Bool
  /-- [평가] 전체 심미감이 동일하거나 유사하다. -/
  similar : Prop
  /-- 대상 디자인이 이 선행디자인·선출원의 관련디자인(옛 유사디자인)으로 출원·등록되었다. 거론되지 않으면 `none`. -/
  relatedDesign : Option Bool
  -- 신규성 상실의 예외
  /-- 신규성 상실의 예외(신규성 의제)가 주장되었다. 판결문 전체에 표기가 없으면 `none`. -/
  graceInvoked : Option Bool
  /-- 선행디자인이 등록받을 권리를 가진 자의 것이다(스스로 공개했거나 그 디자인이 새어 나갔다). -/
  ownDesign : Option Bool
  /-- 의사에 반하여 공개되었다. -/
  againstWill : Option Bool
  /-- 권리자의 그 디자인이 처음 공지된 날. -/
  firstDisclosed : Option Date
  /-- 출원할 때 출원서에 예외 주장의 취지를 적었다(1990. 9. 1. 전에는 취지 서류를 함께 냈다). -/
  statedAtFiling : Option Bool
  /-- 증명서류를 출원일부터 30일 안에 냈다. -/
  proofIn30 : Option Bool
  /-- 출원 뒤의 단계에서 취지 서면과 증명서류를 냈다. -/
  statedLater : Option LaterStage
  /-- 예외 주장이 바로 이 선행디자인을 적어 이루어졌다. -/
  claimedThis : Option Bool
  /-- [평가] 예외를 주장한 디자인과 이 선행디자인이 동일하다(차이가 없거나 극히 미세하다). -/
  sameAsClaimed : Prop
  /-- 조약·법률에 따른 출원공개나 등록공고로 공개되었다(제36조 제1항 단서). -/
  officialPublication : Option Bool
  /-- [평가] 기간의 말일이 공휴일이어서 늘어난 기간 안에 출원했다. -/
  graceExtended : Prop
  /-- [평가] 의사에 반한 공개의 절차 면제가 당시 조문에 있다(2005. 7. 1.~2014. 6. 30. 출원 말고는 문언을 보지 못했다). -/
  againstWillExempt : Prop
  /-- [평가] 2005. 7. 1. 전 출원에서, 공개의 경위가 당시 조문이 정한 예외 사유에 든다(당시 사유의 문언을 보지 못했다). -/
  oldCauseOk : Prop
  -- 창작비용이성
  basis : Option Basis
  /-- [평가] 통상의 지식을 가진 사람이 그 바탕에서 쉽게 창작할 수 있다. -/
  easy : Prop
  /-- [평가] 우선권이 적법할 때, 널리 알려진 형상이 우선일 전에도 널리 알려져 있었다. -/
  wellKnownAtPriority : Prop
  /-- [평가] 1990. 9. 1. 전의 용이창작 조항이 그 바탕을 담는다(당시 문언을 보지 못했다). -/
  oldBasisOk : Prop
  -- 선출원
  /-- 인용된 다른 출원의 출원일. -/
  earlierFiled : Option Date
  /-- 그 출원의 결말. 판결문 전체에 표기가 없으면 `none`. -/
  earlierStatus : Option EarlierStatus
  /-- 그 출원이 무권리자의 출원인지. 판결문 전체에 표기가 없으면 `none`. -/
  earlierNonEntitled : Option Bool
  -- 권리자
  /-- [평가] 출원인이 그 디자인을 창작한 사람(공동창작자 포함)이다. 창작에 실질적으로 기여했는지를 따진다. -/
  filerCreated : Prop
  /-- 출원인이 창작자에게서 등록받을 권리를 승계했다. -/
  filerSucceeded : Option Bool
  /-- 출원서에 창작자가 사실과 다르게 적혔다. 무효사유의 어느 요건에도 들지 않는다. -/
  creatorMisstated : Bool
  -- 무효심판
  /-- 청구인이 등록디자인과 동일하거나 유사한 디자인의 물품을 제조·판매했거나 하고 있다(98후1358). -/
  sameTrade : Bool
  /-- 청구인이 권리자에게서 침해 경고·고소·소송 등 권리의 대항을 받았다. -/
  rightAsserted : Bool
  /-- 무효사유로 무권리자 출원(제121조 제1항 제1호 본문)을 내세운다. 내세운 사유를 모르면 `none`. -/
  entitlementGround : Option Bool
  /-- [평가] 청구인이 등록받을 권리를 가진 자다. -/
  claimantEntitled : Prop
  /-- [평가] 그 밖에 권리의 대항을 받아 손해를 입을 염려가 있는 직접적이고 현실적인 이해관계가 있다. -/
  otherInterest : Prop
  /-- 당사자가 그 권리를 다투지 않기로 합의했다. 합의가 거론되지 않으면 `none`. -/
  noContestPact : Option Bool
  /-- [평가] 합의가 있어도 이해관계가 남는 특별한 사정이 있다. -/
  pactException : Prop
  -- 권리범위확인심판
  scopeKind : Option ScopeKind
  /-- 심결 때 디자인권이 존속하고 있었다. -/
  aliveAtDecision : Option Bool
  /-- 심결취소소송(상고심 포함) 중에 디자인권이 소멸했다. -/
  endedDuringSuit : Bool
  /-- 등록디자인이 유사의장(유사디자인)인데, 그 기본의장권이 심결 전에 존속기간 만료 등으로 소멸했다. 거론되지 않으면 `none`. -/
  baseEnded : Option Bool
  /-- 실시하는 쪽(적극적 심판은 피청구인, 소극적 심판은 청구인)이 확인대상디자인을 실시한다.
  실시하는 디자인이 확인대상디자인과 같은지를 다툰 쟁점에서는 법원의 결론을 여기 적으면 순환이다. -/
  practises : Option Bool
  /-- 실시하는 쪽이 앞으로 실시하려 한다. `some false`는 그럴 가능성을 인정할 증거가 없다고 한 경우를 포함한다. -/
  plansToPractise : Option Bool
  /-- 확인대상디자인이 권리범위에 속하지 않는다는 점에 당사자 사이에 다툼이 없다. 거론되지 않으면 `none`. -/
  targetUndisputed : Option Bool
  /-- [평가] 확인대상디자인을 이 선행디자인에서 쉽게 실시할 수 있다(동일·유사한 경우 포함).
  그 선행디자인이 신규성 상실 예외의 근거가 되었는지는 `GraceApplies`로 본다. -/
  targetFromPrior : Prop
  /-- [평가] 2005. 7. 1. 전 출원에서도 공지디자인에서 쉽게 실시할 수 있으면 자유실시로 본다(판례를 보지 못했다). -/
  oldFreeUseOk : Prop
  /-- [평가] 확인대상디자인을 등록디자인의 출원 전에 국내에서 널리 알려진 형상 등에서 쉽게 실시할 수 있다. -/
  targetFromWellKnown : Prop
  /-- [평가] 확인대상디자인이 등록디자인과 동일하거나 유사하다. -/
  targetSimilar : Prop
  -- 소송·일사부재리
  /-- 심결을 거치지 않고 등록의 무효 자체(또는 무효로 하라는 명령)를 구한 소다. 여러 청구 가운데 일부면 그 청구 부분만 가리킨다. -/
  directSuit : Bool
  /-- 심결·결정 등본을 송달받은 날. -/
  served : Option Date
  /-- 심결취소의 소를 낸 날. -/
  suedOn : Option Date
  /-- [평가] 말일이 공휴일이거나 부가기간이 정해져 늘어난 기간 안에 소를 냈다. -/
  suitExtended : Prop
  priorFinal : Option PriorFinal
  /-- [평가] 앞선 확정 심결과 같은 사실 및 같은 증거에 의한 청구다. -/
  sameFactsEvidence : Prop
  /-- [평가] 당시 조문에서는 각하 심결에도 일사부재리의 효력이 있다(옛 특허법 제147조에는 제외 단서가 보이지 않는다. 86후107). -/
  dismissalBinds : Prop

/-- 아무 사실도 없는 세계. 판례 파일의 모델이 여기서 필드를 바꾼다. -/
def World.base : World where
  filed := none
  priority := none
  priorityOk := False
  channel := none
  place := none
  priorDate := none
  priorBeforeFiling := none
  catalogMade := false
  publiclyIssued := false
  openWebPosting := false
  deliveredToTrade := false
  secrecyArranged := none
  openToPublic := False
  confined := False
  oldChannelOk := False
  sameShape := false
  similar := False
  relatedDesign := none
  graceInvoked := none
  ownDesign := none
  againstWill := none
  firstDisclosed := none
  statedAtFiling := none
  proofIn30 := none
  statedLater := none
  claimedThis := none
  sameAsClaimed := False
  officialPublication := none
  graceExtended := False
  againstWillExempt := False
  oldCauseOk := False
  basis := none
  easy := False
  wellKnownAtPriority := False
  oldBasisOk := False
  earlierFiled := none
  earlierStatus := none
  earlierNonEntitled := none
  filerCreated := False
  filerSucceeded := none
  creatorMisstated := false
  sameTrade := false
  rightAsserted := false
  entitlementGround := none
  claimantEntitled := False
  otherInterest := False
  noContestPact := none
  pactException := False
  scopeKind := none
  aliveAtDecision := none
  endedDuringSuit := false
  baseEnded := none
  practises := none
  plansToPractise := none
  targetUndisputed := none
  targetFromPrior := False
  oldFreeUseOk := False
  targetFromWellKnown := False
  targetSimilar := False
  directSuit := false
  served := none
  suedOn := none
  suitExtended := False
  priorFinal := none
  sameFactsEvidence := False
  dismissalBinds := False

/-! ## 기간 계산 (디자인보호법 제16조, 민법 제157조·제160조)

첫날을 넣지 않고, 월로 정한 기간은 역(曆)에 따라 센다. -/

def leap (y : Nat) : Bool := (y % 4 == 0 && y % 100 != 0) || y % 400 == 0

def daysIn (y m : Nat) : Nat :=
  if m == 2 then (if leap y then 29 else 28)
  else if m == 4 || m == 6 || m == 9 || m == 11 then 30 else 31

/-- `d`(초일 불산입)부터 `n`개월 기간의 말일.
`d`가 그 달의 말일이면 다음 달 초하루부터 기산하므로 말일도 월말이다. 아니면 같은 날짜이고, 없으면 월말이다. -/
def monthsAfter (d : Date) (n : Nat) : Date :=
  let y := d / 10000
  let m := d / 100 % 100
  let day := d % 100
  let t := y * 12 + (m - 1) + n
  let y' := t / 12
  let m' := t % 12 + 1
  let last := daysIn y' m'
  y' * 10000 + m' * 100 + (if day == daysIn y m then last else min day last)

/-- `YYYYMMDD` 날짜의 일련번호(그레고리력). 날짜 사이의 일수 차이에만 쓴다. -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

/-! ## 출원 전의 공지 등 -/

/-- 규칙이 다루는 출원이다: 출원일을 알고 1974. 1. 1. 이후다. 출원일을 모르면 서지 않는다. -/
def Covered (w : World) : Prop := ∃ f, w.filed = some f ∧ 19740101 ≤ f

/-- 출원일이 `b` 이후다. 출원일을 몰라도, 출원 전의 일이라고 인정된 공개의 날이 `b` 이후면 선다. -/
def FiledFrom (w : World) (b : Date) : Prop :=
  (∃ f, w.filed = some f ∧ b ≤ f) ∨ (w.priorBeforeFiling = some true ∧ ∃ d, w.priorDate = some d ∧ b ≤ d)

/-- 선행디자인이 대상 디자인의 출원 전에 드러났다.
우선권이 거론되면 그 첫 출원일보다도 앞서거나 우선권 주장이 부적법해야 한다(제51조 제1항). -/
def BeforeFiling (w : World) : Prop :=
  match w.priority with
  | none => w.priorBeforeFiling = some true ∨ ∃ f d, w.filed = some f ∧ w.priorDate = some d ∧ d < f
  | some p => (∃ d, w.priorDate = some d ∧ d < p) ∨
      (¬ w.priorityOk ∧ (w.priorBeforeFiling = some true ∨ ∃ f d, w.filed = some f ∧ w.priorDate = some d ∧ d < f))

/-- 불특정 다수인이 인식할 수 있는 상태에 놓였다.
* [법리] 실제로 인식되었을 필요는 없다(92후377, 2000후3012).
* [법리] 비밀로 하기로 한 약정·조치 없이 동종업자에게 납품했으면 공지다(81후74, 2000후3012). 약정이 없어도 신의칙상
  비밀을 지킬 의무가 있는 상대에게만 납품했으면 아니다(92후377).
* [법리 catalog] 카탈로그는 제작되었으면 반포된 것으로 본다(90후144, 98후508).
* 신문·공보 같은 간행물의 발행과 누구나 보는 웹페이지의 게시는 그것으로 공중에 놓인 것이다.
* [법리] 비밀을 지킬 의무가 있는 사람들만 보았으면 공지도 반포도 아니다(92후377). 공중에 낸 간행물·웹페이지에는 묻지 않는다. -/
def Public (w : World) : Prop :=
  (w.openToPublic ∧ ¬ w.confined) ∨
  (w.channel = some .known ∧ w.deliveredToTrade = true ∧ w.secrecyArranged = some false ∧ ¬ w.confined) ∨
  (w.channel = some .printed ∧ (w.catalogMade = true ∨ w.publiclyIssued = true)) ∨
  (w.channel = some .online ∧ w.openWebPosting = true)

/-- 그 방식·장소의 공개가 출원 당시 조문에 든다.
* 국내의 공지·공연실시·간행물은 어느 버전에서나 센다. 출원일을 몰라도 된다.
* 국외 간행물은 1974. 1. 1. 이후 출원부터 센다(그 전 조문은 보지 못했다).
* 국외의 공지·공연실시는 2004. 10. 4. 출원(2008허9368)부터, 전기통신회선은 2012. 9. 28. 출원(2014허2184)부터 문언을
  보았다. 실제 시행은 그보다 이르지만(1998년·2001년 무렵) 확인하지 못해 그 전 출원은 `oldChannelOk`를 받는다.
  그 뒤 출원은 국내외를 몰라도 된다. -/
def ChannelCounts (w : World) : Prop :=
  match w.channel with
  | some .printed => w.place = some .domestic ∨ FiledFrom w 19740101
  | some .known => w.place = some .domestic ∨ FiledFrom w 20041004 ∨ w.oldChannelOk
  | some .online => FiledFrom w 20120928 ∨ w.oldChannelOk
  | none => False

/-- 선행디자인이 제33조 제1항 제1호·제2호(옛 의장법 제5조 제1항 제1호·제2호)의 디자인이다. -/
def PriorArt (w : World) : Prop := BeforeFiling w ∧ ChannelCounts w ∧ Public w

/-- 대상 디자인이 선행디자인과 동일하거나 유사하다(제33조 제1항 제3호). -/
def SameOrSimilar (w : World) : Prop := w.sameShape = true ∨ w.similar

/-! ## 신규성 상실의 예외 (제36조, 옛 의장법 제7조·제8조) -/

/-- 예외 기간(월). 출원일 기준이다. 법률 제14686호(2017. 9. 22. 시행) 부칙 제2조: 시행 이후 출원부터 12개월. -/
def graceMonths (f : Date) : Nat := if f < 20170922 then 6 else 12

/-- 권리자의 디자인이 처음 공지된 날부터 예외 기간 안에 출원했고, 이 선행디자인의 공개가 그 처음 공지보다 앞서지 않는다. -/
def InGracePeriod (w : World) : Prop :=
  ∃ f d, w.filed = some f ∧ w.firstDisclosed = some d ∧ d ≤ f ∧
    (f ≤ monthsAfter d (graceMonths f) ∨ w.graceExtended) ∧ ∀ p, w.priorDate = some p → d ≤ p

/-- 예외 기간이 지난 뒤에 출원했다. 늘어난 기간이 아니라는 판단까지 있어야 한다. -/
def GraceExpired (w : World) : Prop :=
  ∃ f d, w.filed = some f ∧ w.firstDisclosed = some d ∧ monthsAfter d (graceMonths f) < f ∧ ¬ w.graceExtended

/-- 출원할 때 취지를 적고 30일 안에 증명서류를 냈다. -/
def StatedAtFiling (w : World) : Prop := w.statedAtFiling = some true ∧ w.proofIn30 = some true

/-- 예외의 절차를 밟았다. 출원일 기준이다.
* 2014. 7. 1. 전: 출원과 함께 취지, 30일 안에 증명서류. 의사에 반한 공개는
  2005. 7. 1. 이후 출원에서 면제(2014후1341이 옮긴 단서). 그 전은 81후74가 옮긴 제7조 제2항에 단서가 보이지 않는다.
* 2014. 7. 1.부터 2023. 12. 20.까지: 위의 방법 또는 심사·이의신청·무효심판 답변 단계의 주장(법률 제11848호 제36조 제2항).
* 2023. 12. 21.부터: 절차 요건이 없다(법률 제19494호가 제2항을 지웠다. 부칙 제3조: 시행 이후 출원부터). -/
def GraceProcedure (w : World) : Prop :=
  ∃ f, w.filed = some f ∧
  (20231221 ≤ f ∨ StatedAtFiling w ∨
   (20140701 ≤ f ∧ w.statedLater.isSome = true) ∨
   (w.againstWill = some true ∧ ((20050701 ≤ f ∧ f < 20140701) ∨ w.againstWillExempt)))

/-- 예외 주장의 효력이 이 선행디자인에 미친다.
[법리] 여러 번 공개한 디자인 가운데 처음 것만 적었어도 나머지가 그것과 동일하면 미치고, 유사한 것만으로는 안 된다(2014후1341).
절차가 없어진 2023. 12. 21. 이후 출원은 묻지 않는다. -/
def GraceCovers (w : World) : Prop :=
  (∃ f, w.filed = some f ∧ 20231221 ≤ f) ∨ w.claimedThis = some true ∨ w.sameAsClaimed

/-- 예외가 주장되었다. 서면 절차가 없어진 2023. 12. 21. 이후 출원도 심사나 심판에서 누군가 내세워야 문제 된다. -/
def GraceRaised (w : World) : Prop := w.graceInvoked = some true

/-- 단서: 조약·법률에 따른 출원공개·등록공고가 아니다. 2014. 7. 1. 이후 출원에만 묻는다
(2014후1341이 옮긴 그 전 제8조 제1항에는 단서가 없다). -/
def NotOfficial (w : World) : Prop :=
  (∃ f, w.filed = some f ∧ f < 20140701) ∨ w.officialPublication ≠ some true

/-- 공개의 경위가 예외 사유에 든다. 2005. 7. 1. 이후 출원은 권리자의 디자인이면 경위를 묻지 않는다.
그 전의 출원은 의사에 반한 공개(91후905가 옮긴 제7조 제1항 제2호)이거나 `oldCauseOk`여야 한다. -/
def GraceCause (w : World) : Prop :=
  (∃ f, w.filed = some f ∧ 20050701 ≤ f) ∨ w.againstWill = some true ∨ w.oldCauseOk

/-- 신규성 상실의 예외가 적용된다. -/
def GraceApplies (w : World) : Prop :=
  Covered w ∧ GraceRaised w ∧ w.ownDesign = some true ∧ GraceCause w ∧ InGracePeriod w ∧ GraceProcedure w ∧ GraceCovers w ∧ NotOfficial w

/-! ## 무효 사유 (제121조 제1항, 옛 의장법 제68조 제1항) -/

/-- 신규성이 없다(제33조 제1항). 관련디자인으로 낸 것이면 제35조가 따로 정하므로 여기서 결론을 내지 않는다. -/
def NoveltyLost (w : World) : Prop :=
  PriorArt w ∧ SameOrSimilar w ∧ ¬ GraceApplies w ∧ w.relatedDesign ≠ some true

/-- 용이창작의 바탕이 출원 당시 조문에 든다.
* 2005. 7. 1. 전 출원은 국내에서 널리 알려진 형상 등만 바탕이 된다. 공지된 것만으로는 모자란다(2014후614·2002후2037이 옮긴 문언).
* 2005. 7. 1. 이후 출원은 공지디자인 하나 또는 그 결합도 된다(법률 제7289호, 2008후2800).
* 국외에서 널리 알려진 형상은 2014. 7. 1. 이후 출원부터다(법률 제11848호).
* 1990. 9. 1. 전 출원은 당시 문언을 보지 못해 `oldBasisOk`를 받는다. -/
def BasisCounts (w : World) : Prop :=
  ∃ f, w.filed = some f ∧ 19740101 ≤ f ∧ (19900901 ≤ f ∨ w.oldBasisOk) ∧
  match w.basis with
  | some .priorDesigns => f < 19900901 ∨ 20050701 ≤ f
  | some .wellKnownDomestic => True
  | some .combined => f < 19900901 ∨ 20050701 ≤ f
  | some .wellKnownForeign => 20140701 ≤ f
  | none => False

/-- 쉽게 창작할 수 있다(제33조 제2항). 공지디자인이 바탕이면 그것이 출원 전의 공지디자인이고 예외가 적용되지 않아야 한다.
널리 알려진 형상이 바탕이고 우선권이 적법하면 우선일을 기준으로 본다([법리] 82후70). -/
def EasyCreation (w : World) : Prop :=
  BasisCounts w ∧ w.easy ∧
  (w.basis = some .priorDesigns ∨ w.basis = some .combined → PriorArt w ∧ ¬ GraceApplies w) ∧
  (w.basis = some .priorDesigns ∨ w.priority = none ∨ ¬ w.priorityOk ∨ w.wellKnownAtPriority)

/-- 먼저 한 출원이 선출원의 지위를 갖는다(제46조 제3항·제4항).
* 무효·취하된 출원과 무권리자의 출원은 처음부터 없던 것으로 본다.
* [법리 refused_earlier] 포기·거절확정된 출원은 그 출원이 2007. 7. 1. 전이면 지위를 잃지 않고(93후1087, 93후1759; 법률 제11848호 부칙 제16조),
  그 뒤면 잃는다. 협의 불성립으로 거절된 출원은 잃지 않는다. -/
def EarlierStands (w : World) : Prop :=
  w.earlierNonEntitled ≠ some true ∧ ∃ e, w.earlierFiled = some e ∧
  match w.earlierStatus with
  | some .withdrawn => False
  | some .abandoned => e < 20070701
  | some .refused => e < 20070701
  | some .refusedNoAgreement => True
  | some .registered => True
  | none => True

/-- 먼저 한 출원이 다른 날 있었다. 우선권이 거론되면 그 날과 비교한다. -/
def EarlierDay (w : World) : Prop :=
  ∃ f e, w.filed = some f ∧ w.earlierFiled = some e ∧ e < f ∧
    ∀ p, w.priority = some p → e < p ∨ ¬ w.priorityOk

/-- 선출원에 걸린다(제46조 제1항). -/
def FirstToFileBar (w : World) : Prop :=
  Covered w ∧ EarlierDay w ∧ EarlierStands w ∧ SameOrSimilar w ∧ w.relatedDesign ≠ some true

/-- 무권리자의 출원이다: 창작자도 승계인도 아니다(제3조 제1항 본문, 제121조 제1항 제1호, 옛 제68조 제1항 제2호).
[법리] 승계인이 출원했으면 출원서에 창작자를 사실과 다르게 적었어도 이 사유가 아니다(2015후1669). -/
def NotEntitled (w : World) : Prop := ¬ w.filerCreated ∧ w.filerSucceeded = some false

/-- 이 규칙이 다루는 등록요건·무효사유가 하나 있다. -/
def InvalidGround (w : World) : Prop :=
  NoveltyLost w ∨ EasyCreation w ∨ FirstToFileBar w ∨ NotEntitled w

/-! ## 무효심판의 이해관계인 (제121조 제1항) -/

/-- [법리] 권리의 대항을 받았거나, 등록디자인과 동일·유사한 디자인의 물품을 제조·판매하는 자,
그 밖에 직접적이고 현실적인 이해관계가 있는 자는 이해관계인이다(98후1358, 99후1331). -/
def Interested (w : World) : Prop := w.rightAsserted = true ∨ w.sameTrade = true ∨ w.otherInterest

/-- [법리] 심판 계속 중에 다투지 않기로 합의하면 특별한 사정이 없는 한 이해관계가 없어진다(79후95, 89후2151, 99후2198). -/
def InterestLost (w : World) : Prop := w.noContestPact = some true ∧ ¬ w.pactException

/-- 이해관계인으로서 무효심판을 청구할 수 있다. 합의가 거론되지 않았거나, 없었거나, 특별한 사정이 있어야 한다.
무권리자 출원을 내세우면 등록받을 권리를 가진 자만 청구할 수 있다(제121조 제1항 괄호. 언제부터인지는 보지 못했다).
심사관이 청구하는 경우는 다루지 않는다. -/
def Standing (w : World) : Prop :=
  Interested w ∧ (w.entitlementGround = some false ∨ w.claimantEntitled) ∧ (w.noContestPact ≠ some true ∨ w.pactException)

/-! ## 권리범위확인심판 (제122조, 옛 의장법 제69조) -/

/-- 확인의 이익이 없다.
* [법리 scope_alive] 심결 때 이미 소멸한 권리다(2019후10746, 94후1091).
* [법리 merged_end] 유사의장은 기본의장권과 합체하므로 기본의장권이 기간만료로 소멸하면 함께 소멸한다(94후1091).
* [법리 scope_practised] 적극적 심판에서 상대방이 확인대상디자인을 실시하지도 실시하려 하지도 않는다(96후665, 2022후10418).
* [법리 scope_future] 소극적 심판의 청구인은 앞으로 실시하려는 디자인도 대상으로 삼을 수 있다(97후3241, 2014후2849).
  다만 그 디자인이 권리범위에 속하지 않는다는 점에 다툼이 없으면 이익이 없다(2014후2849). 실시도 계획도
  없다고 인정된 때 이익이 없다는 것은 여기서 거꾸로 추론한 것이다.
* 2022후10418은 지금 실시하지 않는 것만으로 각하했다. 규칙은 계획까지 없다고 해야 서는 좁은 쪽을 따른다. -/
def NoScopeInterest (w : World) : Prop :=
  w.scopeKind.isSome = true ∧
  (w.aliveAtDecision = some false ∨ w.baseEnded = some true ∨
   (w.scopeKind = some .negative ∧ w.targetUndisputed = some true) ∨
   (w.scopeKind = some .positive ∧ w.practises = some false ∧ w.plansToPractise = some false) ∨
   (w.scopeKind = some .negative ∧ w.practises = some false ∧ w.plansToPractise = some false))

/-- [법리 scope_interested] 소극적 권리범위확인심판을 청구할 이익이 있다. 청구인이 등록권리자에게서 권리의 대항을 받았거나
(경고장 등) 그 밖에 손해를 받을 염려가 있는 이해관계인이고(97후3241), 확인대상디자인을 실시하거나 앞으로 실시하려 하며
([법리 scope_future] 97후3241, 2014후2849), 확인의 이익이 없는 사유(`NoScopeInterest`)가 없다.
권리자가 청구하는 적극적 심판의 이익은 여기서 정하지 않는다. -/
def ScopeInterest (w : World) : Prop :=
  w.scopeKind = some .negative ∧ (w.rightAsserted = true ∨ w.otherInterest) ∧
  (w.practises = some true ∨ w.plansToPractise = some true) ∧ ¬ NoScopeInterest w

/-- [법리 suit_moot] 권리범위확인 심결의 취소소송 중에 디자인권이 소멸하면 소의 이익이 없다(2019후10746). -/
def SuitInterestGone (w : World) : Prop := w.scopeKind.isSome = true ∧ w.endedDuringSuit = true

/-- [법리] 등록디자인이 공지디자인과 동일·유사하면 무효심결이 없어도 권리범위를 인정하지 않는다(2002후2037).
쉽게 창작할 수 있다는 것만으로는 무효로 되기 전에 권리범위를 부인하지 못한다(같은 판결). 그래서 `EasyCreation`은 넣지 않는다. -/
def ScopeDenied (w : World) : Prop := NoveltyLost w

/-- [법리 grace_free_use] 예외 규정의 근거가 된 공지디자인에 기초해서는 자유실시디자인을 주장할 수 없다(2021후10473, 2022후10012). -/
def FreeUseBarred (w : World) : Prop := GraceApplies w

/-- [법리] 확인대상디자인이 자유실시디자인이다: 출원 전의 공지디자인이나 널리 알려진 형상에서 쉽게 실시할 수 있다
(2016후878, 2002후2037). 2002후2037은 널리 알려진 형상만 말했으므로 2005. 7. 1. 전 출원의 공지디자인은 따로 받는다. -/
def FreelyUsable (w : World) : Prop :=
  (PriorArt w ∧ w.targetFromPrior ∧ (FiledFrom w 20050701 ∨ w.oldFreeUseOk) ∧ ¬ FreeUseBarred w) ∨ w.targetFromWellKnown

/-- 권리범위에 속하지 않는다. -/
def OutOfScope (w : World) : Prop := ScopeDenied w ∨ FreelyUsable w ∨ ¬ w.targetSimilar

/-! ## 심결취소의 소 (제166조, 옛 의장법 제75조·특허법 제186조) -/

/-- 심결·결정 등본을 송달받은 날부터 30일 안에 소를 냈다(제166조 제3항, 첫날 불산입). -/
def SuitTimely (w : World) : Prop :=
  ∃ s u, w.served = some s ∧ w.suedOn = some u ∧ (dayNum u ≤ dayNum s + 30 ∨ w.suitExtended)

/-- 제소기간이 지났다. 공휴일·부가기간으로 늘어나지 않았다는 판단까지 있어야 한다. -/
def SuitLate (w : World) : Prop :=
  ∃ s u, w.served = some s ∧ w.suedOn = some u ∧ dayNum s + 30 < dayNum u ∧ ¬ w.suitExtended

/-- 소가 부적법하다: 심결 없이 무효 자체를 구했거나(제166조 제6항, 옛 의장법이 준용한 특허법 제186조 제5항, 98후2689), 기간이 지났거나, 소의 이익이 없다. -/
def SuitInadmissible (w : World) : Prop := w.directSuit = true ∨ SuitLate w ∨ SuitInterestGone w

/-- 일사부재리에 걸린다(제151조). 각하 심결은 단서로 빠지고, 거절결정 불복 심결은 해당하지 않는다([법리] 91후1731). -/
def ResJudicata (w : World) : Prop :=
  (w.priorFinal = some .merits ∨ (w.priorFinal = some .dismissed ∧ w.dismissalBinds)) ∧ w.sameFactsEvidence

/-! ## 보조 정리 -/

theorem not_grace_of_not_raised (w : World) (hi : w.graceInvoked = none) : ¬ GraceApplies w := by
  rintro ⟨_, hr, _⟩
  simp [GraceRaised, hi] at hr

theorem not_noveltyLost_of_grace (w : World) (h : GraceApplies w) : ¬ NoveltyLost w := fun hn => hn.2.2.1 h

end VJK.Design
