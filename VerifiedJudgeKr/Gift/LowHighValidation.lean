import VerifiedJudgeKr.Gift.LowHigh

/-!
# 저가양수·고가양도 증여 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/gift35/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.LowHigh.Validation

open Verdict

/-- 2015두52241-1 (선고 20160128). 원고 1(지분 약 10.6%)과 그 친족이 합계 약 76.8%를 보유한 회사의 임원인 소외 1은 '출자에 의하여 지배하고 있는 법인의 사용인'으로서 원고 1의 특수관계자에 해당한다. 이와 같이 본 원심을 지지하여 원고 1의 상고를 기각하였다. 상고심에서 다투어진 요건은 특수관계뿐이고 시가·대가 금액은 판결문에 나오지 않는다. -/
def «2015두52241-1» : Facts := { date := 20101230, direction := some .lowPurchase, related := some true }

/-- 2015두52241-2 (선고 20160128). 원고 2는 회사 주주가 아니었으므로, 원고 2의 친족들만 30% 이상 출자한 회사의 이사인 소외 2는 원고 2의 특수관계자가 아니다. 소외 2를 특수관계자로 본 원심은 시행령 제19조 제2항 제6호의 법리를 오해한 것이라 하여 원고 2 패소 부분을 파기환송하였다(대법원 법리 방향은 과세 불가). -/
def «2015두52241-2» : Facts := { date := 20101230, direction := some .lowPurchase, related := some false }

/-- 2017두61089-1 (선고 20180315). 거래가액(1주당 15,000원)을 시가로 볼 수 없다는 원심 판단은 수긍하였다. 그러나 차량대여사업 중단 예정, 회계법인 평가(1주당 18,884원)를 참고한 자유로운 협상 가능성, 양도인의 경제적 곤궁, 경영권 미수반 등에 비추어 정당한 사유가 있다고 볼 여지가 많은데도 정당한 사유가 없다고 본 원심은 법리오해·심리미진이라 하여 파기환송하였다(대법원 법리 -/
def «2017두61089-1» : Facts := { date := 20130228, direction := some .lowPurchase, price := some 15000, related := some false }

/-- 2017두57899-3 (선고 20190411). 원고(대표이사·최대주주)가 특수관계 없는 캐피탈사로부터 사채 발행 당일 권면가의 4.5%로 신주인수권을 매수하였다. 이 가격은 당시 신주인수권 프리미엄 기준(권면가의 4~5%)에 부합하고 행사가격도 객관적으로 정해졌으므로 거래의 관행상 정당한 사유가 없다고 볼 수 없다. 이렇게 보아 제35조 제2항 및 제42조 제1항 제3호로도 과세할 수 없다고 한 원심을 -/
def «2017두57899-3» : Facts := { date := 20110628, direction := some .lowPurchase, related := some false, justifiable := some true }

theorem «2015두52241-1_ok» : calibrated «2015두52241-1» = taxable := by decide
theorem «2015두52241-2_fail» : calibrated «2015두52241-2» ≠ notTaxable := by decide
theorem «2017두61089-1_ok» : calibrated «2017두61089-1» = undetermined := by decide
theorem «2017두57899-3_ok» : calibrated «2017두57899-3» = notTaxable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2015두52241-1_literal» : literal «2015두52241-1» = taxable := by decide
theorem «2015두52241-2_literal_fails» : literal «2015두52241-2» ≠ notTaxable := by decide
theorem «2017두61089-1_literal_fails» : literal «2017두61089-1» ≠ undetermined := by decide
theorem «2017두57899-3_literal» : literal «2017두57899-3» = notTaxable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2015두52241-1", «2015두52241-1», taxable),
  ("2015두52241-2", «2015두52241-2», notTaxable),
  ("2017두61089-1", «2017두61089-1», undetermined),
  ("2017두57899-3", «2017두57899-3», notTaxable)
]

end VJK.Gift.LowHigh.Validation
