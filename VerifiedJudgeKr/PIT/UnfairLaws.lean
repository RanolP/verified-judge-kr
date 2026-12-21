import VerifiedJudgeKr.PIT.Unfair

/-! # 소득세법 부당행위계산 부인 규칙의 일반 성질 -/

namespace VJK.PIT.Unfair

/-- 이자·근로소득은 부인 대상 소득으로 열거된 적이 없다. -/
example : literal { date := 19941231, income := some .interest, deal := some .lowProvision } = .unlawful := by decide
example : literal { date := 20200101, income := some .employment, deal := some .lowProvision } = .unlawful := by decide
/-- 배당소득: 2007년 전에는 대상이 아니고, 그 뒤는 출자공동사업자 배당인지 입력이 없어 판단 유보. -/
example : literal { date := 20060101, income := some .dividend } = .unlawful := by decide
example : literal { date := 20080101, income := some .dividend } = .undetermined := by decide

/-- 출자 법인의 지분 기준: 2002년까지 50%, 2003년부터 30%. -/
example : literal { date := 20020601, relation := some .corpShare, groupShareBp := some 4000 } = .unlawful := by decide
example : literal { date := 20030601, relation := some .corpShare, groupShareBp := some 4000 } = .lawful := by decide
/-- 구법 표기가 있으면 선고일이 아니라 그 개정 전 버전으로 본다. -/
example : literal { date := 20101125, lawBefore := some 20021230, relation := some .corpShare, groupShareBp := some 4000 } = .unlawful := by decide
/-- 본인이 주식을 소유하지 않은 법인: 문언은 합계만 보지만 calibrated는 특수관계를 부정한다(2009두4746).
2012. 2. 2. 이후(국세기본법 시행령 제1조의2)는 친족을 통한 출자도 포함하므로 다시 특수관계. -/
example : literal { date := 20020601, relation := some .corpShare, ownHolds := some false, groupShareBp := some 9900 } = .lawful := by decide
example : calibrated { date := 20020601, relation := some .corpShare, ownHolds := some false, groupShareBp := some 9900 } = .unlawful := by decide
example : calibrated { date := 20130601, relation := some .corpShare, ownHolds := some false, groupShareBp := some 9900 } = .lawful := by decide

/-- 3억원·5% 기준은 2007. 2. 28. 이후 거래에만: 시가 100억에 99억 양도(차액 1억, 1%)는 그 전이면 부인, 그 뒤면 부인 불가. -/
example : literal { date := 20070227, deal := some .lowTransfer, price := some 9900000000, marketValue := some 10000000000 } = .lawful := by decide
example : literal { date := 20070228, deal := some .lowTransfer, price := some 9900000000, marketValue := some 10000000000 } = .unlawful := by decide
/-- 차액 3억원 이상이면 5% 미만이어도 충족, 5% 이상이면 3억원 미만이어도 충족. -/
example : literal { date := 20100101, deal := some .lowTransfer, price := some 9700000000, marketValue := some 10000000000 } = .lawful := by decide
example : literal { date := 20100101, deal := some .lowTransfer, price := some 95000000, marketValue := some 100000000 } = .lawful := by decide
/-- 단가만 알면 3억원 기준을 계산할 수 없어 5% 미만일 때 판단 유보. -/
example : literal { date := 20100101, deal := some .lowTransfer, price := some 9900, marketValue := some 10000, unitOnly := true } = .undetermined := by decide
/-- 상장주식 양도는 2021. 2. 17.부터 기준 없음. -/
example : literal { date := 20210217, income := some .transfer, listed := some true, deal := some .lowTransfer, price := some 9900000000, marketValue := some 10000000000 } = .lawful := by decide
/-- 시가보다 높게 판 것은 저가양도가 아니다. 고가매입은 방향이 반대. -/
example : literal { date := 20050101, deal := some .lowTransfer, price := some 120, marketValue := some 100 } = .unlawful := by decide
example : literal { date := 20050101, deal := some .highPurchase, price := some 120, marketValue := some 100 } = .lawful := by decide

/-- 시가 증명이 없으면 위법, 심리미진이면 유보. 다만 다른 요건이 이미 불충족이면 위법. -/
example : literal { date := 20050101, deal := some .lowTransfer, market := some .notProven } = .unlawful := by decide
example : literal { date := 20050101, deal := some .lowTransfer, market := some .remanded } = .undetermined := by decide
example : literal { date := 20050101, deal := some .lowTransfer, market := some .remanded, relation := some .unrelated } = .unlawful := by decide
/-- 처분이 적용한 시가가 법원이 인정한 시가보다 높으면 (부인 요건은 갖추어도) 위법. -/
example : literal { date := 20090519, deal := some .lowTransfer, price := some 135000000, marketValue := some 360000000, assessedValue := some 3352392000 } = .unlawful := by decide
example : literal { date := 20090519, deal := some .lowTransfer, price := some 135000000, marketValue := some 360000000, assessedValue := some 360000000 } = .lawful := by decide

/-- 경제적 합리성, 공동사업장 제공은 calibrated만 본다. -/
example : literal { date := 20050101, deal := some .lowProvision, free := some true, rational := some true } = .lawful := by decide
example : calibrated { date := 20050101, deal := some .lowProvision, free := some true, rational := some true } = .unlawful := by decide
example : calibrated { date := 20050101, deal := some .lowProvision, free := some true, jointBusiness := some true } = .unlawful := by decide
/-- 직계존비속 거주 주택 무상 사용 제외는 2000. 1. 1.부터. -/
example : literal { date := 19991231, deal := some .lowProvision, free := some true, linealHome := some true } = .lawful := by decide
example : literal { date := 20000101, deal := some .lowProvision, free := some true, linealHome := some true } = .unlawful := by decide
/-- 영 제167조 제6항은 2004. 1. 1.부터, 부정한 방법이면 적용 배제 없음. -/
example : literal { date := 20050101, income := some .transfer, deal := some .lowTransfer, corpCleared := some true } = .unlawful := by decide
example : literal { date := 20030101, income := some .transfer, deal := some .lowTransfer, corpCleared := some true } = .lawful := by decide
example : literal { date := 20050101, income := some .transfer, deal := some .lowTransfer, corpCleared := some true, fraud := some true } = .lawful := by decide

/-- 증여 후 양도의 기간: 같은 증여·양도 간격(4년)이라도 양도일이 2006년이면 3년 밖, 2008년이면 5년 안. -/
example : literal { date := 20060601, deal := some .giftResale, giftDate := some 20020601, resale := some 20060601 } = .unlawful := by decide
example : literal { date := 20080601, deal := some .giftResale, giftDate := some 20040601, resale := some 20080601 } = .lawful := by decide
/-- 2023. 1. 1. 이후 증여는 10년, 그 전 증여는 5년. -/
example : literal { date := 20300601, deal := some .giftResale, giftDate := some 20230601, resale := some 20300601 } = .lawful := by decide
example : literal { date := 20290601, deal := some .giftResale, giftDate := some 20220601, resale := some 20290601 } = .unlawful := by decide
/-- 세액 비교: 수증자의 증여세+양도소득세가 증여자 직접 양도 시 세액보다 적어야 한다. -/
example : literal { date := 20150101, deal := some .giftResale, doneeTax := some 50000000, donorTax := some 46890663 } = .unlawful := by decide
/-- 실질귀속: 2010년 양도분부터는 문언, 그 전은 calibrated만. -/
example : literal { date := 20150101, deal := some .giftResale, proceedsToDonee := some true } = .unlawful := by decide
example : literal { date := 20050101, deal := some .giftResale, proceedsToDonee := some true } = .lawful := by decide
example : calibrated { date := 20050101, deal := some .giftResale, proceedsToDonee := some true } = .unlawful := by decide
/-- 이월과세 대상 증여는 제101조 제2항에서 제외. 1978. 12. 5. 전에는 조문이 없다. -/
example : literal { date := 20150101, deal := some .giftResale, carryover := some true } = .unlawful := by decide
example : literal { date := 19780101, deal := some .giftResale } = .unlawful := by decide

end VJK.PIT.Unfair
