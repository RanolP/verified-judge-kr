import VerifiedJudgeKr.Admin.TaxAction

/-! # 조세소송의 대상 규칙의 일반 성질 -/

namespace VJK.Admin.TaxAction

/-- 경정이 없는 부과처분은 문언으로도 판례로도 대상이다. -/
example : literal { date := 20100101, act := some .assessment } = .lawful := by decide
example : calibrated { date := 20100101, act := some .assessment } = .lawful := by decide
/-- 존재하지 않는 처분을 다투면 두 규칙 모두 부적법. -/
example : literal { date := 20100101, act := some .assessment, actExists := some false } = .unlawful := by decide
example : calibrated { date := 20100101, act := some .refusal, basis := some .statute, actExists := some false } = .unlawful := by decide
/-- 증액경정 뒤의 당초 처분: 문언은 대상, 판례는 흡수되어 부적법. 별개 납세의무 단위면 흡수되지 않는다. -/
example : literal { date := 20050801, act := some .assessment, laterIncrease := some true } = .lawful := by decide
example : calibrated { date := 20050801, act := some .assessment, laterIncrease := some true } = .unlawful := by decide
example : calibrated { date := 20070306, act := some .assessment, laterIncrease := some true, separateUnit := some true } = .lawful := by decide
example : calibrated { date := 20070201, act := some .increase } = .lawful := by decide
/-- 감액경정: 결정 자체와 없어진 부분은 대상이 아니고 남은 부분이 대상. -/
example : calibrated { date := 20100101, act := some .decrease } = .unlawful := by decide
example : calibrated { date := 19980326, act := some .assessment, laterDecrease := some true, partCancelled := some true } = .unlawful := by decide
example : calibrated { date := 19980326, act := some .assessment, laterDecrease := some true, partCancelled := some false } = .lawful := by decide
/-- 거부: 문언은 1985. 10. 1.부터 대상, 판례는 신청권이 있어야 하고 근거가 확정되지 않으면 유보. -/
example : literal { date := 20060101, act := some .refusal, basis := some .absent } = .lawful := by decide
example : literal { date := 19850930, act := some .refusal } = .undetermined := by decide
example : calibrated { date := 20060101, act := some .refusal, basis := some .absent } = .unlawful := by decide
example : calibrated { date := 20060101, act := some .refusal, basis := some .recognized } = .lawful := by decide
example : calibrated { date := 20060101, act := some .refusal } = .undetermined := by decide
/-- 결손처분의 취소는 결손처분일이 2000. 1. 1. 전이면 처분, 이후면 처분이 아니다. 결손처분일을 모르면 취소일로만 판단한다. -/
example : calibrated { date := 20040101, act := some .writeoffCancel, writeoffDate := some 19991231 } = .lawful := by decide
example : calibrated { date := 20040101, act := some .writeoffCancel, writeoffDate := some 20000101 } = .unlawful := by decide
example : calibrated { date := 19990601, act := some .writeoffCancel } = .lawful := by decide
example : calibrated { date := 20040101, act := some .writeoffCancel } = .undetermined := by decide
example : calibrated { date := 20040101, act := some .writeoff } = .unlawful := by decide
/-- 소득금액변동통지: 법인에 대한 통지는 대상, 소득 귀속자에 대한 통지는 일반 기준. -/
example : calibrated { date := 20060420, act := some .incomeNotice, recipient := some .withholder } = .lawful := by decide
example : calibrated { date := 20060420, act := some .incomeNotice, recipient := some .earner } = .undetermined := by decide
example : calibrated { date := 20060420, act := some .incomeNotice, recipient := some .earner, internalStep := some true } = .unlawful := by decide
/-- 그 밖의 행위: 의무를 발생시키면 대상, 내부 절차에 그치면 대상 아님. -/
example : calibrated { date := 20100101, act := some .other, dutyArises := some true } = .lawful := by decide
example : calibrated { date := 20100101, act := some .other, internalStep := some true } = .unlawful := by decide
example : calibrated { date := 20100101, act := some .other } = .undetermined := by decide
/-- 세무조사결정은 대상, 공매통지·환급거부결정은 대상이 아니다. -/
example : calibrated { date := 20100101, act := some .auditDecision } = .lawful := by decide
example : calibrated { date := 20100101, act := some .auctionNotice } = .unlawful := by decide
example : calibrated { date := 20100101, act := some .refundDecision } = .unlawful := by decide

end VJK.Admin.TaxAction
