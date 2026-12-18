import VerifiedJudgeKr.Crim.DrunkDriving

/-! # 음주운전·음주측정거부 규칙의 일반 성질 -/

namespace VJK.Crim.DrunkDriving

/-- 0.04%: 2019. 6. 24.까지는 처벌 기준 미달, 2019. 6. 25.부터 처벌. -/
example : literal { date := 20190624, kind := .drunk, bacMilli := some 40 } = .unlawful := by decide
example : literal { date := 20190625, kind := .drunk, bacMilli := some 40 } = .lawful := by decide
/-- 도로 외의 곳(아파트 단지 내 등) 운전: 2011. 1. 24. 전에는 불성립, 이후 성립. -/
example : literal { date := 20110123, kind := .drunk, bacMilli := some 100, onRoad := some false } = .unlawful := by decide
example : literal { date := 20110124, kind := .drunk, bacMilli := some 100, onRoad := some false } = .lawful := by decide
/-- 기준치를 넘었다는 증명이 없으면(상승기 측정 등) 불성립. -/
example : literal { date := 20100101, kind := .drunk, bacProven := some false } = .unlawful := by decide
/-- 측정거부: 위법한 체포 중의 측정 요구에 불응한 것은 calibrated에서 불성립. -/
example : calibrated { date := 20100101, kind := .refusal, refused := some true, lawfulRequest := some false } = .unlawful := by decide
example : literal { date := 20100101, kind := .refusal, refused := some true, lawfulRequest := some false } = .lawful := by decide
/-- 측정거부죄는 1981. 4. 1.부터. -/
example : literal { date := 19800101, kind := .refusal, refused := some true } = .unlawful := by decide

end VJK.Crim.DrunkDriving
