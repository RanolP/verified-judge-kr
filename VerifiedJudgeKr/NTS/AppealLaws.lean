import VerifiedJudgeKr.NTS.Appeal

/-! # 조세 불복 전심절차·청구기간·제소기간 규칙의 일반 성질 -/

namespace VJK.NTS.Appeal

/-! ## 날짜 계산 -/

/-- 날 수 변환은 왕복한다(윤년 2월 말, 연말, 100년·400년 경계). -/
example : ofDays (toDays 20000229) = 20000229 := by decide
example : ofDays (toDays 19991231) = 19991231 := by decide
example : addDays 20080228 2 = 20080301 := by decide
example : addDays 21000228 1 = 21000301 := by decide
example : addDays 20261231 1 = 20270101 := by decide
/-- 요일: 1970. 1. 1.은 목요일(1), 2026. 12. 21.은 월요일(5). -/
example : weekday 19700101 = 1 := by decide
example : weekday 20261221 = 5 := by decide
/-- 초일불산입: 1997. 1. 23. 통지 → 60일째는 1997. 3. 24.(월요일). 그날까지는 기간 안, 다음 날은 밖. -/
example : claimOnTime [] 19970123 19970324 = true := by decide
example : claimOnTime [] 19970123 19970325 = false := by decide
/-- 말일이 일요일이면 다음 날까지: 2005. 3. 14. 통지 → 90일째 2005. 6. 12.(일) → 6. 13.까지. -/
example : claimOnTime [] 20050314 20050613 = true := by decide
example : claimOnTime [] 20050314 20050614 = false := by decide
/-- 말일이 토요일: 2006. 4. 28. 전에는 그날이 말일(2005. 6. 11.), 뒤에는 월요일까지(2006. 9. 2. → 9. 4.). -/
example : claimOnTime [] 20050313 20050613 = false := by decide
example : claimOnTime [] 20060604 20060904 = true := by decide
example : claimOnTime [] 20060604 20060905 = false := by decide
/-- 말일이 근로자의 날(2007. 5. 1.)이면 불복청구는 다음 날까지, 소 제기는 그날까지. -/
example : claimOnTime [] 20070131 20070502 = true := by decide
example : taxSuitOnTime [] 20070131 20070502 = false := by decide
/-- 말일이 성탄절이면 다음 날까지. 판결이 적은 공휴일(2010년 추석 연휴)도 넘긴다. -/
example : claimOnTime [] 20070926 20071226 = true := by decide
example : claimOnTime [] 20100624 20100924 = false := by decide
example : claimOnTime [20100922, 20100923] 20100624 20100924 = true := by decide
/-- 소 제기 말일이 토요일: 2008. 3. 21. 전에는 그날이 말일(2007. 12. 1.), 뒤에는 월요일까지(2008. 5. 24. → 5. 26.). -/
example : taxSuitOnTime [] 20070902 20071203 = false := by decide
example : taxSuitOnTime [] 20080224 20080526 = true := by decide
/-- 1999. 1. 1. 이후 제기분은 90일, 그 전은 60일. 종전 60일이 1998년 안에 끝난 처분은 90일로 되살아나지 않는다. -/
example : taxDays 19981201 19990105 = 90 := by decide
example : taxDays 19981001 19981215 = 60 := by decide
example : taxDays 19981001 19990105 = 60 := by decide

/-! ## 청구기간 -/

/-- 기한 당일 청구는 적법, 하루 늦으면 부적법(literal·calibrated 같음). -/
example : literal { date := some 20100105, tax := some .national, review := some true, claimBase := some 20100105, claimFiled := some 20100405 } = .lawful := by decide
example : literal { date := some 20100105, tax := some .national, review := some true, claimBase := some 20100105, claimFiled := some 20100406 } = .unlawful := by decide
example : calibrated { date := some 20100105, tax := some .national, review := some true, claimBase := some 20100105, claimFiled := some 20100406 } = .unlawful := by decide
/-- 기한연장 사유가 인정되면 사유 소멸일부터 14일 안의 청구는 적법, 인정되지 않으면 그대로 부적법. -/
example : literal { date := some 20100105, tax := some .national, review := some true, claimBase := some 20100105, claimFiled := some 20100510, extCause := some true, extEnd := some 20100503 } = .lawful := by decide
example : literal { date := some 20100105, tax := some .national, review := some true, claimBase := some 20100105, claimFiled := some 20100520, extCause := some true, extEnd := some 20100503 } = .unlawful := by decide
example : literal { date := some 20100105, tax := some .national, review := some true, claimBase := some 20100105, claimFiled := some 20100510, extCause := some false } = .unlawful := by decide
/-- 이의신청 재조사결정: calibrated는 후속 처분 통지일부터, literal은 결정 통지일부터 센다. -/
example : calibrated { date := some 20100105, tax := some .national, objection := some true, review := some true, claimReinvest := some true, claimBase := some 20100201, claimFollowup := some 20100601, claimFiled := some 20100801 } = .lawful := by decide
example : literal { date := some 20100105, tax := some .national, objection := some true, review := some true, claimReinvest := some true, claimBase := some 20100201, claimFollowup := some 20100601, claimFiled := some 20100801 } = .unlawful := by decide
/-- 통지일 없이 결정일만 있으면: 결정일 기준으로도 기한 안이면 적법, 넘으면 판단 유보. -/
example : literal { date := some 20100105, tax := some .national, review := some true, claimDecision := some 20100201, claimFiled := some 20100401 } = .lawful := by decide
example : literal { date := some 20100105, tax := some .national, review := some true, claimDecision := some 20100201, claimFiled := some 20100510 } = .undetermined := by decide

/-! ## 전심 경유 -/

/-- 국세는 전심 결정 없이 제소할 수 없다. -/
example : literal { date := some 20100105, tax := some .national, review := some false, tribunal := some false } = .unlawful := by decide
example : calibrated { date := some 20100105, tax := some .national, review := some false, tribunal := some false } = .unlawful := by decide
/-- 2000. 1. 1. 전에 불복을 시작한 사건은 심사청구와 심판청구를 모두, 그 뒤는 하나만 거치면 된다. -/
example : literal { date := some 19950301, tax := some .national, review := some true, tribunal := some false } = .unlawful := by decide
example : literal { date := some 20050301, tax := some .national, review := some true, tribunal := some false } = .lawful := by decide
/-- 기준일을 모르고 심사청구만 거쳤으면 어느 규정인지에 따라 답이 달라 판단 유보. -/
example : literal { tax := some .national, review := some true, tribunal := some false } = .undetermined := by decide
/-- 정당한 사유(calibrated): 본인이 관련 처분의 전심을 거치고 위법사유가 공통이면 생략 가능. literal에는 예외가 없다. -/
example : calibrated { date := some 20100105, tax := some .national, tribunal := some false, relatedExhausted := some true, relatedBy := some .self, commonGround := some true } = .lawful := by decide
example : literal { date := some 20100105, tax := some .national, tribunal := some false, relatedExhausted := some true, relatedBy := some .self, commonGround := some true } = .unlawful := by decide
/-- 타인이 별개 처분에 대해 거친 전심, 위법사유 공통이 인정되지 않은 전심, 각하된 전심은 정당한 사유가 아니다. -/
example : calibrated { date := some 20100105, tax := some .national, tribunal := some false, relatedExhausted := some true, relatedBy := some .otherPerson, commonGround := some true } = .unlawful := by decide
example : calibrated { date := some 20100105, tax := some .national, tribunal := some false, relatedExhausted := some true, relatedBy := some .self } = .unlawful := by decide
example : calibrated { date := some 20100105, tax := some .national, tribunal := some false, relatedExhausted := some false, relatedBy := some .self, commonGround := some true } = .unlawful := by decide
/-- 동일한 처분으로 동일한 의무를 지는 다른 납세의무자가 거친 전심은 정당한 사유가 된다. -/
example : calibrated { date := some 20100105, tax := some .national, tribunal := some false, relatedExhausted := some true, relatedBy := some .coObligor, commonGround := some true } = .lawful := by decide

/-! ## 제소기간 -/

/-- 국세 제소기간: 결정 통지일부터 90일(1998년까지 제소분은 60일). -/
example : literal { date := some 20100105, tax := some .national, tribunal := some true, suitBase := some 20100701, suitFiled := some 20100929 } = .lawful := by decide
example : literal { date := some 20100105, tax := some .national, tribunal := some true, suitBase := some 20100701, suitFiled := some 20100930 } = .unlawful := by decide
example : literal { date := some 19970105, tax := some .national, review := some true, tribunal := some true, suitBase := some 19970701, suitFiled := some 19970901 } = .unlawful := by decide
/-- 심사·심판 재조사결정 뒤의 제소기간: 2016년까지 제소분은 literal이 결정 통지일, calibrated가 후속 처분 통지일 기준. 2017년부터는 문언도 후속 처분 통지일 기준. -/
example : calibrated { date := some 20100105, tax := some .national, tribunal := some true, suitReinvest := some true, suitBase := some 20100701, suitFollowup := some 20101101, suitFiled := some 20110105 } = .lawful := by decide
example : literal { date := some 20100105, tax := some .national, tribunal := some true, suitReinvest := some true, suitBase := some 20100701, suitFollowup := some 20101101, suitFiled := some 20110105 } = .unlawful := by decide
example : literal { date := some 20170305, tax := some .national, tribunal := some true, suitReinvest := some true, suitBase := some 20170701, suitFollowup := some 20171101, suitFiled := some 20180105 } = .lawful := by decide
/-- 재조사 후속 처분에 대한 재청구: 2016년까지 제소분에서는 기간 진행을 막지 못하고, 2017년부터는 그 결정 통지일부터 90일. -/
example : calibrated { date := some 20100105, tax := some .national, tribunal := some true, suitReinvest := some true, suitFollowup := some 20101101, reclaim := some true, reclaimNotice := some 20110601, suitFiled := some 20110701 } = .unlawful := by decide
example : calibrated { date := some 20170305, tax := some .national, tribunal := some true, suitReinvest := some true, suitFollowup := some 20171101, reclaim := some true, reclaimNotice := some 20180601, suitFiled := some 20180701 } = .lawful := by decide
/-- 청구취지 변경: literal은 변경일 기준, calibrated는 위법사유가 공통된 처분으로 바로잡은 것이면 당초 제소일 기준. -/
example : calibrated { date := some 20100105, tax := some .national, review := some false, relatedExhausted := some true, relatedBy := some .self, commonGround := some true, suitBase := some 20100701, suitFiled := some 20100901, suitAmended := some 20110301 } = .lawful := by decide
example : calibrated { date := some 20100105, tax := some .national, tribunal := some true, suitBase := some 20100701, suitFiled := some 20100901, suitAmended := some 20110301 } = .unlawful := by decide

/-! ## 지방세 -/

/-- 구 지방세법 제78조 제2항이 있던 때: literal은 이의신청·심사청구를 요구, calibrated는 임의적 전치(위헌결정). -/
example : literal { tax := some .local, objection := some false, review := some false, known := some 19990301, suitFiled := some 19990401 } = .unlawful := by decide
example : calibrated { tax := some .local, objection := some false, review := some false, known := some 19990301, suitFiled := some 19990401 } = .lawful := by decide
/-- 제78조 제2항이 삭제된 뒤(2002~2020년 제소분)에는 literal도 임의적 전치. 전심이 없으면 처분을 안 날부터 90일, 처분일부터 1년. -/
example : literal { tax := some .local, objection := some false, known := some 20100301, suitFiled := some 20100401 } = .lawful := by decide
example : literal { tax := some .local, objection := some false, known := some 20100301, suitFiled := some 20100701 } = .unlawful := by decide
example : literal { tax := some .local, objection := some false, disposed := some 20090301, suitFiled := some 20100401 } = .unlawful := by decide
/-- 이의신청을 거쳤으면 결정서 송달일부터 90일. -/
example : literal { tax := some .local, objection := some true, known := some 20100301, suitBase := some 20100601, suitFiled := some 20100801 } = .lawful := by decide
/-- 2021. 1. 1. 이후 제소분은 심판청구를 거쳐야 한다(지방세기본법 제98조 제3항). -/
example : literal { tax := some .local, tribunal := some false, known := some 20210301, suitFiled := some 20210401 } = .unlawful := by decide
example : literal { tax := some .local, tribunal := some true, suitBase := some 20210301, suitFiled := some 20210401 } = .lawful := by decide

/-! ## 일반 -/

/-- 아무 다툼도 적히지 않으면 적법. -/
example : literal { tax := some .national } = .lawful := by decide
example : calibrated { } = .lawful := by decide

end VJK.NTS.Appeal
