import VerifiedJudgeKr.PIT.Estimate

/-! # 추계과세 규칙의 일반 성질 -/

namespace VJK.PIT.Estimate

/-- 추계 사유가 부정되면 추계 처분은 위법. 세 호 가운데 하나가 인정되면 충족. -/
example : literal { booksMissing := some false } = .unlawful := by decide
example : literal { booksMissing := some false, falseByUsage := some true } = .lawful := by decide
/-- 소득세: 표준소득률은 2001년 귀속까지, 기준경비율은 2002년 귀속부터. -/
example : literal { date := some 20011231, tax := some .income, method := some .standardRate } = .lawful := by decide
example : literal { date := some 20021231, tax := some .income, method := some .standardRate } = .unlawful := by decide
example : literal { date := some 20011231, tax := some .income, method := some .baseExpenseRate } = .unlawful := by decide
example : literal { date := some 20021231, tax := some .income, method := some .baseExpenseRate } = .lawful := by decide
/-- 법인세: 2002. 1. 1. 이후 개시 사업연도부터 기준경비율. 12월 말 법인의 2002 사업연도에 표준소득률은 쓸 수 없다. -/
example : literal { date := some 20021231, tax := some .corporate, method := some .standardRate } = .unlawful := by decide
example : literal { date := some 20011231, tax := some .corporate, method := some .standardRate } = .lawful := by decide
/-- 단순경비율 적용대상자: 직전 과세기간 수입금액이 업종별 기준에 미달해야 한다(2008년부터 가목 6천만원). -/
example : literal { date := some 20101231, tax := some .income, method := some .simpleExpenseRate, industry := some .ga, prevRevenue := some 59999999 } = .lawful := by decide
example : literal { date := some 20101231, tax := some .income, method := some .simpleExpenseRate, industry := some .ga, prevRevenue := some 60000000 } = .unlawful := by decide
/-- 같은 6천만원이라도 2006~2007년(가목 7천2백만원)에는 대상자. 2002~2003년 나목은 9천만원. -/
example : literal { date := some 20071231, tax := some .income, method := some .simpleExpenseRate, industry := some .ga, prevRevenue := some 60000000 } = .lawful := by decide
example : literal { date := some 20031231, tax := some .income, method := some .simpleExpenseRate, industry := some .na, prevRevenue := some 90000000 } = .unlawful := by decide
/-- 신규 사업자는 대상자. 2019년 과세기간부터는 해당 과세기간 수입금액이 복식부기의무 기준(다목 7천5백만원) 미만이어야 한다. -/
example : literal { date := some 20181231, tax := some .income, method := some .simpleExpenseRate, industry := some .da, newBusiness := some true, curRevenue := some 100000000 } = .lawful := by decide
example : literal { date := some 20191231, tax := some .income, method := some .simpleExpenseRate, industry := some .da, newBusiness := some true, curRevenue := some 100000000 } = .unlawful := by decide
/-- 배제 사업자(제143조 제7항)는 2008년 과세기간부터 단순경비율을 쓸 수 없다. -/
example : literal { date := some 20081231, tax := some .income, method := some .simpleExpenseRate, excluded := some true } = .unlawful := by decide
/-- 법령에 없는 방법, 법령이 정한 내용과 다르게 적용한 방법은 위법. -/
example : literal { method := some .nonStatutory } = .unlawful := by decide
example : literal { method := some .standardRate, perStatute := some false } = .unlawful := by decide
/-- 당해 사업자 자료로 산정한 비율(제144조 제1항 제5호)은 1999년 귀속부터 열거되었다. -/
example : literal { date := some 19981231, tax := some .income, method := some .revenueOwnRatio } = .unlawful := by decide
example : literal { date := some 19991231, tax := some .income, method := some .revenueOwnRatio } = .lawful := by decide
/-- calibrated: 다른 증빙으로 실액을 계산할 수 있으면 추계할 수 없고, 같은 사실에서 실지조사 처분은 적법. -/
example : calibrated { byEstimate := some true, booksMissing := some true, otherEvidence := some true } = .unlawful := by decide
example : literal { byEstimate := some true, booksMissing := some true, otherEvidence := some true } = .lawful := by decide
example : calibrated { byEstimate := some false, booksMissing := some true, otherEvidence := some true } = .lawful := by decide
example : literal { byEstimate := some false, booksMissing := some true, otherEvidence := some true } = .unlawful := by decide
/-- calibrated: 실지조사와 추계의 혼합은 위법. -/
example : calibrated { mixed := some true } = .unlawful := by decide
/-- calibrated: 실지조사 시도 없이 한 추계는, 결정 불능이 명백한지에 따라 갈린다. -/
example : calibrated { booksMissing := some true, supplementTried := some false, clearlyFutile := some true } = .lawful := by decide
example : calibrated { booksMissing := some true, supplementTried := some false, clearlyFutile := some false } = .unlawful := by decide
example : calibrated { booksMissing := some true, supplementTried := some false } = .undetermined := by decide
/-- calibrated: 서면조사결정 대상 신고는 탈루·오류가 명백하지 않으면 추계도 실지조사 경정도 할 수 없다. -/
example : calibrated { writtenReview := some true, obviousError := some false } = .unlawful := by decide
example : calibrated { byEstimate := some false, writtenReview := some true, obviousError := some false } = .unlawful := by decide
/-- calibrated가 lawful이면 추계 처분에서는 literal도 lawful(calibrated는 추계 처분에 요건을 더할 뿐이다). 대표 사례. -/
example : calibrated { booksMissing := some true, method := some .peer } = .lawful
    ∧ literal { booksMissing := some true, method := some .peer } = .lawful := by decide

end VJK.PIT.Estimate
