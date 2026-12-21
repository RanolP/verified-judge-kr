import VerifiedJudgeKr.PIT.Dividend

/-!
# 배당소득·의제배당 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/pit17/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Dividend.Holdout

open Verdict

/-- 90누2154-1 (선고 19920228). 파기환송(피고 상고 인용). 원심은 '소요된 금액'이 무상주를 포함한 총 주식의 가액이어서 교부받은 가액과 차액이 없으므로 의제배당소득이 없다고 보아 처분을 취소했으나, 대법원은 '소요된 금액'은 실제로 지출된 금액이고 재평가적립금 자본전입 무상주의 액면가액은 이에 포함되지 않는다고 하여 원심을 파기했다. 사실: 원고의 처가 1974.4.13.까지 6,40 -/
def «90누2154-1» : Facts := { date := 19851223, event := some .reduction, holder := some true, formSale := some true, cancelled := some true, cancelPurpose := some true, bonusUntaxed := some true, bonusParInCost := some false, received := some 450000000, bonusSource := some .revalUnspec }

/-- 91누9886-1 (선고 19920313). 파기환송(피고 상고 인용). 원심은 '소요된 금액'이 무상주를 포함한 총주식의 가액이어서 차액이 없다고 보아 처분을 취소했으나, 대법원은 실제로 지출된 금액만을 뜻하고 재평가적립금 자본전입 무상주의 액면가액은 포함되지 않는다(90누2154 참조)고 하여 파기했다. 사실: 원고법인이 1985.3.30. 피합병회사를 흡수합병하며 주주 소외인의 피합병회사 주식  -/
def «91누9886-1» : Facts := { date := 19850330, event := some .merger, holder := some true, bonusParInCost := some false, received := some 550000000, cost := some 220000000, stockValuation := some .par, bonusSource := some .revalUnspec, bonusDate := some 19821116 }

/-- 91누9916-1 (선고 19920313). 파기환송(피고 상고 인용). 원심은 '소요된 금액'이 무상주를 포함한 총주식의 가액이어서 차액이 없다고 보아 처분을 취소했으나, 대법원은 실제로 지출된 금액을 뜻하고 재평가적립금 자본전입 무상주의 액면가액은 포함되지 않는다고 하여 파기했다. 사실: 원고법인이 1988.9.30. 소외 회사를 흡수합병하며 주주 15명의 주식 560,000주(액면 5,000원) -/
def «91누9916-1» : Facts := { date := 19880930, event := some .merger, holder := some true, bonusUntaxed := some true, bonusParInCost := some false, received := some 2800000000, cost := some 1400000000, stockValuation := some .par, bonusSource := some .other, bonusDate := some 19880722 }

/-- 91누9824-1 (선고 19920331). 상고기각(원고 패소 확정). '소요된 금액'은 실제로 지출된 금액만을 의미하고 재평가적립금 자본전입 무상주의 액면가액은 이에 해당하지 않는다는 원심 판단을 정당하다고 했다. 또 합병으로 소멸회사의 법인격이 소멸하고 무상주의 대가로 존속회사의 신주가 교부됨으로써 소득이 실현되어 주주에게 귀속된다는 원심 판단을 수긍하고, 흡수합병은 상호 변경에 불과하다는 원고 -/
def «91누9824-1» : Facts := { date := 19901231, event := some .merger, holder := some true, bonusParInCost := some false, bonusSource := some .revalUnspec }

/-- 92누4116-1 (선고 19921110). 파기환송(피고 상고 인용). 원심은 '소요된 금액'이 무상주를 포함한 총주식의 액면금액이라고 보아 처분을 위법하다고 했으나, 대법원은 실제로 지출한 금액을 뜻하고 자본준비금이나 재평가적립금 자본전입 무상주의 액면가액은 포함되지 않는다고 하여 이 부분 원심을 파기했다. 판결은 자본준비금분과 재평가적립금분을 함께 판단했고, 여기서는 재원별로 쟁점 1(자본준비금 -/
def «92누4116-1» : Facts := { date := 19861231, event := some .merger, holder := some true, bonusParInCost := some false, stockValuation := some .par, bonusSource := some .capitalReserve }

/-- 92누4116-2 (선고 19921110). 파기환송(피고 상고 인용). 쟁점 1과 같은 판단이다. 재평가적립금 자본전입 무상주의 액면금액까지 취득비용으로 인정한 원심은 법인합병 시 의제배당소득금액 산정에 관한 법리를 오해한 것이라고 했다. 사실: 합병회사가 1986.12.31. 피합병회사를 흡수합병하며 구주(액면 500원) 1주에 합병신주(액면 500원) 1주씩을 교부했고, 원고는 구주 320,00 -/
def «92누4116-2» : Facts := { date := 19861231, event := some .merger, holder := some true, bonusParInCost := some false, stockValuation := some .par, bonusSource := some .revalUnspec }

/-- 92누4116-3 (선고 19921110). 이익준비금 자본전입 무상주는 자본전입을 결정한 날에 이미 액면금액이 의제배당소득으로 확정되어 과세대상이 되므로, 합병 의제배당소득금액을 계산할 때 그 액면금액을 구주의 취득비용으로 공제해야 하고, 과세관청이 그 무상주 가액에 별도로 의제배당 과세를 하지 않았더라도 달라지지 않는다고 했다. 이 부분에 관한 한 액면금액을 취득비용으로 인정한 원심의 판단 결과는 -/
def «92누4116-3» : Facts := { date := 19861231, event := some .merger, holder := some true, bonusUntaxed := some false, bonusParInCost := some false, stockValuation := some .par, bonusSource := some .earned }

/-- 93누12961-1 (선고 19941104). 상고기각(원고 패소 확정). 합병법인이 발행하는 신주는 피합병법인의 순자산가액 상당의 자본액 증가를 전제로 발행되는 것이 원칙이어서 교부되는 신주의 가액은 순자산가액을 나타내는 액면금액에 의한 가액임이 명백하므로, 주식 가액을 액면금액으로 계산하도록 한 시행령 제50조 제1항 제1호는 소득세법 제7조, 국세기본법 제14조 제2항의 실질과세원칙에 위반되지 않 -/
def «93누12961-1» : Facts := { date := 19941104, event := some .merger, stockValuation := some .par }

theorem «90누2154-1_ok» : calibrated «90누2154-1» = lawful := by decide
theorem «91누9886-1_fail» : calibrated «91누9886-1» ≠ lawful := by decide
theorem «91누9916-1_fail» : calibrated «91누9916-1» ≠ lawful := by decide
theorem «91누9824-1_fail» : calibrated «91누9824-1» ≠ lawful := by decide
theorem «92누4116-1_fail» : calibrated «92누4116-1» ≠ lawful := by decide
theorem «92누4116-2_fail» : calibrated «92누4116-2» ≠ lawful := by decide
theorem «92누4116-3_ok» : calibrated «92누4116-3» = unlawful := by decide
theorem «93누12961-1_fail» : calibrated «93누12961-1» ≠ lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «90누2154-1_literal_fails» : literal «90누2154-1» ≠ lawful := by decide
theorem «91누9886-1_literal_fails» : literal «91누9886-1» ≠ lawful := by decide
theorem «91누9916-1_literal_fails» : literal «91누9916-1» ≠ lawful := by decide
theorem «91누9824-1_literal» : literal «91누9824-1» = lawful := by decide
theorem «92누4116-1_literal_fails» : literal «92누4116-1» ≠ lawful := by decide
theorem «92누4116-2_literal_fails» : literal «92누4116-2» ≠ lawful := by decide
theorem «92누4116-3_literal» : literal «92누4116-3» = unlawful := by decide
theorem «93누12961-1_literal_fails» : literal «93누12961-1» ≠ lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("90누2154-1", «90누2154-1», lawful),
  ("91누9886-1", «91누9886-1», lawful),
  ("91누9916-1", «91누9916-1», lawful),
  ("91누9824-1", «91누9824-1», lawful),
  ("92누4116-1", «92누4116-1», lawful),
  ("92누4116-2", «92누4116-2», lawful),
  ("92누4116-3", «92누4116-3», unlawful),
  ("93누12961-1", «93누12961-1», lawful)
]

end VJK.PIT.Dividend.Holdout
