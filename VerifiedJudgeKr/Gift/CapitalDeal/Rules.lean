import VerifiedJudgeKr.Basic

/-!
# 자본거래 등에 따른 이익의 증여 (구 상속세 및 증여세법 제38조~제45조의5): 명제 규칙

조문 원문은 싣지 않는다. 참조는 `data/statutes/상속세및증여세법/`와 `docs/gift38/rules.json`에 있다.

* 원자 사실: `World`의 값 필드. 판결문이 직접 말하는 것.
* 평가적 원시 술어: `World`의 `Prop` 필드. 판례 파일에서는 `Assessments`에만 쓴다.
* 규칙: 아래의 `def`. `[법리]`는 판례 법리이며 출처는 `rules.json`의 `doctrines`에 있다.

`Lawful w`는 "그 규정(`w.basis`)을 근거로 한 과세가 적법하다"는 뜻이다. 요건별 술어의 논리곱이고,
각 요건은 `w.basis`가 그 규정일 때에만 무엇을 요구한다. 따라서 `¬ Lawful w`는 근거 규정과 어긋나는 요건 하나를
사실로 보이면 된다. `Lawful w` 전체는 판결문이 모든 요건을 적지 않으므로 거의 증명되지 않고,
법원이 다툼 있는 요건 하나를 인정한 쟁점은 그 요건만 말하는 목표(약한 목표)를 쓴다.
-/

namespace VJK.Gift.CapitalDeal

/-- 과세관청이 근거로 삼은(또는 쟁점이 된) 규정. -/
inductive Basis
  /-- 법 제38조 합병. -/
  | merger
  /-- 법 제39조(구 제42조·영 제31조의2 포함) 증자. -/
  | capIncrease
  /-- 법 제40조 전환사채등. -/
  | convertible
  /-- 구 법 제41조 특정법인. -/
  | specificCorp
  /-- 법 제41조의3 상장, 제41조의5 합병 상장. -/
  | listing
  /-- 구 법 제42조 제1항 제1·2호 재산사용·용역. -/
  | useService
  /-- 구 법 제42조 제1항 제3호 조직변경·자본거래 등. -/
  | reorg
  /-- 구 법 제42조 제4항 재산가치 증가. -/
  | valueIncrease
  /-- 법 제45조의3 특수관계법인과의 거래. -/
  | relatedSales
  /-- 법 제45조의5 특정법인. -/
  | specificCorpDeemed
  /-- 법 제35조 저가·고가 양수도. -/
  | lowPrice
  /-- 개별 가액산정규정 없이 법 제2조 제3항(완전포괄주의)으로 과세했다. -/
  | general
  deriving Repr, DecidableEq

/-- 과세관청이 특정법인 주주의 이익을 산정한 방식(사실). -/
inductive Calc
  /-- 증여·면제 금액을 주식수(지분)로 나누어 산정했다. -/
  | amountOverShares
  /-- 거래 전후 1주당 가액을 비교해 산정했다. -/
  | beforeAfter
  deriving Repr, DecidableEq

/-- 과세관청이 증자·발행 주식의 가액을 잡은 기준 시점(사실). -/
inductive ValBase
  /-- 증자 뒤의 매매거래가액·후속 증자 인수가액을 '증자 전' 평가가액으로 썼다. -/
  | afterIncreaseTrade
  /-- 주금납입일(그 전날) 기준. -/
  | paymentDate
  /-- 이사회 결의일 기준. -/
  | resolutionDate
  deriving Repr, DecidableEq

/-- 상장 이익(법 제41조의3·제41조의5)에서 문제된 주식이 어떻게 취득되었는지(사실). -/
inductive ShareOrigin
  /-- 최대주주등으로부터 증여·유상취득한 주식에 기초해 유·무상으로 받은 신주. -/
  | newOnAcquired
  /-- 최대주주등으로부터 증여·유상취득한 주식 또는 증여받은 재산에 기초하지 않고 직접 인수한 신주. -/
  | ownFundsDirect
  /-- 법인 설립 단계에서 발기인으로 인수했다. -/
  | atIncorporation
  /-- 최대주주등의 특수관계인이 증여받은 재산으로 그 법인의 주식(유상신주 포함)을 인수·취득했다. -/
  | giftFunded
  deriving Repr, DecidableEq

/-- 상장 종류를 모를 때의 값. 속이 가려져 있어 참도 거짓도 증명되지 않는다. -/
opaque unknownListing : Prop

/-- 지배주주와 그 친족이 지배하는 영리법인인지 모를 때의 값. 속이 가려져 있어 참도 거짓도 증명되지 않는다. -/
opaque unknownDominated : Prop

/-- 한 쟁점의 세계. -/
structure World where
  basis : Option Basis := none
  /-- 증여일(과세 대상 거래일). -/
  giftDate : Option Date := none
  -- 특정법인·증자의 주식가액
  /-- 거래 전 1주당 가액(원, 음수 가능) 또는 순자산가액. -/
  valueBefore : Option Int := none
  /-- 거래 후 1주당 가액 또는 순자산가액. -/
  valueAfter : Option Int := none
  /-- 과세 대상 부분은 거래 후에도 순자산가액이 0원에 미달한다. -/
  afterStillNegative : Bool := false
  gainCalc : Option Calc := none
  /-- 과세관청이 근거로 삼은 영 제31조 제6항의 개정 대통령령 번호. -/
  decree316 : Option Nat := none
  /-- 상법상 주식의 포괄적 교환으로 얻은 이익이다. -/
  comprehensiveExchange : Bool := false
  -- 재산 증여
  /-- 법인에 재산(부동산·주식)을 증여한 것이다. -/
  assetGiftToCorp : Bool := false
  /-- 법인이 그 자산수증이익을 익금에 산입해 법인세를 부담했다. -/
  corpTaxPaid : Bool := false
  -- 상장
  shareOrigin : Option ShareOrigin := none
  /-- 주식을 증여받거나 취득한 날. -/
  acquireDate : Option Date := none
  /-- 상장일(합병 상장이면 합병일). -/
  listDate : Option Date := none
  /-- 합병(상장법인과의 합병, 법 제41조의5)으로 상장했다. 직접 상장이면 `some false`. -/
  mergerListing : Option Bool := none
  /-- 상장 종류를 모르는 2003년 취득분의 3년 뒤 상장이 요건에 드는지. 정해지지 않는다. -/
  undeterminedListing : Prop := unknownListing
  -- 합병
  /-- 과세요건으로 삼은 영 제28조 제3항의 호(1: 가액 비율 30%, 2: 대주주 합병차익 3억원). -/
  mergerItem : Option Nat := none
  /-- 다투어진 합병당사법인 한 곳에 대하여 계산한 대주주 합병차익(원). -/
  mergerGain : Option Int := none
  /-- 용역·신용 제공 이익을 시가가 아니라 금전 저리대부 규정(법 제41조의4)을 유추해 산정했다. -/
  valuedByLoanAnalogy : Bool := false
  /-- 거래 전후 1주당 가액이 모두 부수다. -/
  bothNegative : Bool := false
  valBase : Option ValBase := none
  /-- 증여일 당시 이월결손금이 있다. -/
  carriedLoss : Option Bool := none
  /-- 증여일이 속하는 사업연도 전 2년 내의 사업연도부터 증여일이 속하는 사업연도까지 계속하여 결손금이 있다
  (2002년까지의 영 제31조 제1항 제1호). -/
  continuousLoss : Option Bool := none
  /-- 증여일이 속하는 사업연도에 결손금이 발생했다. -/
  yearLoss : Bool := false
  /-- 사업연도 개시일부터 증여일까지의 손금이 익금을 초과했다. -/
  lossUntilGift : Option Bool := none
  /-- 증자 관련 결의의 부존재확인판결이 확정되고 등기가 회복되었다. -/
  nonexistenceJudgment : Bool := false
  /-- 특수관계에 있는 자가 법인의 채무를 면제했거나 법인에 재산을 증여·무상대부했다. -/
  gaveToCorp : Bool := false
  /-- 주주가 아닌 자가 발행법인으로부터 신주를 직접 배정받았다(제3자 배정). -/
  thirdPartyAllot : Bool := false
  /-- 금전을 무상으로 빌려 준(빌린) 거래다. -/
  moneyLoanFree : Bool := false
  /-- 주주배정 증자에서 생긴 실권주를 제3자에게 배정했다. -/
  forfeitedToThird : Bool := false
  /-- 그 발행가액의 할인율(%). -/
  discountPct : Option Nat := none
  /-- 유가증권 발행규정이 제3자 배정에 둔 할인율 상한(%). -/
  discountLimitPct : Option Nat := none
  /-- 전환사채등을 발행법인으로부터 직접 인수·취득했다. -/
  acquiredFromIssuer : Option Bool := none
  /-- 과세 근거가 법 제40조 제1항 제1호·제2호의 (나)목이다. -/
  cbItemNa : Bool := false
  /-- 과세 근거가 법 제40조 제1항 제2호 (다)목(최대주주의 특수관계인인 비주주의 인수)을 준용한 것이다. -/
  cbItemDa : Bool := false
  -- 평가적 원시 술어
  /-- [평가] 재산가치증가사유(구 법 제42조 제4항: 개발사업의 시행, 형질변경, 공유물 분할, 사업의 인허가, 상장·합병 등
  시행령이 정하는 사유 또는 그와 유사한 것)가 있다. -/
  valueIncreaseCause : Prop := False
  /-- [평가] 제42조 제4항의 나머지 요건(대상자, 재산 취득 사유, 취득일부터 5년 이내, 기준 이상의 이익)을 갖추었다. -/
  valueIncreaseOtherReqs : Prop := False
  /-- [평가] 신주인수권 등을 판 자가 증권거래법·자본시장법의 '인수인'이다. -/
  sellerUnderwriter : Prop := False
  /-- [평가] 결손금이 없거나, 있더라도 주주가 얻은 이익이 특정법인 과세대상에 이르지 않는다. -/
  outsideSpecificCorp : Prop := False
  /-- [평가] 신주를 시가보다 낮은 가액으로 배정받았다. -/
  issuedBelowValue : Prop := False
  /-- [평가] 거래의 관행상 정당한 사유가 있다(법 제42조 제3항). -/
  justCause : Prop := False
  /-- [평가] 합리적 경제인이라면 그 조건으로 거래하지 않았을 객관적 사정이 상당한 정도로 증명되었다. -/
  objectivelyAbnormal : Prop := False
  /-- [평가] 정상적인 거래로 볼 특별한 사정이 증명되었다. -/
  specialCircumstance : Prop := False
  /-- [평가] 상대방(증여자 쪽)이 특수관계에 있다. -/
  related : Prop := False
  /-- [평가] 전환사채등을 인수·취득한 자가 발행법인 최대주주의 특수관계인이다. -/
  majorHolderRelated : Prop := False
  /-- [평가] 과세하는 기간 전에 특수관계인의 특정법인에 대한 대여금 채권이 소멸시효 완성으로 소멸했다. -/
  claimExtinct : Prop := False
  /-- [평가] 제45조의3 제1항의 지배주주와 그 친족이 지배하는 영리법인이다(법률 제12168호부터 구 법 제41조의
  특정법인. 2014. 1. 1. 이후 증여분). 말하지 않으면 정해지지 않는다. -/
  dominatedCorp : Prop := unknownDominated

/-- 모든 필드가 기본값인 세계. -/
def World.base : World := {}

/-! ## 주식가액 비교 (구 영 제31조 제5항 '증가된 1주당 가액', 구 영 제29조·제31조의2) -/

/-- 부수(음수)인 가액은 0으로 본다. [법리: zero_floor] -/
def posPart (x : Int) : Int := if x < 0 then 0 else x

/-- [법리: zero_floor] 거래로 증가한 1주당 가액. 거래 전후의 부수 부분은 이익이 아니다. -/
def GainPerShare (w : World) (g : Int) : Prop :=
  ∃ a b, w.valueBefore = some a ∧ w.valueAfter = some b ∧ g = posPart b - posPart a

/-- 거래 전후 가액을 그대로 뺀 차액(부수의 절대치 감소분까지 포함). -/
def RawDiff (w : World) (g : Int) : Prop :=
  ∃ a b, w.valueBefore = some a ∧ w.valueAfter = some b ∧ g = b - a

/-- 부수의 절대치가 감소한 부분까지 더한 차액이 증가한 1주당 가액이 아니다. -/
def NegativePartExcluded (w : World) : Prop := ∃ g, RawDiff w g ∧ ¬ GainPerShare w g

theorem negativePartExcluded_of {w : World} {a b : Int} (ha : w.valueBefore = some a)
    (hb : w.valueAfter = some b) (hneg : a < 0) (hne : a ≠ b) : NegativePartExcluded w := by
  refine ⟨b - a, ⟨a, b, ha, hb, rfl⟩, ?_⟩
  rintro ⟨a', b', ha', hb', h⟩
  rw [ha] at ha'; rw [hb] at hb'
  cases ha'; cases hb'
  simp only [posPart, if_pos hneg] at h
  split at h <;> omega

/-! ## 요건 -/

/-- 특정법인(구 법 제41조): 이익은 거래 전후의 가액을 비교해 산정해야 한다. [법리: before_after] -/
def CalcOk (w : World) : Prop := w.basis = some .specificCorp → w.gainCalc ≠ some .amountOverShares

/-- 증자(구 법 제42조·영 제31조의2, 법 제39조)와 특정법인(구 법 제41조): 거래 전후 1주당 가액이 모두 부수이거나,
과세 대상 부분에서 거래 전 순자산가액이 0 이하이고 거래 후에도 0에 미달하면 이익이 없다. [법리: zero_floor] -/
def GainExists (w : World) : Prop :=
  w.basis = some .capIncrease ∨ w.basis = some .specificCorp →
    w.bothNegative = false ∧ ¬ (w.afterStillNegative = true ∧ ∃ a, w.valueBefore = some a ∧ a ≤ 0)

/-- 증자: '증자 전 1주당 평가가액'은 증자 전 시점을 기준으로 평가한다(구 영 제29조 제2항 제1호 산식).
[법리: before_value] 증자 뒤의 거래가액을 쓸 수 없다. -/
def BeforeValueOk (w : World) : Prop :=
  w.basis = some .capIncrease → w.valBase ≠ some .afterIncreaseTrade

/-- 구 법 제41조·영 제31조 제1항 제1호의 '결손금이 있는 법인'(영 제17828호, 2003. 1. 1.부터): 이월결손금이 있거나, 증여일이 속하는 사업연도의
결손금이 있다. [법리: year_loss] 증여일까지의 손익으로 따지는 배제([법리: loss_until_gift])는 `LossCorpOk`에 둔다. -/
def LossCorp (w : World) : Prop :=
  w.carriedLoss = some true ∨ w.yearLoss = true

/-- 결손법인으로서의 과세: 이월결손금이 없는 법인은 증여일까지의 결손이 있어야 한다. -/
def LossCorpOk (w : World) : Prop :=
  w.basis = some .specificCorp → w.carriedLoss = some false → w.lossUntilGift = some false →
    w.dominatedCorp ∧ ¬ ∃ d, w.giftDate = some d ∧ d < 20140101

/-- 특정법인(결손법인) 요건. -/
-- 2002년까지는 여러 해 계속된 결손금(`continuousLoss`)을 요구했고, 2003. 1. 1. 이후 증여분은 `LossCorp`로 본다.
-- 구 법 제41조는 법률 제13557호로 삭제되었다(2016. 1. 1. 시행, 부칙 제10조: 시행 전 거래만 종전 규정).
def SpecificLossCorp (w : World) : Prop :=
  w.basis = some .specificCorp ∧
    ∃ d, w.giftDate = some d ∧ d < 20160101 ∧
      (if 20030101 ≤ d then LossCorp w ∨ (20140101 ≤ d ∧ w.dominatedCorp) else w.continuousLoss = some true)

/-- 구 법 제38조·영 제28조 제3항 제2호(영 제16660호, 2000. 1. 1. 이후 합병등기분. 그 전은 1억원): 대주주 합병차익이
기준 이상(2000년부터 3억원). 요건은 주가가 과대평가된 합병당사법인별로 판단한다. [법리: per_company] -/
def MergerThresholdOk (w : World) : Prop :=
  w.basis = some .merger → w.mergerItem = some 2 → ∀ d, w.giftDate = some d →
    ∀ g, w.mergerGain = some g → (if d < 20000101 then 100000000 else 300000000) ≤ g

/-- 구 법 제42조 제1항 제2호 후단·영 제31조의9 제2항 제1호: 무상 용역의 이익은 용역의 시가로 산정한다. 대법원은 금전
저리대부 규정의 유추적용을 배척한 원심을 수긍했다. [법리: service_market_value] -/
def ServiceValuationOk (w : World) : Prop :=
  w.basis = some .useService → w.valuedByLoanAnalogy = false

/-- 주식의 포괄적 교환으로 완전자회사 주주가 얻은 이익에는 법 제35조·제39조를 적용할 수 없고
제42조 제1항 제3호를 적용한다. [법리: exchange_reorg] -/
def ExchangeFormOk (w : World) : Prop :=
  w.comprehensiveExchange = true → w.basis ≠ some .capIncrease ∧ w.basis ≠ some .lowPrice

/-- 구 법 제42조 제1항 제3호 후단 '사업양수도·사업교환·조직변경 등': 법인에 대한 단순한 재산 증여는 들지 않는다.
[법리: gift_not_reorg] -/
def ReorgFormOk (w : World) : Prop :=
  w.basis = some .reorg → w.assetGiftToCorp = false

/-- 구 법 제42조 제1항 제2호의 용역 무상제공에는 금전 무상대여가 들지 않는다. [법리: loan_not_service] -/
def ServiceNotLoan (w : World) : Prop := w.basis = some .useService → w.moneyLoanFree = false

/-- [법리: discount_over_limit] 주주배정 증자의 실권주를 발행규정의 제한보다 높은 할인율로 제3자에게 배정하면,
간주모집 요건을 갖추어도 법 제39조 괄호의 '유가증권의 모집방법'이 아니다(비과세가 아니다). -/
def NotExemptOffering (w : World) : Prop :=
  w.basis = some .capIncrease ∧ w.forfeitedToThird = true ∧
    ∃ d l, w.discountPct = some d ∧ w.discountLimitPct = some l ∧ l < d

/-- 법 제41조의3 제1항·제6항, 제41조의5: 설립 단계에서 인수한 주식과, 최대주주등으로부터 받은 주식·재산에
기초하지 않고 인수한 신주는 과세대상이 아니다. [법리: listing_origin] -/
def ListingOriginOk (w : World) : Prop :=
  w.basis = some .listing → w.shareOrigin ≠ some .atIncorporation ∧ w.shareOrigin ≠ some .ownFundsDirect

/-- 법 제41조의3 제6항의 신주: 최대주주등으로부터 취득한 주식에 기초한 유·무상신주는 과세대상이고, 취득일부터
5년 이내에 상장(제41조의5는 상장법인과의 합병)되었다. 증여받은 재산으로 인수한 유상신주도 같다
(2003. 1. 1. 이후 취득분, 법률 제6780호 부칙 제6조). 제6780호 판의 제41조의5는 기간이 3년이었고(제7010호부터 5년),
2003년 취득분의 3년 제한은 합병 상장(제41조의5)에만 둔다. 직접 상장(제41조의3)은 처음부터 5년이다.
상장 종류를 모르면 2003년 취득분의 3년 뒤 상장은 어느 쪽도 증명되지 않는다. [법리: new_share_included] -/
def ListingNewShare (w : World) : Prop :=
  w.basis = some .listing ∧ (w.shareOrigin = some .newOnAcquired ∨ w.shareOrigin = some .giftFunded) ∧ w.related ∧
    ∃ a l, w.acquireDate = some a ∧ w.listDate = some l ∧ 20030101 ≤ a ∧ a ≤ l ∧ l ≤ a + 50000 ∧
      (20040101 ≤ a ∨ l ≤ a + 30000 ∨ w.mergerListing = some false ∨ (w.mergerListing = none ∧ w.undeterminedListing))

/-- 구 법 제42조 제3항: 특수관계가 없는 자 사이에 거래의 관행상 정당한 사유가 있으면 적용하지 않는다. -/
def CauseOk (w : World) : Prop :=
  w.basis = some .reorg ∨ w.basis = some .useService → ¬ (¬ w.related ∧ w.justCause)

/-- 법 제40조 제1항 제1호·제2호 (나)목의 취득 경로: 발행법인으로부터 취득했거나 인수인으로부터 취득했다. -/
def UnderwriterRoute (w : World) : Prop := w.acquiredFromIssuer = some true ∨ w.sellerUnderwriter

/-- (나)목을 근거로 한 과세는 그 취득 경로를 요구한다. -/
def ConvertibleRouteOk (w : World) : Prop :=
  w.basis = some .convertible → w.cbItemNa = true → UnderwriterRoute w

theorem not_underwriterRoute_of {w : World} (h : w.acquiredFromIssuer = some false) (hu : ¬ w.sellerUnderwriter) :
    ¬ UnderwriterRoute w := by
  rintro (h' | h')
  · rw [h] at h'; cases h'
  · exact hu h'

/-- 법 제2조 제3항(완전포괄주의)만으로의 과세 한계: 법인세를 부담한 법인에 대한 재산 증여로 주주가 얻은 이익에는
과세할 수 없다. [법리: complete_limit] -/
def GeneralClauseOk (w : World) : Prop :=
  ¬ (w.assetGiftToCorp = true ∧ w.corpTaxPaid = true ∧ w.outsideSpecificCorp) ∧
  ¬ (w.moneyLoanFree = true ∧ ¬ w.related) ∧
  -- 2016. 1. 1. 이후(법률 제13557호) 제4조 제1항 제6호: 제40조 제1항 제2호 (다)목이 설정한 한계 밖의 전환이익
  ¬ (w.cbItemDa = true ∧ (∃ d, w.giftDate = some d ∧ 20160101 ≤ d) ∧ ¬ w.majorHolderRelated) ∧
  -- 같은 법리: (나)목은 발행법인·인수인으로부터의 인수·취득으로 한계를 설정했다
  ¬ (w.cbItemNa = true ∧ (∃ d, w.giftDate = some d ∧ 20160101 ≤ d) ∧ ¬ UnderwriterRoute w)

/-- 금전 무상대부에 의한 특정법인 증여의제(제45조의5)는 대여금 채권의 존속을 전제로 한다. [법리: extinct_claim] -/
def LoanClaimOk (w : World) : Prop :=
  w.basis = some .specificCorpDeemed → w.moneyLoanFree = true → ¬ w.claimExtinct

/-- [법리: void_decree] 무효인 영 제31조 제6항: 2003. 12. 30. 대통령령 제18177호 개정분, 2014. 2. 21. 제25195호 개정분. -/
def VoidDecree (n : Nat) : Prop := n = 18177 ∨ n = 25195

/-- 특정법인: 무효인 시행령에 기초한 산정은 허용되지 않는다. -/
def DecreeOk (w : World) : Prop :=
  w.basis = some .specificCorp → ∀ n, w.decree316 = some n → ¬ VoidDecree n

/-- 법 제45조의5(2015. 12. 15. 신설)의 증여일 판단·특정법인 이익 계산을 정한 영 제34조의4는 2016. 2. 5. 시행되었고
(제26960호) 시행 뒤의 증여분부터 적용된다. 그 전의 증여분은 위임받은 시행령 없이 과세한 것이다. -/
def DeemedDecreeOk (w : World) : Prop :=
  w.basis = some .specificCorpDeemed → ∀ d, w.giftDate = some d → 20160205 ≤ d

/-- 구 법 제42조 제4항: 재산가치 증가 이익의 과세는 재산가치증가사유와 그 밖의 요건을 요구한다. -/
def ValueIncreaseOk (w : World) : Prop :=
  w.basis = some .valueIncrease → w.valueIncreaseCause ∧ w.valueIncreaseOtherReqs

/-- 구 법 제41조(특정법인)를 근거로 한 과세는 2015. 12. 31.까지의 증여분에만 설 수 있다.
법률 제13557호(2016. 1. 1. 시행)가 제41조를 삭제했고, 부칙 제10조는 시행 전 거래만 종전 규정에 따른다. -/
def SpecificPeriodOk (w : World) : Prop :=
  w.basis = some .specificCorp → ∀ d, w.giftDate = some d → d < 20160101

/-- 그 규정을 근거로 한 과세가 적법하다. -/
structure Lawful (w : World) : Prop where
  calcOk : CalcOk w
  gain : GainExists w
  beforeValue : BeforeValueOk w
  decree : DecreeOk w
  deemedDecree : DeemedDecreeOk w
  loanClaim : LoanClaimOk w
  lossCorp : LossCorpOk w
  exchangeForm : ExchangeFormOk w
  reorgForm : ReorgFormOk w
  cause : CauseOk w
  serviceNotLoan : ServiceNotLoan w
  route : ConvertibleRouteOk w
  generalLimit : w.basis = some .general → GeneralClauseOk w
  listingOrigin : ListingOriginOk w
  mergerThreshold : MergerThresholdOk w
  serviceValuation : ServiceValuationOk w
  valueIncrease : ValueIncreaseOk w
  specificPeriod : SpecificPeriodOk w

end VJK.Gift.CapitalDeal
