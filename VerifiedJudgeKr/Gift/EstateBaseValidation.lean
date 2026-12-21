import VerifiedJudgeKr.Gift.EstateBase

/-!
# 상속세 과세가액 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/inh13/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.EstateBase.Validation

open Verdict

/-- 2016두54275-1 (선고 20181213). 피상속인 소외 1은 2013. 2. 22. 사망하였고 그 아들 소외 2가 2008. 11. 21. 먼저 사망하여 원고 1, 2, 3이 대습상속인이 되었다. 대법원은 상속개시 당시 대습상속 요건을 갖추어 상속인이 된 이상 상속개시일 전 10년 이내 증여재산은 상속인에 대한 증여로 보아 과세가액에 포함되어야 한다며 같은 취지의 원심 판단을 정당하다고 하였다(상 -/
def «2016두54275-1» : Facts := { kind := .giftAdd, deathLo := 20130222, deathHi := 20130222, giftDate := some 20070810, doneeHeir := some true, withinPeriod := some true }

theorem «2016두54275-1_ok» : calibrated «2016두54275-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2016두54275-1_literal» : literal «2016두54275-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2016두54275-1", «2016두54275-1», lawful)
]

end VJK.Gift.EstateBase.Validation
