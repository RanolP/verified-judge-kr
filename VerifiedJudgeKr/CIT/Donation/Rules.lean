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

/-- 법정기부금 손금산입한도액의 기준 소득금액을 셀 때 '손금에 산입하기 전'으로 되돌려 더한 항목. -/
inductive AddBack
  /-- 법 제24조 제2항에 따른 기부금(법정기부금). -/
  | statutoryDonation
  /-- 지정기부금. -/
  | designatedDonation
  /-- 비영리내국법인의 고유목적사업준비금(법 제29조). -/
  | ownPurposeReserve
  deriving Repr, DecidableEq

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
  /-- 고객에게 선물(사은품)을 준다고 신문광고·안내문으로 미리 널리 알리고 그대로 주었다. -/
  giftAdvertised : Bool := false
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
  /-- 받은 국가·지방자치단체가 그 금품을 예산이나 재무회계 규정에 따라 스스로 관리·집행했다. -/
  managedByGov : Bool := false
  /-- 받은 자가 그 금품을 다시 국가·지방자치단체에 넘겼다(`some false`: 스스로 썼다). -/
  sameAssetRelayed : Option Bool := none
  /-- 사업의 승인·면허에 붙은 조건에 따라 국가·지방자치단체에 기부채납했다. -/
  contributionAsApprovalCondition : Bool := false
  /-- 기부채납한 것이 그 사업을 하면서 만든 시설이나 그 사업지의 토지다. -/
  contributedFromProject : Bool := false
  /-- 용역을 제공받고 그 대가로 지급했다. -/
  paidForServices : Bool := false
  /-- 그 용역 거래에 든 총비용과, 다른 사람이 같은 용역 거래에 든 총비용(누구나 내는 기본 요금을 100으로 둔 값). -/
  serviceCost : Option Nat := none
  serviceCostNormal : Option Nat := none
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
  -- 접대비 한도의 자본금 기준(구 법 제18조의2 제1항 제2호)
  /-- 처분에 적용된 구 법 제18조의2 제1항 제2호의 최고한도액이 '합계액을 12로 나눈 금액'에 걸린 것이다
  (법률 제2686호·제2792호: 1975. 1. 1.~1976. 12. 31. 시행). -/
  ceilingOnQuotient : Bool := false
  /-- 과세관청이 자본금 기준 금액의 최고한도액으로 쓴 금액(원). -/
  capitalCeilingUsed : Option Nat := none
  -- 법정기부금 한도의 기준 소득금액
  /-- 문제 된 사업연도(개시 연도). -/
  limitYears : List Nat := []
  /-- 과세관청이 법정기부금 손금산입한도액의 기준 소득금액을 셀 때 손금에 넣기 전으로 되돌린 항목. -/
  limitAddBack : Option (List AddBack) := none
  -- 보험회사의 공익사업 출연
  /-- 보험사업을 하는 법인이 자산재평가로 생긴 재평가적립금 가운데 보험계약자 지분으로 처분하여
  공익사업출연기금으로 계상한 금액의 운용수익이다. -/
  policyholderFundIncome : Bool := false
  /-- 공익사업재원으로 출연(지급)했다. -/
  paidForPublicWork : Bool := false
  /-- 받은 자가 사회복지법인이다. -/
  recipientWelfareCorp : Bool := false

def World.base : World := {}

/-- 접대비에 해당한다(구 법 제18조의2, 법 제25조 및 [법리]). 판매부대비용에 해당하는 예외는 담지 않는다.
한도를 넘었는지는 말하지 않는다. -/
def IsEntertainment (w : World) : Prop := w.toBusinessContacts = true ∧ w.aimGoodwill

/-- 접대비에 해당하지 않는 근거. -/
inductive NotEntertainment (w : World) : Prop
  /-- [법리 advertising] 상대방이 불특정 다수인이고 목적이 구매의욕 자극이면 광고선전비다(88누933, 2000두2990). -/
  | advertising : w.toPublicAtLarge = true → w.aimPromotion → NotEntertainment w
  /-- [법리 advertised_gift] 불특정 고객에게 선물을 준다고 미리 홍보하고 그대로 주었으면 그 목적은 구매의욕을 자극하여 판매를 촉진하는
  데 있어 광고선전비다(2000두2990). -/
  | advertisedGift : w.toPublicAtLarge = true → w.giftAdvertised = true → NotEntertainment w
  /-- [법리 performance_pay] 판매·알선 실적에 따라 주기로 미리 약정하고 그 약정대로 지급한 수수료는 판매와 관련된 부대비용이지 접대비가
  아니다(92누8293, 91누9473. 접대비는 무상으로 지출한 것이다: 97누14194). 약정을 넘겨 임의로 준 것에는 쓰지 않는다. -/
  | performancePay : w.paidByAgreedPerformance = true → NotEntertainment w

/-- 시행령의 비목별 한도를 넘었다는 이유의 손금불산입이 위법하다(구 법 제18조의2 제1항, 구 시행령 제44조의2). -/
inductive SublimitDisallowanceUnlawful (w : World) : Prop
  /-- [법리 sublimit_void] 법률은 접대비와 유사한 금액의 합계에만 한도를 둔다. 합계가 그 한도 안이면, 위임 없는 시행령의
  비목별 한도로는 부인하지 못한다(79누403, 82누361). -/
  | withinStatutory (t l : Nat) : w.disallowedUnderDecreeSublimit = true → w.entertainmentTotal = some t →
      w.statutoryLimit = some l → t ≤ l → SublimitDisallowanceUnlawful w

/-- 자본금 기준 금액의 최고한도액(원). 구 법 제18조의2 제1항 제2호. -/
def capitalCeiling : Nat := 5000000000

/-- 접대비 한도를 자본금 기준의 최고한도액보다 낮은 금액으로 계산하여 위법하다.
구 법 제18조의2 제1항 제2호(법률 제2686호 신설, 제2792호)는 "합계액을 12로 나눈 금액(50억 원을 한도로 한다)"이라고만 적는다.
같은 항 제1호는 정액을 "사업연도의 월수를 곱하고 12로 나누어" 줄이지만 제2호의 최고한도액에는 그런 문언이 없다. 그래서
사업연도가 1년보다 짧다는 이유로 최고한도액을 줄이지 못한다. 법률 제2931호(1977. 1. 1. 시행)부터는 50억 원의 한도가 매월 말일
현재의 금액마다 걸리므로(6개월이면 합계가 줄어든다) 이 규칙을 쓰지 않는다. -/
inductive CapitalCeilingWrong (w : World) : Prop
  | lowered (c : Nat) : w.ceilingOnQuotient = true → w.capitalCeilingUsed = some c → c < capitalCeiling →
      CapitalCeilingWrong w

/-- 법정기부금 손금산입한도액의 기준 '해당 사업연도의 소득금액'을 바르게 셌다. 구 법 제24조 제2항 단서와 제1항 제1호는
"제2항에 따른 기부금과 지정기부금을 손금에 산입하기 전의 소득금액"이라고 적는다. 그래서 되돌리는 항목은 그 둘뿐이고,
고유목적사업준비금은 되돌리지 않는다. 문언을 확인한 사업연도(2011~2015년 개시, 법률 제10423호~제13230호)에만 쓴다. -/
def LimitBaseRight (w : World) : Prop :=
  w.limitYears ≠ [] ∧ (∀ y ∈ w.limitYears, 2011 ≤ y ∧ y ≤ 2015) ∧
    ∃ l, w.limitAddBack = some l ∧ ∀ a, a ∈ l ↔ (a = .statutoryDonation ∨ a = .designatedDonation)

/-- 접대비 한도의 기준이 되는 '유가증권매각대금'에 든다(법 제25조 제1항 제2호, 구 시행령 제40조 제1항). -/
inductive InRevenueBase (w : World) : Prop
  /-- [법리 same_day_sale] 매매수익을 목적으로 하지 않은 매매(당일 같은 가격 매각)의 대금도 든다. -/
  | sameDaySale : w.securitiesSale = true → w.sameDaySamePrice = true → InRevenueBase w

/-- [법리 index_futures] 유가증권지수 선물거래의 대금은 '유가증권매각대금'이 아니다(2005두8924). -/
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
  /-- 기부금은 "사업과 직접 관계없이 무상으로 지출하는" 것이다(구 시행령 제40조 제1항 제1호).
  [법리 approval_condition] 사업의 승인·면허에 붙은 조건에 따라 그 사업으로 만든 시설이나 그 사업지의 토지를 국가·지방자치단체에 기부채납한
  비용은 그 사업과 직접 관련된 비용이어서 기부금이 아니다(87누108, 2001두1918, 94누4530). 사업지 밖의 재산을 준 경우는 말하지 않는다. -/
  | approvalCondition : w.contributionAsApprovalCondition = true → w.contributedFromProject = true → NotDonation w
  /-- 용역의 대가는 무상 지출이 아니고(구 시행령 제40조 제1항 제1호), 값이 정상가액(시가의 130%까지)을 넘지 않으면 제2호의 고가매입에
  견줄 것도 아니다. [법리 service_total_cost] 자산 매입에 관한 제2호를 용역에도 대 보되, 수수료만이 아니라 그 거래에 든 총비용을 다른
  거래의 총비용과 견준다(87누245). -/
  | services (p m : Nat) : w.paidForServices = true → w.serviceCost = some p → w.serviceCostNormal = some m →
      p * 100 ≤ m * 130 → NotDonation w
  /-- 매입가액이 시가의 130% 이하면 고가매입이 아니다(같은 호).
  [법리] 정상적인 매매실례가 있으면 그 가액이 시가다. -/
  | withinNormal (p m : Nat) : w.purchasePrice = some p → w.comparablePrice = some m → w.comparableNormal →
      p * 100 ≤ m * 130 → NotDonation w

/-- 지정기부금이다(구 법 제18조 제1항, 구 시행령 제42조). 한도를 넘었는지는 말하지 않는다. -/
inductive IsDesignated (w : World) : Prop
  /-- [법리 insurer_fund_donation] 생명보험업 법인이 재평가적립금 가운데 과거 계약자의 몫이라 하여 공익사업출연기금으로 계리한 자산의 운용수익을
  공익사업에 출연한 것은 보험계약자에 대한 배당이나 그 이자도, 신탁재산의 지급도, 보험료의 대가도, 법률상 강제된 출연도 아니고,
  업무와 관련 없이 무상으로 지급한 것이다(96누10119 s11). 시행령 제42조 제1호: 받은 자가 사회복지법인이면 지정기부금이다.
  계약자에게 실제로 배당한 것(손금 산입이 원칙)에는 쓰지 않는다. -/
  | policyholderFund : w.policyholderFundIncome = true → w.paidForPublicWork = true →
      w.recipientWelfareCorp = true → IsDesignated w

/-- 법정기부금(국가·지방자치단체에 무상 기증)이다(구 법 제18조 제2항·제3항 제1호, 법 제24조 제2항).
[법리 gov_recipient_is_donee] 기증의 상대방이 국가·지방자치단체이고 받은 쪽이 공금으로 관리·집행했으면, 그 뒤 다른 단체에 넘겨 기증 목적에
쓰게 했어도 달라지지 않는다(85누379). 국가기관을 명목상 거치기만 한 경우(90누5504)를 넣지 않으려고 `managedByGov`를 요구한다.
1999년부터의 기부금품법 접수 단서는 담지 않는다. -/
def IsStatutory (w : World) : Prop := w.recipientIsGov = some true ∧ w.gratuitous = true ∧ w.managedByGov = true

/-- 국가·지방자치단체 기증의 법정기부금이 아닌 근거. -/
inductive NotStatutory (w : World) : Prop
  /-- 받은 자가 국가·지방자치단체가 아니고 그 금품을 다시 넘기지도 않았다. 구 법 제18조 제2항 제1호는 국가·지방자치단체에 기증한 것만
  들고, 구 시행령 제41조의2 제1항은 받은 자가 지체 없이 다시 국가·지방자치단체에 기증한 금품만 더한다. -/
  | notRelayed : w.recipientIsGov = some false → w.sameAssetRelayed = some false → NotStatutory w
  /-- [법리 approval_condition] 사업의 승인·면허 조건에 따라 그 사업으로 만든 시설·토지를 기부채납한 것은 '무상 기증'이 아니다(2001두1918). -/
  | approvalCondition : w.contributionAsApprovalCondition = true → w.contributedFromProject = true → NotStatutory w

/-! ## 새 규칙의 반례 시험 -/

/-- 최고한도액을 50억 원 그대로 쓴 계산과, 한도가 매월 금액마다 걸리는 뒤의 법률에는 서지 않는다. -/
example : ¬ CapitalCeilingWrong { ceilingOnQuotient := true, capitalCeilingUsed := some 5000000000 } ∧
    ¬ CapitalCeilingWrong { ceilingOnQuotient := false, capitalCeilingUsed := some 2500000000 } := by
  constructor <;> rintro ⟨c, h1, h2, h3⟩ <;> simp_all [capitalCeiling]

/-- 고유목적사업준비금까지 되돌린 계산은 바른 기준이 아니다. -/
example : ¬ LimitBaseRight { limitYears := [2012], limitAddBack := some [.statutoryDonation, .designatedDonation, .ownPurposeReserve] } := by
  rintro ⟨_, _, l, h, ha⟩
  simp at h; subst h
  exact absurd ((ha .ownPurposeReserve).1 (by simp)) (by simp)

/-- 국가기관을 거치기만 하고 공금으로 관리하지 않았으면 법정기부금이라고 하지 않는다(90누5504의 사안). -/
example : ¬ IsStatutory { recipientIsGov := some true, gratuitous := true } := by simp [IsStatutory]

/-- 총비용이 다른 거래의 131%면 이 규칙으로는 기부금이 아니라고 하지 않는다. -/
example : ¬ NotDonation { paidForServices := true, serviceCost := some 131, serviceCostNormal := some 100 } := by
  intro h
  cases h with
  | approvalCondition h1 _ => simp at h1
  | services p m _ h2 h3 h4 => simp at h2 h3; omega
  | withinNormal p m h1 _ _ _ => simp at h1

/-- 사업의 조건에 따른 것이어도 사업지 밖의 재산이면 말하지 않는다. -/
example : ¬ NotDonation { contributionAsApprovalCondition := true } := by
  intro h
  cases h with
  | approvalCondition _ h2 => simp at h2
  | services p m h1 _ _ _ => simp at h1
  | withinNormal p m h1 _ _ _ => simp at h1

/-- 받은 자가 사회복지법인이라는 인정이 없으면 지정기부금이라고 하지 않는다. -/
example : ¬ IsDesignated { policyholderFundIncome := true, paidForPublicWork := true } := by
  rintro ⟨_, _, h⟩; simp at h

end VJK.CIT.Donation
