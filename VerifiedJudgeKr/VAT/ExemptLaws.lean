import VerifiedJudgeKr.VAT.Exempt

/-! # 면세 규칙의 일반 성질 -/

namespace VJK.VAT.Exempt

/-- 범위 밖이면 과세. -/
example : literal { date := 20100101, inScope := some false } = .taxable := by decide

/-- 인가·허가 없는 교육 용역은 과세. -/
example : literal { date := 20100101, category := some .education, inScope := some true, licensed := some false } = .taxable := by decide

/-- 미용 성형은 2011. 7. 1.부터 과세. -/
example : literal { date := 20110630, category := some .medical, cosmetic := some true } = .exempt := by decide
example : literal { date := 20110701, category := some .medical, cosmetic := some true } = .taxable := by decide

/-- 별개의 독립된 공급이면 과세. -/
example : literal { date := 20100101, separate := some true } = .taxable := by decide

/-- calibrated: 부수성만 다툰 사건에서 부수 공급이 아니면 과세. -/
example : calibrated { date := 20100101, incidental := some false } = .taxable := by decide
example : literal { date := 20100101, incidental := some false } = .exempt := by decide

end VJK.VAT.Exempt
