import VerifiedJudgeKr.Labor.WageSettlement

/-! # 금품 청산 규칙의 일반 성질 -/

namespace VJK.Labor.WageSettlement

/-- 기본: 퇴직 근로자에게 14일 이내 미지급이면 성립. -/
example : literal { date := 20100101, kind := .wage, unpaid := some true } = .lawful := by decide
/-- 합의로 기일을 연장했으면 불성립. -/
example : literal { date := 20100101, kind := .wage, extension := some true } = .unlawful := by decide
/-- 반의사불벌: 2005. 7. 1. 이후 처벌불원이면 공소기각, 그 전에는 처벌. -/
example : literal { date := 20050701, kind := .wage, noPunishWish := some true } = .unlawful := by decide
example : literal { date := 20050630, kind := .wage, noPunishWish := some true } = .lawful := by decide
/-- 2026. 10. 8. 근로기준법 제109조② 삭제 뒤에는 처벌불원이어도 처벌. -/
example : literal { date := 20261008, kind := .wage, noPunishWish := some true } = .lawful := by decide
/-- 1980. 12. 31. 전 구법: 청산 요구가 없으면 불성립. -/
example : literal { date := 19800101, kind := .wage, demanded := some false } = .unlawful := by decide
example : literal { date := 19810101, kind := .wage, demanded := some false } = .lawful := by decide
/-- 지급의무를 다툴 만한 근거: calibrated만 고의 부정. -/
example : calibrated { date := 20100101, kind := .severance, disputeGround := some true } = .unlawful := by decide
example : literal { date := 20100101, kind := .severance, disputeGround := some true } = .lawful := by decide

end VJK.Labor.WageSettlement
