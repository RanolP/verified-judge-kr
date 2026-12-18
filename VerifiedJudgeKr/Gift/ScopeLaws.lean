import VerifiedJudgeKr.Gift.Scope

/-! # 증여세 과세대상 규칙의 일반 성질 -/

namespace VJK.Gift.Scope

/-- 포괄주의 전에는 민법상 증여도 개별 규정 충족도 아니면 무상 이전이라도 과세하지 않는다. -/
example : literal { date := 20000101, gratuitous := some true, civilGift := some false } = .unlawful := by decide
/-- 포괄주의 후에는 무상 이전이면 증여. -/
example : literal { date := 20050101, gratuitous := some true, civilGift := some false } = .lawful := by decide
/-- 2013년부터 개별 규정이 정하는 유형이면 그 요건을 못 갖추면 과세하지 않는다. -/
example : literal { date := 20140101, gratuitous := some true, specificRule := some true, specificMet := some false } = .unlawful := by decide
example : literal { date := 20100101, gratuitous := some true, specificRule := some true, specificMet := some false } = .lawful := by decide
/-- calibrated는 개별 규정 요건 충족이 확인되지 않으면 충족으로 보지 않는다. -/
example : calibrated { date := 20050101, gratuitous := some false, specificRule := some true } = .unlawful := by decide
example : literal { date := 20050101, gratuitous := some false, specificRule := some true } = .lawful := by decide
/-- 과세 제외면 위법. -/
example : literal { date := 20050101, gratuitous := some true, excluded := some true } = .unlawful := by decide

end VJK.Gift.Scope
