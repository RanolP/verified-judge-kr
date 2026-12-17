import VerifiedJudgeKr.PIT.Withholding

/-! # 원천징수의무 규칙의 일반 성질 -/

namespace VJK.PIT.Withholding

/-- 원천징수 대상이 아니거나, 지급자가 아니거나, 지급이 없으면 징수처분은 위법. -/
example : literal { date := 20100101, subject := some false } = .unlawful := by decide
example : literal { date := 20100101, payer := some false } = .unlawful := by decide
example : literal { date := 20100101, paid := some false } = .unlawful := by decide

/-- calibrated는 지급자가 확정되지 않으면 판단 유보. -/
example : calibrated { date := 20100101, subject := some true, paid := some true } = .undetermined := by decide
example : literal { date := 20100101, subject := some true, paid := some true } = .lawful := by decide

end VJK.PIT.Withholding
