import VerifiedJudgeKr.PIT.IncomeClass

/-! # 소득 구분 규칙의 일반 성질 -/

namespace VJK.PIT.IncomeClass

/-- 고용관계 없는 대가를 근로소득으로 과세하면 위법. -/
example : literal { date := 20100101, assessed := .employment, employmentRel := some false } = .unlawful := by decide

/-- 사업성이 있으면 기타소득·양도소득이 아니다. -/
example : literal { date := 20100101, assessed := .otherIncome, continuous := some true } = .unlawful := by decide
example : literal { date := 20100101, assessed := .capitalGain, continuous := some true } = .unlawful := by decide
example : literal { date := 20100101, assessed := .business, continuous := some true } = .lawful := by decide

/-- 열거되지 않은 소득은 기타소득이 아니다. -/
example : literal { date := 20100101, assessed := .otherIncome, listedOther := some false } = .unlawful := by decide

end VJK.PIT.IncomeClass
