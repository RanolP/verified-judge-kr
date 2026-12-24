import VerifiedJudgeKr.Basic

/-!
# 접대비·기부금 (법인세법 제24조·제25조, 구 법인세법 제18조·제18조의2): 명제 규칙

조문 원문은 싣지 않는다. 참조는 `docs/cit25/rules.json`의 `statutes`, 대조 내용은 `docs/cit25/rules_notes.md`에 있다.

1. **원자 사실**(`World`의 `Bool`·`Option` 필드): 법원이 인정한 사실.
2. **평가적 원시 술어**(`Prop` 필드): 조문·법리가 효과를 붙이는 성격 규정. 판례 파일의 `Assessments`에만 쓴다.
3. **규칙**: 결론마다 근거를 하나씩 든 귀납 술어다. `IsX`와 `NotX`는 서로의 부정이 아니다. `[법리]`는 판례 법리다.

"접대비 아님", "기부금 아님", "통상적 비용"처럼 결론을 되풀이하는 말은 평가적 술어로 두지 않는다.
한도액의 계산은 다루지 않는다(판결이 한도액을 숫자로 적은 79누403만 비교한다).
'정당한 사유가 있다'만으로 '기부금 아님'을 내는 규칙은 정의를 부정해 되풀이하는 것이어서 두지 않는다. 사람 검토 전이다.
-/

namespace VJK.CIT.Donation

/-- 한 쟁점의 세계. 값 필드의 `false`·`none`은 '판결문이 말하지 않음'이다. -/
structure World where
  -- 접대비와 광고선전비
  /-- 지출의 상대방이 사업에 관련이 있는 자들이다. -/
  toBusinessContacts : Bool := false
  /-- 지출의 상대방이 불특정 다수인(누구나, 특정할 수 없는 사람들)이다. -/
  toPublicAtLarge : Bool := false
  /-- [평가] 지출 목적이 접대 등으로 친목을 두텁게 하여 거래관계를 원활히 하는 데 있다. -/
  aimGoodwill : Prop := False
  /-- [평가] 지출 목적이 구매의욕을 자극하여 판매를 촉진하는 데(이미지 개선 포함) 있다. -/
  aimPromotion : Prop := False
  /-- 일의 실적에 따라 주기로 미리 약정하고 그 실적에 따라 지급했다. -/
  paidByAgreedPerformance : Bool := false
  -- 접대비 한도
  /-- 과세관청이 시행령의 비목별 한도(기밀비 한도)를 넘었다는 이유로 손금불산입했다. -/
  disallowedUnderDecreeSublimit : Bool := false
  /-- 그 사업연도에 실제 지출한 접대비와 이와 유사한 금액의 총액(원). -/
  entertainmentTotal : Option Nat := none
  /-- 법률이 정한 그 사업연도의 접대비 한도액(원). -/
  statutoryLimit : Option Nat := none
  -- 접대비 한도의 기준 수입금액
  /-- 유가증권(채권 등)을 매입하여 매각한 대금이다. -/
  securitiesSale : Bool := false
  /-- 매입한 당일에 같은 가격으로 매각했다. -/
  sameDaySamePrice : Bool := false
  /-- 주가지수선물 등 유가증권지수 선물거래의 대금이다. -/
  indexFutures : Bool := false
  -- 기부금
  /-- 대가를 받지 않고 지출(기증·양도)했다. -/
  gratuitous : Bool := false
  /-- 직접 받은 상대방이 국가 또는 지방자치단체다. -/
  recipientIsGov : Option Bool := none
  /-- 받은 자가 그 금품을 다시 국가·지방자치단체에 넘겼다(`some false`: 스스로 썼다). -/
  sameAssetRelayed : Option Bool := none
  /-- 사업의 승인·면허에 붙은 조건에 따라 국가·지방자치단체에 기부채납했다. -/
  contributionAsApprovalCondition : Bool := false
  /-- 그 기부채납이 주택건설사업의 분양토지 이용편의에 제공할 도로다. -/
  roadForSoldLots : Bool := false
  /-- 용역을 제공받고 그 대가로 지급했다. -/
  paidForServices : Bool := false
  /-- [평가] 그 대가를 포함한 총비용이 다른 거래보다 현저히 높지 않다. -/
  priceNotExcessive : Prop := False
  -- 저가양도·고가매입
  /-- 자산을 양도한 가액, 그 정상가액의 아래 끝(원의 10분의 1 단위). -/
  salePrice : Option Nat := none
  normalLow : Option Nat := none
  /-- 정상가액보다 낮은 가액으로 양도했다(법원이 금액 없이 인정). -/
  soldBelowNormal : Bool := false
  /-- 자산을 매입한 1단위 가액(원)과 비교 대상 매매실례의 1단위 가액. -/
  purchasePrice : Option Nat := none
  comparablePrice : Option Nat := none
  /-- [평가] 그 매매실례는 일반적이고 정상적인 거래여서 객관적 교환가치를 반영한다. -/
  comparableNormal : Prop := False
  /-- [평가] 그 가액으로 거래한 데에 정당한 사유가 없다. -/
  unjustified : Prop := False

def World.base : World := {}

/-- 접대비에 해당한다(구 법 제18조의2, 법 제25조 및 [법리]). 판매부대비용에 해당하는 예외는 담지 않는다.
한도를 넘었는지는 말하지 않는다. -/
def IsEntertainment (w : World) : Prop := w.toBusinessContacts = true ∧ w.aimGoodwill

/-- 접대비에 해당하지 않는 근거. -/
inductive NotEntertainment (w : World) : Prop
  /-- [법리] 상대방이 불특정 다수인이고 목적이 구매의욕 자극이면 광고선전비다. -/
  | advertising : w.toPublicAtLarge = true → w.aimPromotion → NotEntertainment w
  /-- [법리] 접대비는 무상으로 지출한 것이다. 실적에 따른 약정 대가는 접대비가 아니다. -/
  | performancePay : w.paidByAgreedPerformance = true → NotEntertainment w

/-- 시행령의 비목별 한도를 넘었다는 이유의 손금불산입이 위법하다(구 법 제18조의2 제1항, 구 시행령 제44조의2). -/
inductive SublimitDisallowanceUnlawful (w : World) : Prop
  /-- [법리] 법률은 접대비와 유사한 금액의 합계에만 한도를 둔다. 합계가 그 한도 안이면, 위임 없는 시행령의
  비목별 한도로는 부인하지 못한다. -/
  | withinStatutory (t l : Nat) : w.disallowedUnderDecreeSublimit = true → w.entertainmentTotal = some t →
      w.statutoryLimit = some l → t ≤ l → SublimitDisallowanceUnlawful w

/-- 접대비 한도의 기준이 되는 '유가증권매각대금'에 든다(법 제25조 제1항 제2호, 구 시행령 제40조 제1항). -/
inductive InRevenueBase (w : World) : Prop
  /-- [법리] 매매수익을 목적으로 하지 않은 매매(당일 같은 가격 매각)의 대금도 든다. -/
  | sameDaySale : w.securitiesSale = true → w.sameDaySamePrice = true → InRevenueBase w

/-- [법리] 유가증권지수 선물거래의 대금은 '유가증권매각대금'이 아니다. -/
def OutsideRevenueBase (w : World) : Prop := w.indexFutures = true

/-- 의제기부금에 해당하는 근거(구 법인세법 시행령 제40조 제1항 제2호, 시행령 제35조 제2호).
'특수관계가 없는 자'라는 요건은 담지 않는다(다툼이 없어 판결이 말하지 않는다). -/
inductive IsDonation (w : World) : Prop
  /-- 정당한 사유 없이 정상가액보다 낮게 양도한 차액(금액으로 인정). -/
  | lowSale (p n : Nat) : w.salePrice = some p → w.normalLow = some n → p < n → w.unjustified → IsDonation w
  /-- 정당한 사유 없이 정상가액보다 낮게 양도한 차액(저가인 사실만 인정). -/
  | lowSaleFound : w.soldBelowNormal = true → w.unjustified → IsDonation w

/-- 기부금(의제기부금 포함)이 아닌 근거. -/
inductive NotDonation (w : World) : Prop
  /-- [법리] 주택건설사업 승인조건에 따라 분양토지 이용편의를 위한 도로를 기부채납한 비용은 수익에 직접 관련된
  필요경비다(2001두1918). 다른 사업의 인가·면허 조건에는 넓혀 쓰지 않는다. -/
  | approvalCondition : w.contributionAsApprovalCondition = true → w.roadForSoldLots = true → NotDonation w
  /-- 용역의 대가는 무상 지출이 아니고, 현저히 비싸지 않으면 고가매입도 아니다(구 시행령 제40조 제1항). -/
  | services : w.paidForServices = true → w.priceNotExcessive → NotDonation w
  /-- 매입가액이 시가의 130% 이하면 고가매입이 아니다(같은 호).
  [법리] 정상적인 매매실례가 있으면 그 가액이 시가다. -/
  | withinNormal (p m : Nat) : w.purchasePrice = some p → w.comparablePrice = some m → w.comparableNormal →
      p * 100 ≤ m * 130 → NotDonation w

/-- 법정기부금(국가·지방자치단체에 무상 기증)이다(구 법 제18조 제2항·제3항 제1호, 법 제24조 제2항).
1999년부터의 기부금품법 접수 단서는 담지 않는다. -/
def IsStatutory (w : World) : Prop := w.recipientIsGov = some true ∧ w.gratuitous = true

/-- 국가·지방자치단체 기증의 법정기부금이 아닌 근거. -/
inductive NotStatutory (w : World) : Prop
  /-- 받은 자가 국가·지방자치단체가 아니고 그 금품을 다시 넘기지도 않았다(구 시행령 제41조의2 제1항). -/
  | notRelayed : w.recipientIsGov = some false → w.sameAssetRelayed = some false → NotStatutory w
  /-- [법리] 주택건설사업 승인조건의 분양토지 도로 기부채납은 '무상 기증'이 아니다(2001두1918). -/
  | approvalCondition : w.contributionAsApprovalCondition = true → w.roadForSoldLots = true → NotStatutory w

end VJK.CIT.Donation
