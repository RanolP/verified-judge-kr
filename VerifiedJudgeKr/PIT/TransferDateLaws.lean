import VerifiedJudgeKr.PIT.TransferDate

/-! # 양도·취득의 시기 규칙의 일반 성질 -/

namespace VJK.PIT.TransferDate

/-- 원칙: 대금청산일. 처분이 계약일을 시기로 보았으면 위법, 청산일로 보았으면 적법. -/
example : literal { date := 20050601, txn := some .sale, contract := some 20050301, paid := some 20050601, taxDate := some 20050301 } = .unlawful := by decide
example : literal { date := 20050601, txn := some .sale, paid := some 20050601, taxDate := some 20050601 } = .lawful := by decide
/-- 제2호: 대금청산 전에 등기하면 등기접수일. -/
example : (timing false { date := 20050501, txn := some .sale, paid := some 20050601, reg := some 20050501 }).date = some 20050501 := by decide
/-- 제1호의 버전: 청산일이 불분명하면 2001년까지는 잔금약정일(등기접수일까지 1월 초과면 접수일), 2002년부터 등기접수일. -/
example : (timing false { date := 19950310, txn := some .sale, payUnclear := some true, balanceDue := some 19950301, reg := some 19950320 }).date = some 19950301 := by decide
example : (timing false { date := 19950310, txn := some .sale, payUnclear := some true, balanceDue := some 19950301, reg := some 19950410 }).date = some 19950410 := by decide
example : (timing false { date := 20030310, txn := some .sale, payUnclear := some true, balanceDue := some 20030301, reg := some 20030320 }).date = some 20030320 := by decide
/-- 1983~1988년 계약분: 등기원인일. 원인일부터 접수일까지 1월을 넘으면 접수일(12월은 해를 넘긴다). -/
example : (timing false { date := 19871220, txn := some .sale, payUnclear := some true, regCause := some 19871215, reg := some 19880110 }).date = some 19871215 := by decide
example : (timing false { date := 19871220, txn := some .sale, payUnclear := some true, regCause := some 19871215, reg := some 19880120 }).date = some 19880120 := by decide
/-- 1982. 12. 31. 이전 양도: 중도금 영수일. 법인 현물출자는 계약일. -/
example : (timing false { date := 19800601, txn := some .sale, firstPart := some 19800501, paid := some 19800601 }).date = some 19800501 := by decide
example : (timing true { date := 19800601, txn := some .corpContribution, contract := some 19800401, effect := some 19800601 }).date = some 19800401 := by decide
/-- 장기할부조건의 수치: 1999. 5. 6.까지 3회 이상, 그 뒤 2회 이상. 기간은 1993년까지 2년, 그 뒤 1년 이상. -/
example : installment true { date := 19990401, nInst := some 2, firstPart := some 19990401, lastDue := some 20000401 } = false := by decide
example : installment true { date := 19990601, nInst := some 2, firstPart := some 19990601, lastDue := some 20000601 } = true := by decide
example : installment true { date := 19930601, nInst := some 3, delivery := some 19930601, lastDue := some 19950531 } = false := by decide
example : installment true { date := 19930601, nInst := some 3, delivery := some 19930601, lastDue := some 19950601 } = true := by decide
/-- 장기할부조건의 시기: 1999년까지 첫회 부불금 지급일, 2000년부터 등기접수일·인도일·사용수익일 중 빠른 날. -/
example : (timing true { date := 19970501, txn := some .sale, nInst := some 3, firstPart := some 19970501, lastDue := some 19990501, delivery := some 19970401 }).date = some 19970501 := by decide
example : (timing true { date := 20050401, txn := some .sale, nInst := some 3, firstPart := some 20050501, lastDue := some 20070501, delivery := some 20050401, reg := some 20070501 }).date = some 20050401 := by decide
/-- 최종 지급기일이 계약 당시 확정되지 않았으면 `calibrated`는 장기할부로 보지 않는다. `literal`은 실제 지급일로 채워 장기할부로 본다. -/
example : calibrated { date := 20061222, txn := some .sale, nInst := some 2, delivery := some 20000427, paid := some 20061222, dueFixed := some false, taxDate := some 20061222 } = .lawful := by decide
example : literal { date := 20061222, txn := some .sale, nInst := some 2, delivery := some 20000427, paid := some 20061222, dueFixed := some false, taxDate := some 20061222 } = .unlawful := by decide
/-- 자기가 건설한 건축물: 사용승인서 교부일, 그 전에 사실상 사용했으면 사용일, 무허가면 사용일. -/
example : (timing false { date := 20100101, txn := some .selfBuilt, completion := some 20050601, use := some 20050401 }).date = some 20050401 := by decide
example : (timing false { date := 20100101, txn := some .selfBuilt, completion := some 20050601 }).date = some 20050601 := by decide
example : (timing false { date := 20100101, txn := some .selfBuilt, noPermit := some true, use := some 20050701, completion := some 20050601 }).date = some 20050701 := by decide
/-- 미완성·미확정 자산: 대금청산일까지 완성되지 않았으면 완성일, 먼저 완성되었으면 대금청산일. -/
example : (timing false { date := 20100101, txn := some .sale, unfinished := some true, paid := some 20050101, completion := some 20060101 }).date = some 20060101 := by decide
example : (timing false { date := 20100101, txn := some .sale, unfinished := some true, paid := some 20070101, completion := some 20060101 }).date = some 20070101 := by decide
/-- 수용: 2010. 2. 18. 전 양도분은 원칙(대금청산일, 청산 전 등기면 등기접수일), 그 뒤는 세 날 중 빠른 날. -/
example : (timing false { date := 20050601, txn := some .expropriation, paid := some 20050601, expStart := some 20050501, reg := some 20050701 }).date = some 20050601 := by decide
example : (timing false { date := 20120601, txn := some .expropriation, paid := some 20120601, expStart := some 20120501, reg := some 20120701 }).date = some 20120501 := by decide
/-- 소유권 다툼으로 공탁된 보상금: 문언은 2015. 2. 3. 이후 양도분부터 판결 확정일, `calibrated`는 그 전에도. -/
example : (timing false { date := 20160601, txn := some .expropriation, paid := some 20140601, ownershipDispute := some true, suitFinal := some 20160601 }).date = some 20160601 := by decide
example : (timing false { date := 20120601, txn := some .expropriation, paid := some 20100601, ownershipDispute := some true, suitFinal := some 20120601 }).date = some 20100601 := by decide
example : (timing true { date := 20120601, txn := some .expropriation, paid := some 20100601, ownershipDispute := some true, suitFinal := some 20120601 }).date = some 20120601 := by decide
/-- 상속·증여는 상속개시일·증여받은 날, 환지는 환지 전 토지의 취득일. -/
example : (timing false { date := 20100101, txn := some .inheritance, succession := some 19990303, reg := some 20000101 }).date = some 19990303 := by decide
example : (timing false { date := 20100101, txn := some .replotting, priorAcq := some 19800101, reg := some 19950101 }).date = some 19800101 := by decide
/-- 기준일이 있으면 같은 쪽인지만 본다: 날짜가 달라도 둘 다 기준일 이후면 적법. -/
example : literal { date := 20050601, txn := some .sale, paid := some 20050601, taxDate := some 20050501, cutoff := some 20050101, taxSide := some .onOrAfter } = .lawful := by decide
/-- 처분이 본 시기를 모르면 판단 유보. -/
example : calibrated { date := 20050601, txn := some .sale, paid := some 20050601 } = .undetermined := by decide

end VJK.PIT.TransferDate
