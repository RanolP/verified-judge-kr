import VerifiedJudgeKr.CIT.Donation

/-! # 접대비·기부금 손금불산입 규칙의 일반 성질 -/

namespace VJK.CIT.Donation

/-- 거래처에 대한 무상 제공으로서 친목 목적이 인정되면 접대비. -/
example : calibrated { date := 20050101, claim := some .entertainment, gratuitous := some true, recipient := some .businessParty, goodwill := some true } = .lawful := by decide
/-- 불특정 다수에 대한 사은품은 구법 문언으로는 접대비, 보정 규칙으로는 광고선전비. -/
example : literal { date := 20050101, claim := some .entertainment, gratuitous := some true, recipient := some .publicAtLarge } = .lawful := by decide
example : calibrated { date := 20050101, claim := some .entertainment, gratuitous := some true, recipient := some .publicAtLarge } = .unlawful := by decide
/-- 2019년 이후 개시 사업연도의 문언은 상대방(업무 관련자)과 목적을 요건으로 적었다. -/
example : literal { date := 20210601, fyStart := some 20210101, claim := some .entertainment, gratuitous := some true, recipient := some .publicAtLarge } = .unlawful := by decide
/-- 판매부대비용·통상 비용·대가관계 있는 비용은 접대비가 아니다(보정 규칙). -/
example : calibrated { date := 20050101, claim := some .entertainment, recipient := some .businessParty, salesDirect := some true } = .unlawful := by decide
example : calibrated { date := 20050101, claim := some .entertainment, recipient := some .businessParty, gratuitous := some false } = .unlawful := by decide
/-- 통상 비용인지 판단이 남아 있으면 판단 유보. -/
example : calibrated { date := 20050101, claim := some .entertainment, ordinary := some .unresolved } = .undetermined := by decide

/-- 접대비 한도(2010 사업연도, 일반기업, 수입금액 200억 원): 1,200만 + 2,000만 + 100억 × 0.1% = 4,200만 원. -/
example : entLimit { date := 20101231, fyStart := some 20100101, revenue := some 20000000000 } = some 42000000 := by decide
/-- 2020년 개시분부터 중소기업 3,600만 원, 100억 원 이하 0.3%: 수입금액 50억 원이면 5,100만 원. -/
example : entLimit { date := 20201231, fyStart := some 20200101, revenue := some 5000000000, sme := some true } = some 51000000 := by decide
/-- 같은 중소기업·같은 수입금액이라도 2019년 개시분은 2,400만 + 1,000만 = 3,400만 원. -/
example : entLimit { date := 20191231, fyStart := some 20190101, revenue := some 5000000000, sme := some true } = some 34000000 := by decide
/-- 특수관계인 거래 수입금액분은 20%(2013년 개시분부터 10%). -/
example : entLimit { date := 20101231, fyStart := some 20100101, revenue := some 0, relatedRevenue := some 10000000000 } = some 16000000 := by decide
example : entLimit { date := 20141231, fyStart := some 20140101, revenue := some 0, relatedRevenue := some 10000000000 } = some 14000000 := by decide
/-- 한도초과액보다 많이 손금불산입하면 위법, 이내이면 적법. -/
example : calibrated { date := 20101231, fyStart := some 20100101, claim := some .entertainment, recipient := some .businessParty, goodwill := some true, spent := some 50000000, revenue := some 20000000000, disallowed := some 8000000 } = .lawful := by decide
example : calibrated { date := 20101231, fyStart := some 20100101, claim := some .entertainment, recipient := some .businessParty, goodwill := some true, spent := some 50000000, revenue := some 20000000000, disallowed := some 9000000 } = .unlawful := by decide
/-- 1998년까지 개시한 사업연도의 한도는 계산하지 않는다. -/
example : entLimit { date := 19981231, fyStart := some 19980101, revenue := some 20000000000 } = none := by decide

/-- 의제기부금: 시가 1,000원인 자산을 699원에 양도하면 정상가액(700원) 밖, 700원이면 안. -/
example : literal { date := 20050101, claim := some .nonDeductible, mode := some .lowSale, price := some 699, fmv := some 1000 } = .lawful := by decide
example : literal { date := 20050101, claim := some .nonDeductible, mode := some .lowSale, price := some 700, fmv := some 1000 } = .unlawful := by decide
/-- 높은 가액 매입: 1,300원까지는 정상가액 안. -/
example : literal { date := 20050101, claim := some .nonDeductible, mode := some .highPurchase, price := some 1300, fmv := some 1000 } = .unlawful := by decide
example : literal { date := 20050101, claim := some .nonDeductible, mode := some .highPurchase, price := some 1301, fmv := some 1000 } = .lawful := by decide
/-- 정당한 사유가 있거나 상대방이 특수관계자이면 기부금으로 의제하지 않는다. -/
example : literal { date := 20050101, claim := some .nonDeductible, mode := some .lowSale, price := some 100, fmv := some 1000, justified := some true } = .unlawful := by decide
example : literal { date := 20050101, claim := some .nonDeductible, mode := some .lowSale, price := some 100, fmv := some 1000, related := some true } = .unlawful := by decide
/-- 사업과 직접 관계가 있는 무상 지출은 기부금이 아니다. -/
example : literal { date := 20050101, claim := some .notDonation, gratuitous := some true, bizDirect := some true, donee := some .statutory } = .lawful := by decide
example : literal { date := 20050101, claim := some .notDonation, gratuitous := some true, bizDirect := some false, donee := some .statutory } = .unlawful := by decide
/-- 지정기부금 단체에 낸 기부금을 비지정기부금으로 전액 부인하면 위법. -/
example : literal { date := 20050101, claim := some .nonDeductible, gratuitous := some true, donee := some .designated } = .unlawful := by decide
/-- 기부금 한도: 법정기부금 100%(2006년 개시분부터 50%), 지정기부금 5%(2011년 지출분부터 10%). -/
example : donLimit { date := 20051231, fyStart := some 20050101, donee := some .statutory, incomeBase := some 1000000000 } = some 1000000000 := by decide
example : donLimit { date := 20061231, fyStart := some 20060101, donee := some .statutory, incomeBase := some 1000000000 } = some 500000000 := by decide
example : donLimit { date := 20101231, fyStart := some 20100101, donee := some .designated, incomeBase := some 1000000000 } = some 50000000 := by decide
example : donLimit { date := 20110101, fyStart := some 20110101, donee := some .designated, incomeBase := some 1000000000 } = some 100000000 := by decide
example : literal { date := 20120601, fyStart := some 20120101, claim := some .overLimit, gratuitous := some true, donee := some .designated, donated := some 150000000, incomeBase := some 1000000000, disallowed := some 50000000 } = .lawful := by decide
example : literal { date := 20120601, fyStart := some 20120101, claim := some .overLimit, gratuitous := some true, donee := some .designated, donated := some 150000000, incomeBase := some 1000000000, disallowed := some 60000000 } = .unlawful := by decide

end VJK.CIT.Donation
