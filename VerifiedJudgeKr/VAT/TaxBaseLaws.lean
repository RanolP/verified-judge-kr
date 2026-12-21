import VerifiedJudgeKr.VAT.TaxBase

/-! # 부가가치세 과세표준(공급가액) 규칙의 일반 성질 -/

namespace VJK.VAT.TaxBase

/-- 금전 외의 대가: 2012. 2. 2. 전에는 받은 현물의 가액으로 과세표준을 산정할 수 없고, 그 뒤에는 유사 거래 가격이 없으면 쓸 수 있다. -/
example : literal { date := 20110101, kind := some .nonMonetary, method := some .receivedValue, comparableExists := some false } = .unlawful := by decide
example : literal { date := 20120202, kind := some .nonMonetary, method := some .receivedValue, comparableExists := some false } = .lawful := by decide
example : literal { date := 20150101, kind := some .nonMonetary, method := some .receivedValue, comparableExists := some true } = .unlawful := by decide

/-- 시가: 감정가액은 2001년, 임대료 환산 산식은 2003년부터 시행령에 있다. calibrated는 그 전 공급분에도 합리적 평가가액을 받아들인다. -/
example : literal { date := 20001231, kind := some .nonMonetary, method := some .appraisal } = .unlawful := by decide
example : literal { date := 20010101, kind := some .nonMonetary, method := some .appraisal } = .lawful := by decide
example : literal { date := 20021231, kind := some .lowPrice, related := some true, undulyLow := some true, method := some .formula } = .unlawful := by decide
example : calibrated { date := 20021231, kind := some .lowPrice, related := some true, undulyLow := some true, method := some .formula } = .lawful := by decide
/-- 유사 거래 가격이 있으면 감정가액·산식으로 갈 수 없다. -/
example : calibrated { date := 20200101, kind := some .lowPrice, related := some true, undulyLow := some true, method := some .appraisal, comparableExists := some true } = .unlawful := by decide

/-- 부당하게 낮은 대가: 특수관계 요건은 2013. 7. 1.부터 법률 문언에 있다. calibrated는 그 전에도 요구한다. -/
example : literal { date := 20100101, kind := some .lowPrice, related := some false, undulyLow := some true } = .lawful := by decide
example : calibrated { date := 20100101, kind := some .lowPrice, related := some false, undulyLow := some true } = .unlawful := by decide
example : literal { date := 20130701, kind := some .lowPrice, related := some false, undulyLow := some true } = .unlawful := by decide
/-- 무상 용역: 2000. 1. 1.~2012. 6. 30. 공급분은 시가 과세 대상이 아니고, 2013. 7. 1.부터는 사업용 부동산 임대용역만 대상이다. -/
example : literal { date := 20050101, kind := some .lowPrice, goods := some false, gratuitous := some true, related := some true } = .unlawful := by decide
example : literal { date := 20120701, kind := some .lowPrice, goods := some false, gratuitous := some true, related := some true } = .lawful := by decide
example : literal { date := 20140101, kind := some .lowPrice, goods := some false, gratuitous := some true, related := some true, realEstateLease := some false } = .unlawful := by decide
/-- 무상 재화는 시기와 관계없이 시가. -/
example : literal { date := 20050101, kind := some .lowPrice, goods := some true, gratuitous := some true, related := some true } = .lawful := by decide

/-- 연체이자: 1998년까지 문언상 포함, 1999년은 한도(공급가액 × 1만분의 5 × 지연일수) 안만 제외, 2000년부터 제외. -/
example : literal { date := 19981231, kind := some .consideration, nature := some .lateInterest } = .lawful := by decide
example : calibrated { date := 19981231, kind := some .consideration, nature := some .lateInterest } = .unlawful := by decide
example : literal { date := 19990601, kind := some .consideration, nature := some .lateInterest, interestAmount := some 60000, interestBase := some 1000000, delayDays := some 100 } = .lawful := by decide
example : literal { date := 19990601, kind := some .consideration, nature := some .lateInterest, interestAmount := some 50000, interestBase := some 1000000, delayDays := some 100 } = .unlawful := by decide
example : literal { date := 20000101, kind := some .consideration, nature := some .lateInterest } = .unlawful := by decide

/-- 손해배상금 명목: 맞바꾼 재화 양도·용역 제공이 있으면 포함, 없으면 불포함. -/
example : literal { date := 20100101, kind := some .consideration, nature := some .damages, inExchange := some true } = .lawful := by decide
example : literal { date := 20100101, kind := some .consideration, nature := some .damages, inExchange := some false } = .unlawful := by decide

/-- 공공요금 대납: 세 요건 가운데 하나라도 빠지면 포함한다(calibrated). -/
example : calibrated { date := 20100101, kind := some .consideration, nature := some .costPass, customerBurden := some true, separatelyCollected := some true, atCost := some false } = .lawful := by decide

/-- 봉사료: 구분 기재하고 지급하면 제외, 자기 수입금액에 계상하면 포함. 1984. 10. 5. 전에는 제외 규정이 없다. -/
example : literal { date := 20100101, kind := some .consideration, nature := some .tip, tipStated := some true, tipPaid := some true } = .unlawful := by decide
example : literal { date := 20100101, kind := some .consideration, nature := some .tip, tipStated := some true, tipPaid := some true, tipBooked := some true } = .lawful := by decide
example : literal { date := 20100101, kind := some .consideration, nature := some .tip, tipStated := some true, tipPaid := some false } = .lawful := by decide
example : literal { date := 19840101, kind := some .consideration, nature := some .tip, tipStated := some true } = .lawful := by decide

/-- 약정기일 전 결제 할인: 2006년 공급분까지 공제하지 않고 2007년부터 제외. 장려금·대손금은 공제하지 않는다. -/
example : literal { date := 20061231, kind := some .reduction, reduction := some .earlyPayment } = .lawful := by decide
example : literal { date := 20070101, kind := some .reduction, reduction := some .earlyPayment } = .unlawful := by decide
example : calibrated { date := 20200101, kind := some .reduction, reduction := some .incentive } = .lawful := by decide
example : calibrated { date := 20200101, kind := some .reduction, reduction := some .badDebt } = .lawful := by decide
example : calibrated { date := 20200101, kind := some .reduction, reduction := some .returned } = .unlawful := by decide

/-- 과세기간: 6월 30일까지 제1기, 7월 1일부터 제2기. 공급 후 에누리는 사유가 생긴 과세기간에서 뺀다(calibrated). -/
example : periodOf 20050630 = 20051 := by decide
example : periodOf 20050701 = 20052 := by decide
example : calibrated { date := 20050601, kind := some .reduction, reduction := some .priceCut, afterSupply := some true, taxPeriod := some 20051, adjustDate := some 20050701 } = .lawful := by decide

/-- 보조금: 2013. 7. 1.부터는 공급과 직접 관련된 보조금은 제외하지 않는다. -/
example : calibrated { date := 20130630, kind := some .subsidy, supplierIsGrantee := some true, linkedToSupply := some true } = .unlawful := by decide
example : calibrated { date := 20130701, kind := some .subsidy, supplierIsGrantee := some true, linkedToSupply := some true } = .lawful := by decide

/-- 토지·건물 일괄 공급: 구분이 불분명하면 안분. 2019년부터는 구분했어도 안분계산액과 30% 이상 차이 나면 안분, 2022년부터 법령상 구분 등은 예외. -/
example : literal { date := 20180101, kind := some .landBuilding, splitStated := some true, declaredBuilding := some 60, apportionedBuilding := some 100 } = .unlawful := by decide
example : literal { date := 20190101, kind := some .landBuilding, splitStated := some true, declaredBuilding := some 70, apportionedBuilding := some 100 } = .lawful := by decide
example : literal { date := 20190101, kind := some .landBuilding, splitStated := some true, declaredBuilding := some 71, apportionedBuilding := some 100 } = .unlawful := by decide
example : literal { date := 20220101, kind := some .landBuilding, splitStated := some true, legalSplit := some true, declaredBuilding := some 50, apportionedBuilding := some 100 } = .unlawful := by decide
example : literal { date := 20211231, kind := some .landBuilding, splitStated := some true, legalSplit := some true, declaredBuilding := some 50, apportionedBuilding := some 100 } = .lawful := by decide

/-- 과세관청이 공급가액이 아니라고 본 경우에는 포함 여부 판단이 뒤집혀 적용된다. -/
example : calibrated { date := 20100101, kind := some .consideration, authorityIncludes := false, nature := some .importBase, customsCollected := some true } = .lawful := by decide
example : calibrated { date := 20100101, kind := some .consideration, nature := some .importBase, customsCollected := some true } = .unlawful := by decide

end VJK.VAT.TaxBase
