import VerifiedJudgeKr.CIT.Disposition

/-! # 소득처분 규칙의 일반 성질 -/

namespace VJK.CIT.Disposition

/-- 사외유출이 아니면 유보 외의 처분은 위법하다. -/
example : literal { date := 20100101, disposition := .bonus, recipient := some .representative, outflow := some false } = .unlawful := by decide
example : literal { date := 20100101, disposition := .retained, outflow := some false } = .lawful := by decide

/-- 출자자에게 귀속되면 배당이고, 기타소득 처분은 위법하다. -/
example : literal { date := 20100101, disposition := .dividend, recipient := some .shareholder, outflow := some true } = .lawful := by decide
example : literal { date := 20100101, disposition := .otherIncome, recipient := some .shareholder, outflow := some true } = .unlawful := by decide

/-- 귀속 불분명이면 (실질적) 대표자 상여. -/
example : literal { date := 20100101, disposition := .bonus, recipient := some .unclear, outflow := some true } = .lawful := by decide
example : literal { date := 20100101, disposition := .bonus, recipient := some .unclear, outflow := some true, realRep := some false } = .unlawful := by decide

/-- 사업자 소득에 이미 포함되었으면 기타사외유출. -/
example : literal { date := 20100101, disposition := .otherOutflow, recipient := some .business, outflow := some true, alreadyTaxed := some false } = .unlawful := by decide

/-- calibrated는 사외유출이 확정되지 않은 사건을 판단 유보로 본다. -/
example : calibrated { date := 20100101, disposition := .bonus, recipient := some .representative } = .undetermined := by decide
example : literal { date := 20100101, disposition := .bonus, recipient := some .representative } = .lawful := by decide

end VJK.CIT.Disposition
