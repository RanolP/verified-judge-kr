import VerifiedJudgeKr.PIT.Basis

/-!
# 양도가액 산정 기준 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/pit96/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Basis.Validation

open Verdict

/-- 2013두9618-1 (선고 20150924). 원심은 기준시가 과세기준일을 관광지조성계획 변경승인고시일(2005. 8. 10.)로 보아 그 전에 취득한 이 사건 부동산은 구 조특법 제85조에 따라 기준시가로 산정해야 하므로 실지거래가액으로 산정한 처분이 위법하다고 했다. 대법원은 [별표 7] 제26호의 기준시가 과세기준일은 '관광지 지정일'(1983. 11. 28.경)로 보아야 하고 원고의 취득일은 그 -/
def «2013두9618-1» : Facts := { date := 20061229, assessed := .actual, decreeCase := some true }

theorem «2013두9618-1_ok» : calibrated «2013두9618-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2013두9618-1_literal» : literal «2013두9618-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2013두9618-1", «2013두9618-1», lawful)
]

end VJK.PIT.Basis.Validation
