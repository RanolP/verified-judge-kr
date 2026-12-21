import VerifiedJudgeKr.NTS.Notice

/-! # 납세고지의 방식과 하자 규칙의 일반 성질 -/

namespace VJK.NTS.Notice

/-- 다툼이 없는 고지는 적법. -/
example : literal { date := 20100101 } = .lawful := by decide
example : calibrated { date := 20100101 } = .lawful := by decide
/-- 조문이 열거한 기재사항(세율 등 산출근거, 납부장소)이 빠지면 두 규칙 모두 위법. -/
example : literal { date := 20100101, rate := some false } = .unlawful := by decide
example : calibrated { date := 20100101, place := some false } = .unlawful := by decide
/-- 고지서를 발부하지 않으면 소송상 지위가 무효확인이어도 위법. -/
example : calibrated { date := 20100101, issued := some false, posture := some .nullity } = .unlawful := by decide
/-- 공동상속인별 세액 미특정, 과세처분별 미구분, 계산명세서 미첨부는 `calibrated`에서만 위법. -/
example : literal { date := 20100101, perPerson := some .missing } = .lawful := by decide
example : calibrated { date := 20100101, perPerson := some .missing } = .unlawful := by decide
example : calibrated { date := 20100101, separate := some false } = .unlawful := by decide
example : calibrated { date := 20100101, special := some false } = .unlawful := by decide
/-- 하자의 치유: 사전 서면에 누락 사항이 제대로 기재되면 적법, 교부 사실만 인정되면 판단 유보, 교부 사실이 부정되면 위법. -/
example : calibrated { date := 20100101, rate := some false, priorGiven := some true, priorComplete := some true } = .lawful := by decide
example : calibrated { date := 20100101, rate := some false, priorGiven := some true } = .undetermined := by decide
example : calibrated { date := 20100101, rate := some false, priorGiven := some false, priorComplete := some true } = .unlawful := by decide
example : literal { date := 20100101, rate := some false, priorGiven := some true, priorComplete := some true } = .unlawful := by decide
/-- 기재사항 누락은 무효확인 소송에서는 처분을 무효로 만들지 않는다. 식별할 수 없는 납세의무자 표시는 예외. -/
example : calibrated { date := 20100101, rate := some false, posture := some .nullity } = .lawful := by decide
example : calibrated { date := 20100101, identifiable := some false, posture := some .nullity } = .unlawful := by decide
/-- 흡수·확정된 당초 처분의 고지 하자는 이 사건 처분의 위법사유가 아니다. -/
example : calibrated { date := 20100101, rate := some false, posture := some .prior } = .lawful := by decide
/-- 납부기한이 고지일 전이면 `calibrated`는 어느 버전에서나 위법. -/
example : calibrated { date := 20010914, dueDate := some 19990131 } = .unlawful := by decide
example : literal { date := 20010914, dueDate := some 19990131 } = .lawful := by decide
/-- 날수 계산: 2021. 1. 15.부터 30일째는 2021. 2. 14., 윤년 2024. 2. 10.부터 30일째는 2024. 3. 11. -/
example : dayNumber 20210214 = dayNumber 20210115 + 30 := by decide
example : dayNumber 20240311 = dayNumber 20240210 + 30 := by decide
example : dayNumber 20220101 = dayNumber 20211231 + 1 := by decide
/-- 현행 제6조(고지 2021. 1. 1. 이후 ∧ 성립 2020. 1. 1. 이후): 납부기한은 고지일부터 30일 이내. -/
example : literal { date := 20210115, accrual := some 20200630, dueDate := some 20210214 } = .lawful := by decide
example : literal { date := 20210115, accrual := some 20200630, dueDate := some 20210215 } = .unlawful := by decide
example : calibrated { date := 20210115, accrual := some 20200630, dueDate := some 20210215 } = .unlawful := by decide
/-- 2020. 1. 1. 전에 성립한 국세는 2021년 이후 고지해도 종전 제9조(부칙 제20조): 30일 범위가 요건이 아니다. -/
example : literal { date := 20210115, accrual := some 20191231, dueDate := some 20210315 } = .lawful := by decide
/-- 2021년 전 고지는 구법. -/
example : literal { date := 20201215, accrual := some 20200630, dueDate := some 20210315 } = .lawful := by decide
/-- 성립일을 모르고 30일을 넘으면 버전을 정할 수 없어 판단 유보. -/
example : literal { date := 20210115, dueDate := some 20210315 } = .undetermined := by decide
example : literal { date := 20210115, dueDate := some 20210201 } = .lawful := by decide
/-- 납부기한 뒤의 납부지연가산세: 2020. 1. 1. 이후 성립분은 고지서 없이 징수할 수 있다. 그 전 성립분은 아니다. -/
example : literal { date := 20220301, accrual := some 20210331, issued := some false, latePenaltyOnly := some true } = .lawful := by decide
example : literal { date := 20220301, accrual := some 20191231, issued := some false, latePenaltyOnly := some true } = .unlawful := by decide
example : literal { date := 20220301, issued := some false, latePenaltyOnly := some true } = .undetermined := by decide
example : literal { date := 20190301, issued := some false, latePenaltyOnly := some true } = .unlawful := by decide
/-- 국세환급금 환수 고지: 환수처분임과 사유를 알 수 있으면 계산내역이 없어도 적법, 알 수 없으면 위법. -/
example : calibrated { date := 20140101, recovery := some true, recoveryClear := some true, basis := some false } = .lawful := by decide
example : calibrated { date := 20140101, recovery := some true, recoveryClear := some false } = .unlawful := by decide

end VJK.NTS.Notice
