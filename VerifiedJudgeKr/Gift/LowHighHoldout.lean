import VerifiedJudgeKr.Gift.LowHigh

/-!
# 저가양수·고가양도 증여 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/gift35/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.LowHigh.Holdout

open Verdict

/-- 77누223-1 (선고 19780822). 국세심판소 결정에 따라 수정된 평가액 1주당 1,691원의 주식을 그 70.96%인 1,200원에 매수한 것은 현저히 저렴한 가액의 대가로 양도받은 경우가 아니라고 본 원심을 지지하였다(대법원 1973. 3. 13. 선고 73누6 판결 따름). 원심이 개정 시행령 제41조 제1항을 설시한 것은 참고로 든 것에 불과하다. 금액은 주당 가액이고, 양도인은 원고 -/
def «77누223-1» : Facts := { date := 19730315, direction := some .lowPurchase, marketValue := some 1691, price := some 1200, related := some true, valueEstablished := some true }

/-- 85누801-1 (선고 19860121). 원고(대표이사)와 양도인(업무담당이사)은 4년여 동안 이사회 구성원으로 동일직장에 근무하여 친한 관계가 객관적으로 명백한 친지(특수관계자)이다. 시가 산정 자료가 없어 시행령 제5조 제5항에 따라 평가한 1주당 22,045원 6전의 약 68%인 15,000원에 양도한 것은 시행령 제41조의 70% 이하 가격이므로 증여세 부과처분이 적법하다고 본 원심을 지지 -/
def «85누801-1» : Facts := { date := 19800915, direction := some .lowPurchase, marketValue := some 22045, price := some 15000, related := some true, valueEstablished := some true }

/-- 86누318-2 (선고 19870120). 원고와 양도인은 같은 회사에 근무하였으나 서로 아는 처지에 불과하여 친한 사실이 객관적으로 명백하지 않으므로 특수관계자가 아니다. 이를 전제로 한 부과처분을 위법하다고 본 원심을 지지하였다. 양도일은 1982. 1.경으로만 나오고, 양도가액은 판결문에 없다. -/
def «86누318-2» : Facts := { date := 19870120, direction := some .lowPurchase, marketValue := some 1000, related := some false, valueEstablished := some true }

/-- 87누513-2 (선고 19880119). 제34조의2는 양도자와 양수자 본인 사이에 특수관계가 있는 경우에만 적용되므로, 미성년자 원고를 대리한 부(父)와 양도인 사이에 특수관계가 있더라도 양도인과 원고 사이의 특수관계로 볼 수 없다고 한 원심을 지지하여 피고의 상고를 기각하였다. -/
def «87누513-2» : Facts := { date := 19880119, direction := some .lowPurchase, related := some false }

/-- 88누2861-2 (선고 19900313). 원고와 양도인(상무이사)은 동일직장관계이나 현저히 저렴하게 양수도할 만큼 친한 사실이 객관적으로 명백하다는 입증이 없어 특수관계자가 아니다. 또한 주당 1,000원의 매매실례가 있어 보충적 평가에 의한 과세가 위법하다고 본 원심을 지지하였다(시가 산정 실패도 독립 사유). -/
def «88누2861-2» : Facts := { date := 19850911, direction := some .lowPurchase, marketValue := some 1000, price := some 1000, related := some false, valueEstablished := some false }

/-- 90누837-1 (선고 19900410). 양도인들은 주식 양도 시 이미 원고가 대표이사인 회사를 그만두어 같은 직장에 있지 않았고, 친한 사실이 객관적으로 명백하다는 증거도 없다. 따라서 특수관계를 전제로 한 증여세 부과처분이 위법하다고 본 원심을 지지하였다. -/
def «90누837-1» : Facts := { date := 19900410, direction := some .lowPurchase, related := some false }

/-- 91누7088-2 (선고 19920414). 원고가 소외 1에게 주식 12,000주를 1주당 5,000원에 양도하였다. 두 사람이 동일직장관계였음은 인정되나, 시가보다 현저히 높은 가액으로 양수할 정도로 친한 사실이 객관적으로 명백하다는 피고의 주장·입증이 없어 처분이 위법하다고 본 원심을 지지하였다. 금액은 주당 가액이고 시가는 판결문에 나오지 않는다. -/
def «91누7088-2» : Facts := { date := 19920414, direction := some .highSale, price := some 5000, related := some false }

/-- 92누5546-1 (선고 19920728). 양도인(이사)과 원고(대표이사의 아들, 같은 회사 직원)는 동일직장관계이나 현저히 저렴한 가격으로 양수도할 만큼 친한 사실이 객관적으로 명백하다는 증거가 없다. 따라서 과세처분이 위법하다고 본 원심을 지지하였다. 양도일·금액은 판결문에 나오지 않는다. -/
def «92누5546-1» : Facts := { date := 19920728, direction := some .lowPurchase, related := some false }

theorem «77누223-1_ok» : calibrated «77누223-1» = notTaxable := by decide
theorem «85누801-1_ok» : calibrated «85누801-1» = taxable := by decide
theorem «86누318-2_ok» : calibrated «86누318-2» = notTaxable := by decide
theorem «87누513-2_ok» : calibrated «87누513-2» = notTaxable := by decide
theorem «88누2861-2_ok» : calibrated «88누2861-2» = notTaxable := by decide
theorem «90누837-1_ok» : calibrated «90누837-1» = notTaxable := by decide
theorem «91누7088-2_ok» : calibrated «91누7088-2» = notTaxable := by decide
theorem «92누5546-1_ok» : calibrated «92누5546-1» = notTaxable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «77누223-1_literal» : literal «77누223-1» = notTaxable := by decide
theorem «85누801-1_literal» : literal «85누801-1» = taxable := by decide
theorem «86누318-2_literal» : literal «86누318-2» = notTaxable := by decide
theorem «87누513-2_literal» : literal «87누513-2» = notTaxable := by decide
theorem «88누2861-2_literal» : literal «88누2861-2» = notTaxable := by decide
theorem «90누837-1_literal» : literal «90누837-1» = notTaxable := by decide
theorem «91누7088-2_literal» : literal «91누7088-2» = notTaxable := by decide
theorem «92누5546-1_literal» : literal «92누5546-1» = notTaxable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("77누223-1", «77누223-1», notTaxable),
  ("85누801-1", «85누801-1», taxable),
  ("86누318-2", «86누318-2», notTaxable),
  ("87누513-2", «87누513-2», notTaxable),
  ("88누2861-2", «88누2861-2», notTaxable),
  ("90누837-1", «90누837-1», notTaxable),
  ("91누7088-2", «91누7088-2», notTaxable),
  ("92누5546-1", «92누5546-1», notTaxable)
]

end VJK.Gift.LowHigh.Holdout
