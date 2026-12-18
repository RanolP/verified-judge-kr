import VerifiedJudgeKr.PIT.Farm

/-! # 자경농지 감면 규칙의 일반 성질 -/

namespace VJK.PIT.Farm

/-- 8년 미만 경작이면 감면되지 않는다. -/
example : literal { date := 20100101, yearsX10 := some 79 } = .notQualifies := by decide
example : literal { date := 20100101, yearsX10 := some 80 } = .qualifies := by decide

/-- 1991년 전 양도분에는 재촌 요건이 없다. -/
example : literal { date := 19900101, yearsX10 := some 80, resident := some false } = .qualifies := by decide
example : literal { date := 19910101, yearsX10 := some 80, resident := some false } = .notQualifies := by decide

/-- 직접 경작하지 않았으면 어느 시기에도 감면되지 않는다. -/
example : literal { date := 20100101, yearsX10 := some 200, selfCultivation := some false } = .notQualifies := by decide
example : literal { date := 19800101, yearsX10 := some 200, selfCultivation := some false } = .notQualifies := by decide

end VJK.PIT.Farm
