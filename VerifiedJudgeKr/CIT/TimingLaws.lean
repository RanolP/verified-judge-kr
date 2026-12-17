import VerifiedJudgeKr.CIT.Timing

/-! # 손익 귀속시기 규칙의 일반 성질 -/

namespace VJK.CIT.Timing

/-- 권리 미확정 연도에 귀속시킨 처분은 위법. -/
example : literal { date := 20050101, fixed := some false } = .unlawful := by decide
/-- 납세자 주장 연도가 권리 미확정이면 그 귀속을 부인한 처분은 적법. -/
example : literal { date := 20050101, claimedYear := true, fixed := some false } = .lawful := by decide
/-- calibrated: 존중할 회계처리와 다른 연도에 귀속시킨 처분은 위법. -/
example : calibrated { date := 20050101, accounting := some true } = .unlawful := by decide
/-- calibrated: 장부 계상 없는 납세자 주장 연도(결산조정 손금)의 부인은 적법. -/
example : calibrated { date := 20050101, claimedYear := true, accounting := some false } = .lawful := by decide
example : literal { date := 20050101, claimedYear := true, accounting := some false } = .unlawful := by decide

end VJK.CIT.Timing
