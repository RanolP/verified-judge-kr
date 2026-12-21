import VerifiedJudgeKr.Gift.PublicInterest

/-! # 공익법인 출연재산 과세가액 불산입·사후관리 규칙의 일반 성질 -/

namespace VJK.Gift.PublicInterest

/-! ## 날짜 계산 -/
/-- 6개월 뒤 응당일, 말일 보정, 윤년. -/
example : addMonths 19970315 6 = 19970915 := by decide
example : addMonths 20080831 6 = 20090228 := by decide
example : addYears 20000229 3 = 20030228 := by decide
/-- 상속개시일이 속하는 달의 말일부터 6개월: 2009. 4. 22. 사망 → 2009. 10. 31., 2019. 8. 15. 사망 → 2020. 2. 29. -/
example : filingDeadline 20090422 false = 20091031 := by decide
example : filingDeadline 20190815 false = 20200229 := by decide
/-- 2009. 1. 1. 전 상속개시는 상속개시일부터 6월. 외국 주소는 9개월. -/
example : filingDeadline 20081215 false = 20090615 := by decide
example : filingDeadline 20100110 true = 20101031 := by decide

/-! ## 상속세 (제16조 제1항) -/
/-- 신고기한 당일 출연은 불산입, 다음 날 출연은 산입. -/
example : calibrated { ground := .inheritance, date := 20150310, deathDate := some 20150310, performDate := some 20150930 } = .unlawful := by decide
example : calibrated { ground := .inheritance, date := 20150310, deathDate := some 20150310, performDate := some 20151001 } = .lawful := by decide
/-- 약정만 기한 안에 있고 이행이 기한 뒤이면 `literal`은 불산입, `calibrated`는 산입 (2000두4156). -/
example : literal { ground := .inheritance, date := 20150310, deathDate := some 20150310, pledgeDate := some 20150601, performDate := some 20151201 } = .unlawful := by decide
example : calibrated { ground := .inheritance, date := 20150310, deathDate := some 20150310, pledgeDate := some 20150601, performDate := some 20151201 } = .lawful := by decide
/-- 이행이 없으면 `calibrated`는 산입. -/
example : calibrated { ground := .inheritance, date := 20150310, deathDate := some 20150310, pledgeDate := some 20150601, performed := some false } = .lawful := by decide
/-- 법령상·행정상 사유가 끝난 달의 말일부터 6개월까지 출연하면 불산입. 사유 종료일을 모르면 판단 유보. -/
example : calibrated { ground := .inheritance, date := 20150310, deathDate := some 20150310, performDate := some 20161130, delayLegal := some true, delayEnd := some 20160520 } = .unlawful := by decide
example : calibrated { ground := .inheritance, date := 20150310, deathDate := some 20150310, performDate := some 20161201, delayLegal := some true, delayEnd := some 20160520 } = .lawful := by decide
example : calibrated { ground := .inheritance, date := 20150310, deathDate := some 20150310, performDate := some 20161201, delayLegal := some true } = .undetermined := by decide
/-- 법령상·행정상 사유가 아닌 지연은 기한을 늦추지 않는다. -/
example : calibrated { ground := .inheritance, date := 20150310, deathDate := some 20150310, performDate := some 20161130, delayLegal := some false, delayEnd := some 20160520 } = .lawful := by decide
/-- 구 상속세법(1997. 1. 1. 전 상속개시): 피상속인의 출연에는 기한이 없다. 상속인의 출연은 6월 안이면 불산입, 넘으면 판단 유보. -/
example : calibrated { ground := .inheritance, date := 19950423, deathDate := some 19950423, decedentPledge := some true, performDate := some 19960223 } = .unlawful := by decide
example : calibrated { ground := .inheritance, date := 19950423, deathDate := some 19950423, decedentPledge := some true, performed := some false } = .lawful := by decide
example : calibrated { ground := .inheritance, date := 19950423, deathDate := some 19950423, decedentPledge := some false, performDate := some 19951023 } = .unlawful := by decide
example : calibrated { ground := .inheritance, date := 19950423, deathDate := some 19950423, decedentPledge := some false, performDate := some 19960223 } = .undetermined := by decide
/-- 상속인에게 귀속되면 산입. 출연 상대방이 공익법인등이 아니면 산입. -/
example : literal { ground := .inheritance, date := 20150310, performDate := some 20150501, reverted := some true } = .lawful := by decide
example : literal { ground := .inheritance, date := 20150310, performDate := some 20150501, publicEntity := some false } = .lawful := by decide

/-! ## 주식 (제16조 제2항, 제48조 제1항 단서) -/
/-- 5% 정확히는 초과가 아니다. 한 주라도 넘으면 초과. -/
example : literal { ground := .stock, date := 20050601, sharesSum := some 5000, sharesTotal := some 100000 } = .unlawful := by decide
example : literal { ground := .stock, date := 20050601, sharesSum := some 5001, sharesTotal := some 100000 } = .lawful := by decide
/-- 2008년 이후 성실공익법인등은 10%. 성격을 모르고 5%와 10% 사이이면 판단 유보. -/
example : literal { ground := .stock, date := 20100601, stakeBp := some 800, faithful := some true } = .unlawful := by decide
example : literal { ground := .stock, date := 20100601, stakeBp := some 800, faithful := some false } = .lawful := by decide
example : literal { ground := .stock, date := 20100601, stakeBp := some 800 } = .undetermined := by decide
example : literal { ground := .stock, date := 20100601, stakeBp := some 9000 } = .lawful := by decide
/-- 2018~2020년: 의결권 미행사·자선 목적 성실공익법인등 20%. 상호출자제한기업집단과 특수관계면 5%. -/
example : literal { ground := .stock, date := 20190601, stakeBp := some 1500, faithful := some true, conglomerate := some false, noVoteCharity := some true } = .unlawful := by decide
example : literal { ground := .stock, date := 20190601, stakeBp := some 1500, faithful := some true, conglomerate := some false, noVoteCharity := some false } = .lawful := by decide
example : literal { ground := .stock, date := 20190601, stakeBp := some 800, faithful := some true, conglomerate := some true } = .lawful := by decide
/-- 2021년 이후: 기본 10%, 제48조 제11항 요건을 못 갖추면 5%. -/
example : literal { ground := .stock, date := 20220601, stakeBp := some 800, faithful := some true, conglomerate := some false } = .unlawful := by decide
example : literal { ground := .stock, date := 20220601, stakeBp := some 800, faithful := some false, conglomerate := some false } = .lawful := by decide
/-- 2001년 이후: 출연자와 특수관계 없는 내국법인 주식 ∧ 기업집단과 무관 ∧ 주무부장관 인정이면 초과해도 산입하지 않는다. 2001년 전에는 그 단서가 없다. -/
example : literal { ground := .stock, date := 20030601, stakeBp := some 9000, issuerRelated := some false, conglomerate := some false, ministerApproved := some true } = .unlawful := by decide
example : literal { ground := .stock, date := 20000601, stakeBp := some 9000, issuerRelated := some false, conglomerate := some false, ministerApproved := some true } = .lawful := by decide
example : literal { ground := .stock, date := 20030601, stakeBp := some 9000, issuerRelated := some true, conglomerate := some false, ministerApproved := some true } = .lawful := by decide
/-- 구 상속세법 적용분은 판정하지 않는다. -/
example : literal { ground := .stock, date := 19950601, stakeBp := some 9000 } = .undetermined := by decide
/-- 주식 근거에서는 두 규칙이 같다. -/
example : calibrated { ground := .stock, date := 20050601, sharesSum := some 5001, sharesTotal := some 100000 } = .lawful := by decide

/-! ## 3년 내 사용 (제48조 제2항 제1호) -/
/-- 출연받은 날부터 3년이 되는 날 사용하면 위반이 아니고 다음 날이면 위반. -/
example : literal { ground := .notUsed, date := 20080101, receivedDate := some 20040310, useDate := some 20070310 } = .unlawful := by decide
example : literal { ground := .notUsed, date := 20080101, receivedDate := some 20040310, useDate := some 20070311 } = .lawful := by decide
/-- 기준일에 아직 3년이 지나지 않았으면 과세할 수 없다. -/
example : literal { ground := .notUsed, date := 20060101, receivedDate := some 20040310, used := some false } = .unlawful := by decide
/-- 용도 외 사용은 바로 과세. -/
example : calibrated { ground := .notUsed, date := 20060101, usedOutside := some true } = .lawful := by decide
/-- 부득이한 사유: `literal`은 주무부장관 인정이 있어야 제외, `calibrated`는 인정 여부를 묻지 않는다 (2011두25807). -/
example : literal { ground := .notUsed, date := 20080101, usedInTime := some false, obstacle := some true, recognized := some false } = .lawful := by decide
example : calibrated { ground := .notUsed, date := 20080101, usedInTime := some false, obstacle := some true, recognized := some false } = .unlawful := by decide
/-- 출연받을 때 알았던 장애는 인정이 있어도 `calibrated`에서 부득이한 사유가 아니다. 해소 후 다른 사유로 못 쓴 경우는 예외. -/
example : literal { ground := .notUsed, date := 20080101, usedInTime := some false, obstacle := some true, obstacleKnown := some true, recognized := some true } = .unlawful := by decide
example : calibrated { ground := .notUsed, date := 20080101, usedInTime := some false, obstacle := some true, obstacleKnown := some true, recognized := some true } = .lawful := by decide
example : calibrated { ground := .notUsed, date := 20080101, usedInTime := some false, obstacle := some true, obstacleKnown := some true, knownExcused := some true } = .unlawful := by decide
/-- 사유 소멸 후 3년(2011년 전 소멸)이 지나도록 쓰지 않으면 `calibrated`는 과세, `literal`은 제외 (2011두12580). -/
example : calibrated { ground := .notUsed, date := 20090601, used := some false, usedInTime := some false, obstacle := some true, recognized := some true, obstacleEnd := some 20060101 } = .lawful := by decide
example : literal { ground := .notUsed, date := 20090601, used := some false, usedInTime := some false, obstacle := some true, recognized := some true, obstacleEnd := some 20060101 } = .unlawful := by decide
example : calibrated { ground := .notUsed, date := 20080601, used := some false, usedInTime := some false, obstacle := some true, obstacleEnd := some 20060101 } = .unlawful := by decide
/-- 사용 불능이 확정되면 3년 전이라도 과세, 책임을 돌릴 수 없는 특별한 사정이 있으면 제외. -/
example : calibrated { ground := .notUsed, date := 20060601, used := some false, usedInTime := some false, obstacle := some true, obstacleEnd := some 20060101, impossible := some true } = .lawful := by decide
example : calibrated { ground := .notUsed, date := 20060601, used := some false, usedInTime := some false, obstacle := some true, impossible := some true, notAttributable := some true } = .unlawful := by decide
/-- 2011. 1. 1. 이후 출연받은 재산: 두 규칙 모두 사유 소멸 후 1년 이내 사용(법률 제10411호). 그 전에 출연받은 재산은 `calibrated` 3년. -/
example : calibrated { ground := .notUsed, date := 20190601, receivedDate := some 20120301, used := some false, usedInTime := some false, obstacle := some true, obstacleEnd := some 20180301 } = .lawful := by decide
example : calibrated { ground := .notUsed, date := 20190601, receivedDate := some 20100301, used := some false, usedInTime := some false, obstacle := some true, obstacleEnd := some 20180301 } = .unlawful := by decide
example : literal { ground := .notUsed, date := 20150601, used := some false, usedInTime := some false, obstacle := some true, recognized := some true, obstacleEnd := some 20130301 } = .lawful := by decide
example : calibrated { ground := .notUsed, date := 20150601, usedInTime := some false, obstacle := some true, obstacleEnd := some 20130301, useDate := some 20140301 } = .unlawful := by decide
/-- 보고하지 않았으면 제외되지 않는다. -/
example : calibrated { ground := .notUsed, date := 20080101, usedInTime := some false, obstacle := some true, reported := some false } = .lawful := by decide

/-! ## 운용소득 (영 제38조 제5항) -/
/-- 70% 기준: 운용소득 1억, 세금 2천만 → 기준금액 5,600만 원. -/
example : literal { ground := .income, date := 20051231, incomeContrib := some 100000000, incomeTax := some 20000000, incomeUsed := some 56000000 } = .unlawful := by decide
example : literal { ground := .income, date := 20051231, incomeContrib := some 100000000, incomeTax := some 20000000, incomeUsed := some 55999999 } = .lawful := by decide
/-- 사업연도에 따라 50%(2000. 1. 1. 전 개시), 80%(2022년 이후 개시). -/
example : literal { ground := .income, date := 19991231, incomeContrib := some 100, incomeUsed := some 50 } = .unlawful := by decide
example : literal { ground := .income, date := 20001231, incomeContrib := some 100, incomeUsed := some 69 } = .lawful := by decide
example : literal { ground := .income, date := 19981231, incomeContrib := some 100, incomeUsed := some 50 } = .unlawful := by decide
example : literal { ground := .income, date := 20231231, incomeContrib := some 100, incomeUsed := some 79 } = .lawful := by decide
/-- 출연재산과 무관한 수익사업 소득: `literal`(2012. 2. 2. 전)은 합산, `calibrated`는 제외 (2007두26711). 2012. 2. 2. 뒤에는 조문이 제외한다. -/
example : literal { ground := .income, date := 20031231, incomeContrib := some 100, incomeOther := some 900, incomeUsed := some 100 } = .lawful := by decide
example : calibrated { ground := .income, date := 20031231, incomeContrib := some 100, incomeOther := some 900, incomeUsed := some 100 } = .unlawful := by decide
example : literal { ground := .income, date := 20131231, incomeContrib := some 100, incomeOther := some 900, incomeUsed := some 100 } = .unlawful := by decide
/-- 운용소득을 공익목적사업 외에 쓰면 과세. -/
example : calibrated { ground := .income, date := 20031231, usedOutside := some true } = .lawful := by decide

/-! ## 매각대금, 자기내부거래, 이사 -/
/-- 3년 안 90%. 2000. 1. 1. 전 개시 매각 사업연도는 80%. 1년 30%·2년 60% 미달도 과세(가산세). -/
example : literal { ground := .sale, date := 20101231, proceeds := some 1000, used3 := some 900 } = .unlawful := by decide
example : literal { ground := .sale, date := 20101231, proceeds := some 1000, used3 := some 899 } = .lawful := by decide
example : literal { ground := .sale, date := 19981231, proceeds := some 1000, used3 := some 800 } = .unlawful := by decide
example : literal { ground := .sale, date := 20101231, proceeds := some 1000, used1 := some 299 } = .lawful := by decide
example : literal { ground := .sale, date := 20101231, proceeds := some 1000 } = .undetermined := by decide
/-- 출연자 등에게 사용·수익하게 하면 과세, 정상 대가면 제외. -/
example : literal { ground := .selfDealing, date := 20101231, relatedUser := some true } = .lawful := by decide
example : literal { ground := .selfDealing, date := 20101231, relatedUser := some true, fairPrice := some true } = .unlawful := by decide
example : literal { ground := .selfDealing, date := 20101231, relatedUser := some false } = .unlawful := by decide
/-- 이사 수의 5분의 1 초과: 이사 10명 중 2명은 초과 아님, 3명은 초과. 이사 3명이면 5명으로 보아 1명까지. -/
example : literal { ground := .director, date := 20101231, relatedDirectors := some 2, directors := some 10 } = .unlawful := by decide
example : literal { ground := .director, date := 20101231, relatedDirectors := some 3, directors := some 10 } = .lawful := by decide
example : literal { ground := .director, date := 20101231, relatedDirectors := some 1, directors := some 3 } = .unlawful := by decide
example : literal { ground := .director, date := 20101231, relatedDirectors := some 2, directors := some 3 } = .lawful := by decide
example : literal { ground := .director, date := 19981231, relatedDirectors := some 3, directors := some 3 } = .unlawful := by decide
/-- 공익법인등이 아니면 증여세 과세가액 불산입이 없다. -/
example : literal { ground := .gift, date := 20101231, publicEntity := some false } = .lawful := by decide
example : literal { ground := .gift, date := 20101231, publicEntity := some true } = .unlawful := by decide

end VJK.Gift.PublicInterest
