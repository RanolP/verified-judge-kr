import VerifiedJudgeKr.CIT.Deduction

/-! # 손금 규칙의 일반 성질 -/

namespace VJK.CIT.Deduction

/-- 사업과 무관하거나 실제 지출이 없으면 손금이 아니다. -/
example : literal { date := 20100101, business := some false } = .notDeductible := by decide
example : literal { date := 20100101, spent := some false } = .notDeductible := by decide

/-- 손금불산입 규정에 해당하면 손금이 아니다. -/
example : literal { date := 20100101, expense := some .entertainment, disallowed := some true } = .notDeductible := by decide

/-- 위법 지출이라도 사회질서에 심히 반하지 않으면 손금(2008두7779). -/
example : literal { date := 20100101, expense := some .illegal, antiSocial := some false } = .deductible := by decide

/-- 통상성: 1999년 전 사업연도에는 literal이 요구하지 않는다. -/
example : literal { date := 19990630, ordinary := some false } = .deductible := by decide
example : calibrated { date := 19990630, ordinary := some false } = .notDeductible := by decide

end VJK.CIT.Deduction
