import VerifiedJudgeKr.Gift.Presumption

/-! # 증여추정(제44조·제45조) 규칙의 일반 성질 -/

namespace VJK.Gift.Presumption

/-! ## 제44조 -/

/-- 배우자·직계존비속에게 양도하면 추정된다. 대가 지급이 입증되면 적용하지 않는다(제3항 제5호). -/
example : literal { date := 20100301, ground := some .spouseTransfer, spouseOrLineal := some true } = .lawful := by decide
example : literal { date := 20100301, ground := some .spouseTransfer, considerationProven := some true } = .unlawful := by decide
example : literal { date := 20100301, ground := some .spouseTransfer, spouseOrLineal := some false } = .unlawful := by decide
/-- 경매·공매·파산 처분, 등기재산 교환은 적용 제외. -/
example : literal { date := 20100301, ground := some .spouseTransfer, disposal := some .auction } = .unlawful := by decide
example : literal { date := 20100301, ground := some .spouseTransfer, registeredExchange := some true } = .unlawful := by decide
/-- 코스닥 장내 처분은 2001년부터, 다자간매매체결회사는 2026년부터 제외 사유. -/
example : literal { date := 20001231, ground := some .spouseTransfer, disposal := some .kosdaqMarket } = .lawful := by decide
example : literal { date := 20010101, ground := some .spouseTransfer, disposal := some .kosdaqMarket } = .unlawful := by decide
example : literal { date := 20251231, ground := some .spouseTransfer, disposal := some .ats } = .lawful := by decide
example : literal { date := 20260101, ground := some .spouseTransfer, disposal := some .ats } = .unlawful := by decide
/-- 시간외시장 매매는 1999년부터 제외 사유가 아니다(제4호 단서). -/
example : literal { date := 19981231, ground := some .spouseTransfer, disposal := some .offHours } = .unlawful := by decide
example : literal { date := 19990101, ground := some .spouseTransfer, disposal := some .offHours } = .lawful := by decide
/-- 제2항: 양수일부터 3년 이내 재양도여야 한다. 양수일을 모르면 판단 유보. -/
example : literal { date := 20120510, ground := some .viaRelated, firstTransferDate := some 20090510 } = .lawful := by decide
example : literal { date := 20120511, ground := some .viaRelated, firstTransferDate := some 20090510 } = .unlawful := by decide
example : literal { date := 20120510, ground := some .viaRelated } = .undetermined := by decide
example : literal { date := 20120510, ground := some .viaRelated, firstTransferDate := some 20100101, intermediaryRelated := some false } = .unlawful := by decide
/-- 제2항 단서(2004. 1. 1. 이후 결정분): 소득세 합계가 증여세보다 크면 추정하지 않는다. -/
example : literal { date := 20120510, ground := some .viaRelated, firstTransferDate := some 20100101, incomeTaxSum := some 50000000, presumedGiftTax := some 40000000 } = .unlawful := by decide
example : literal { date := 20030510, ground := some .viaRelated, firstTransferDate := some 20020101, incomeTaxSum := some 50000000, presumedGiftTax := some 40000000 } = .lawful := by decide
example : literal { date := 20030510, assessDate := some 20040301, ground := some .viaRelated, firstTransferDate := some 20020101, incomeTaxSum := some 50000000, presumedGiftTax := some 40000000 } = .unlawful := by decide
/-- 원인행위가 무효이면 문언으로는 추정되지만 calibrated는 위법(2010두27189). -/
example : literal { date := 20041224, ground := some .spouseTransfer, transferVoid := some true } = .lawful := by decide
example : calibrated { date := 20041224, ground := some .spouseTransfer, transferVoid := some true } = .unlawful := by decide

/-! ## 제45조 -/

/-- 입증되지 않은 금액이 취득가액의 20%와 2억원 중 적은 금액에 미달하면 추정하지 않는다(영 제34조 제1항 단서). -/
example : literal { date := 20100301, ground := some .acquisitionFund, fundAmount := some 500000000, provenAmount := some 400000001 } = .unlawful := by decide
example : literal { date := 20100301, ground := some .acquisitionFund, fundAmount := some 500000000, provenAmount := some 400000000 } = .lawful := by decide
example : literal { date := 20100301, ground := some .acquisitionFund, fundAmount := some 2000000000, provenAmount := some 1800000001 } = .unlawful := by decide
example : literal { date := 20100301, ground := some .acquisitionFund, fundAmount := some 2000000000, provenAmount := some 1800000000 } = .lawful := by decide
/-- 1997. 11. 9.까지는 10억원 초과분에 5%이지만 2억원 상한이 먼저 걸려 결과는 같다(10억원의 20%가 이미 2억원). -/
example : belowSafeHarbor 19970601 1500000000 199999999 = true := by decide
example : belowSafeHarbor 19970601 900000000 180000000 = false := by decide
example : belowSafeHarbor 19970601 900000000 179999999 = true := by decide
/-- 전부 입증되면 추정하지 않는다. -/
example : literal { date := 20100301, ground := some .acquisitionFund, fundAmount := some 300000000, provenAmount := some 300000000 } = .unlawful := by decide
/-- 채무상환자금 추정과 제3항 금액 기준은 1999년부터. 하한은 3천만원, 2014. 2. 21.부터 5천만원. -/
example : literal { date := 19981231, ground := some .debtRepayment, sourceExplained := some false } = .unlawful := by decide
example : literal { date := 19990101, ground := some .debtRepayment, sourceExplained := some false } = .lawful := by decide
example : literal { date := 20140220, ground := some .acquisitionFund, tenYearTotal := some 40000000, sourceExplained := some false } = .lawful := by decide
example : literal { date := 20140221, ground := some .acquisitionFund, tenYearTotal := some 40000000, sourceExplained := some false } = .unlawful := by decide
/-- calibrated: 취득자에게 직업·재력이 있으면 추정 불가, 증여자 재력이 증명되지 않으면 추정 불가, 심리되지 않았으면 판단 유보(2008두20598). -/
example : literal { date := 20050301, ground := some .acquisitionFund, sourceExplained := some false, ownMeans := some true } = .lawful := by decide
example : calibrated { date := 20050301, ground := some .acquisitionFund, sourceExplained := some false, ownMeans := some true } = .unlawful := by decide
example : calibrated { date := 20050301, ground := some .acquisitionFund, sourceExplained := some false, ownMeans := some false, donorWealth := some false } = .unlawful := by decide
example : literal { date := 20050301, ground := some .acquisitionFund, sourceExplained := some false, ownMeans := some false } = .lawful := by decide
example : calibrated { date := 20050301, ground := some .acquisitionFund, sourceExplained := some false, ownMeans := some false } = .undetermined := by decide
example : calibrated { date := 20050301, ground := some .acquisitionFund, sourceExplained := some false, ownMeans := some false, donorWealth := some true } = .lawful := by decide

/-! ## 구 상속세법 시기(1997년 전) -/

/-- 문언 자료가 없어 literal은 판단 유보. calibrated는 판례 법리만으로 판단한다. -/
example : literal { date := 19950301, ground := some .acquisitionFund, sourceExplained := some false } = .undetermined := by decide
example : literal { date := 19950301, ground := some .spouseTransfer, considerationProven := some true } = .undetermined := by decide
example : calibrated { date := 19950301, ground := some .acquisitionFund, sourceExplained := some false, ownMeans := some false, donorWealth := some true } = .lawful := by decide
example : calibrated { date := 19950301, ground := some .acquisitionFund, sourceExplained := some true } = .unlawful := by decide
example : calibrated { date := 19950301, ground := some .spouseTransfer, considerationProven := some true } = .undetermined := by decide

/-- 출처가 전부 소명되었으면 취득자·증여자 쪽 사정과 무관하게 위법. -/
example : calibrated { date := 20050301, ground := some .acquisitionFund, sourceExplained := some true, ownMeans := some false, donorWealth := some true } = .unlawful := by decide
/-- 처분 근거를 모르면 판단 유보. -/
example : calibrated { date := 20050301, sourceExplained := some false } = .undetermined := by decide

end VJK.Gift.Presumption
