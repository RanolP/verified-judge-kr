import VerifiedJudgeKr.CIT.BadDebt

/-! # 대손금·대손충당금 규칙의 일반 성질 -/

namespace VJK.CIT.BadDebt

/-- 가공채권은 대손금이 아니다. -/
example : literal { date := 20201231, disp := some .denyLoss, exists_ := some false, booked := some true } = .lawful := by decide
/-- 회수불능형 사유: 그 사업연도에 회수불능이 확정되고 손금으로 계상해야 한다(신법 문언). -/
example : literal { date := 20201231, disp := some .denyLoss, ground := some .insolvency, uncollectible := some true, booked := some true } = .unlawful := by decide
example : literal { date := 20201231, disp := some .denyLoss, ground := some .insolvency, uncollectible := some true, booked := some false } = .lawful := by decide
example : literal { date := 20201231, disp := some .denyLoss, ground := some .insolvency, uncollectible := some false, booked := some true } = .lawful := by decide
/-- 청구권 소멸형 사유(소멸시효 완성 등)는 계상하지 않아도 사유가 발생한 사업연도의 손금이다. -/
example : literal { date := 20201231, disp := some .denyLoss, ground := some .extinct, uncollectible := some true, booked := some false } = .unlawful := by decide
/-- 구법(1998년 이전)에는 계상 요건 문언이 없다. calibrated는 계상을 요구한다(2001두489, 2002두7227). -/
example : literal { date := 19981231, disp := some .denyLoss, ground := some .insolvency, uncollectible := some true, booked := some false } = .unlawful := by decide
example : calibrated { date := 19981231, disp := some .denyLoss, ground := some .insolvency, uncollectible := some true, booked := some false } = .lawful := by decide
/-- 부도 어음: 부도발생일부터 6개월이 지난 사업연도부터. 저당권이 있으면 제외. -/
example : plus6Months 20190815 = 20200215 := by decide
example : literal { date := 20191231, disp := some .denyLoss, ground := some .dishonor, dishonorDate := some 20190630, booked := some true } = .unlawful := by decide
example : literal { date := 20191231, disp := some .denyLoss, ground := some .dishonor, dishonorDate := some 20190815, booked := some true } = .lawful := by decide
example : literal { date := 20191231, disp := some .denyLoss, ground := some .dishonor, dishonorDate := some 20190630, mortgage := some true } = .lawful := by decide
/-- 소액 채권 한도는 사업연도에 따라 다르다(2만원 → 10만원 → 20만원 → 30만원). -/
example : literal { date := 20191231, disp := some .denyLoss, ground := some .small, amount := some 250000, dueDate := some 20190101 } = .lawful := by decide
example : literal { date := 20201231, disp := some .denyLoss, ground := some .small, amount := some 250000, dueDate := some 20190101 } = .unlawful := by decide
example : literal { date := 20201231, disp := some .denyLoss, ground := some .small, amount := some 250000, dueDate := some 20200901 } = .lawful := by decide
/-- 채무보증 구상채권: 예외 채무보증이 아니라고 판단되면 대손금에서 제외(1999년부터). -/
example : literal { date := 20201231, disp := some .denyLoss, ground := some .insolvency, uncollectible := some true, guarantee := some true, guaranteeExempt := some false } = .lawful := by decide
example : literal { date := 19961231, disp := some .denyLoss, ground := some .insolvency, uncollectible := some true, guarantee := some true, guaranteeExempt := some false } = .unlawful := by decide
example : literal { date := 20201231, disp := some .denyLoss, ground := some .insolvency, uncollectible := some true, guarantee := some true, guaranteeExempt := some false, guaranteeDate := some 19970501 } = .unlawful := by decide
/-- 특수관계인 업무무관 가지급금: 2020년 이전 대여분은 대손사유 발생 당시의 특수관계(2012두6247), 2021년 이후 대여분은 대여시점. -/
example : calibrated { date := 20191231, disp := some .denyLoss, loanDate := some 20150301, relatedAtLoan := some true, relatedAtLoss := some false, unrelatedBiz := some true } = .unlawful := by decide
example : literal { date := 20191231, disp := some .denyLoss, loanDate := some 20150301, relatedAtLoan := some true, relatedAtLoss := some false, unrelatedBiz := some true } = .lawful := by decide
example : calibrated { date := 20241231, disp := some .denyLoss, loanDate := some 20220301, relatedAtLoan := some true, relatedAtLoss := some false, unrelatedBiz := some true } = .lawful := by decide
example : calibrated { date := 20191231, disp := some .denyLoss, relatedAtLoan := some true, unrelatedBiz := some true } = .undetermined := by decide
/-- 익금산입 처분: 같은 사업연도에 대손금 요건을 갖추지 못하면 회수불능 주장만으로는 위법하지 않다. -/
example : calibrated { date := 20201231, disp := some .includeIncome, ground := some .insolvency, uncollectible := some true, booked := some false } = .lawful := by decide
example : calibrated { date := 20201231, disp := some .includeIncome, ground := some .insolvency, uncollectible := some true, booked := some true } = .unlawful := by decide
/-- 대손충당금 한도: 채권잔액 1%와 대손실적률 적용액 중 큰 금액(일반 법인). -/
example : limit { date := 20201231, lossAmount := some 30, prevBalance := some 1000 } 10000 = 300 := by decide
example : limit { date := 20201231 } 10000 = 100 := by decide
example : limit { date := 20001231, financial := some true } 10000 = 200 := by decide
example : limit { date := 20011231, financial := some true, regulator := some 500 } 10000 = 500 := by decide
example : literal { date := 20201231, disp := some .denyReserve, balance := some 10000, reserveBooked := some 250, allowed := some 100 } = .lawful := by decide
example : literal { date := 20201231, disp := some .denyReserve, balance := some 10000, reserveBooked := some 250, allowed := some 50 } = .unlawful := by decide
example : literal { date := 20201231, disp := some .denyReserve, balance := some 10000, reserveBooked := some 90, allowed := some 50 } = .unlawful := by decide
/-- 설정대상 채권이고 제외 채권도 아니며 한도초과도 아니면 대손충당금 손금불산입은 위법. -/
example : literal { date := 20201231, disp := some .denyReserve, claim := some .loan, relatedAtLoss := some false } = .unlawful := by decide
example : calibrated { date := 20201231, disp := some .denyReserve, claim := some .tortDamages } = .lawful := by decide
/-- 채권 포기로 본 처분: 포기의 의사표시가 없으면 위법. 대손충당금 설정만으로는 포기가 아니다(2008두2156). -/
example : literal { date := 20201231, disp := some .waiver, waived := some true } = .lawful := by decide
example : literal { date := 20201231, disp := some .waiver, waived := some false } = .unlawful := by decide
example : calibrated { date := 20201231, disp := some .waiver, reserveOnly := some true } = .unlawful := by decide

end VJK.CIT.BadDebt
