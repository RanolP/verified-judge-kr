import VerifiedJudgeKr.Gift.EstateBase

/-! # 상속세 과세가액 규칙의 일반 성질 -/

namespace VJK.Gift.EstateBase

/-! ## 제13조: 합산기간 -/

/-- 1999. 1. 1. 이후 증여분: 상속인 10년, 비상속인 5년. -/
example : literal { kind := .giftAdd, deathLo := 20150601, deathHi := 20150601, giftDate := some 20070301, doneeHeir := some true } = .lawful := by decide
example : literal { kind := .giftAdd, deathLo := 20150601, deathHi := 20150601, giftDate := some 20070301, doneeHeir := some false } = .unlawful := by decide
example : literal { kind := .giftAdd, deathLo := 20150601, deathHi := 20150601, giftDate := some 20050531, doneeHeir := some true } = .unlawful := by decide
/-- 1998. 12. 31. 이전 증여분은 상속개시가 그 뒤여도 종전 5년·3년(법률 제5582호 부칙 제4항). -/
example : literal { kind := .giftAdd, deathLo := 20030601, deathHi := 20030601, giftDate := some 19970301, doneeHeir := some true } = .unlawful := by decide
example : literal { kind := .giftAdd, deathLo := 20030601, deathHi := 20030601, giftDate := some 19981201, doneeHeir := some true } = .lawful := by decide
example : literal { kind := .giftAdd, deathLo := 20030601, deathHi := 20030601, giftDate := some 19981201, doneeHeir := some false } = .unlawful := by decide
/-- 수증자가 상속인인지 모르면 짧은 기간 안은 가산, 긴 기간 밖은 불가, 그 사이는 판결의 판단에 따른다. -/
example : literal { kind := .giftAdd, deathLo := 20150601, deathHi := 20150601, giftDate := some 20120301 } = .lawful := by decide
example : literal { kind := .giftAdd, deathLo := 20150601, deathHi := 20150601, giftDate := some 20040301 } = .unlawful := by decide
/-- 증여 사실이 인정되지 않거나 제13조 제3항의 재산이면 가산할 수 없다. 비거주자는 국내 재산 증여만. -/
example : literal { kind := .giftAdd, giftProven := some false } = .unlawful := by decide
example : literal { kind := .giftAdd, excluded := some true } = .unlawful := by decide
example : literal { kind := .giftAdd, resident := some false, domestic := some false } = .unlawful := by decide
/-- 채무 등이 상속재산가액을 넘을 때 초과액을 없는 것으로 보는 것은 2013. 1. 1. 이후 상속개시분부터(제13조 제1항 후문). -/
example : literal { kind := .giftAdd, deathLo := 20121231, deathHi := 20121231, deficit := some true, floored := some true } = .unlawful := by decide
example : literal { kind := .giftAdd, deathLo := 20130101, deathHi := 20130101, deficit := some true, floored := some true } = .lawful := by decide
example : literal { kind := .giftAdd, deathLo := 20100101, deathHi := 20141231, deficit := some true, floored := some true } = .undetermined := by decide

/-! ## 제15조: 추정상속재산 -/

/-- 1년 이내 2억 원 이상. 2년 이내 5억 원 기준은 2000. 1. 1. 이후 상속개시분부터. -/
example : literal { kind := .presumed, deathLo := 20100501, deathHi := 20100501, amt1y := some 199999999, usageClear := some false } = .undetermined := by decide
example : literal { kind := .presumed, deathLo := 20100501, deathHi := 20100501, amt1y := some 150000000, amt2y := some 480000000, usageClear := some false } = .unlawful := by decide
example : literal { kind := .presumed, deathLo := 20100501, deathHi := 20100501, amt1y := some 150000000, amt2y := some 500000000, usageClear := some false } = .lawful := by decide
example : literal { kind := .presumed, deathLo := 19990501, deathHi := 19990501, amt1y := some 150000000, amt2y := some 500000000, usageClear := some false } = .unlawful := by decide
/-- 예금 인출은 재입금액을 뺀 금액으로 본다(시행령 제11조 제1항 제2호). -/
example : literal { kind := .presumed, deathLo := 19980501, deathHi := 19980501, amt1y := some 700000000, back1y := some 550000000 } = .unlawful := by decide
/-- 입증되지 않은 금액이 '20%와 2억 원 중 적은 금액'에 못 미치면 추정하지 않는다(시행령 제11조 제4항). -/
example : literal { kind := .presumed, deathLo := 20100501, deathHi := 20100501, amt1y := some 500000000, unexplained := some 99999999 } = .unlawful := by decide
example : literal { kind := .presumed, deathLo := 20100501, deathHi := 20100501, amt1y := some 500000000, unexplained := some 100000000 } = .lawful := by decide
/-- 2003. 1. 1. 이후 상속개시분은 그 기준금액을 뺀 금액까지만 산입할 수 있다. -/
example : literal { kind := .presumed, deathLo := 20100501, deathHi := 20100501, amt1y := some 500000000, unexplained := some 300000000, included := some 300000000 } = .unlawful := by decide
example : literal { kind := .presumed, deathLo := 20100501, deathHi := 20100501, amt1y := some 500000000, unexplained := some 300000000, included := some 200000000 } = .lawful := by decide
example : literal { kind := .presumed, deathLo := 20020501, deathHi := 20020501, amt1y := some 500000000, unexplained := some 300000000, included := some 300000000 } = .lawful := by decide
/-- 용도가 명백하다고 인정되면 추정하지 않는다. -/
example : literal { kind := .presumed, deathLo := 20100501, deathHi := 20100501, amt1y := some 500000000, usageClear := some true } = .unlawful := by decide

/-! ## 제14조: 공제 -/

/-- 존재가 인정되지 않는 채무는 공제하지 않고, 인정되는 채무의 공제를 부인하면 위법. -/
example : literal { kind := .deduction, item := some .debt, proven := some false } = .lawful := by decide
example : literal { kind := .deduction, item := some .debt, proven := some true } = .unlawful := by decide
/-- 처분이 이미 공제한 항목은 그 항목 때문에 위법해지지 않는다. -/
example : calibrated { kind := .deduction, item := some .debt, proven := some true, officeDeducted := some true } = .lawful := by decide
/-- 보증채무: 문언(literal)은 채무이면 공제, calibrated는 주채무자 변제불능이 인정될 때만. 인정 여부가 없으면 납세의무자 불이익. -/
example : literal { kind := .deduction, item := some .guaranty } = .unlawful := by decide
example : calibrated { kind := .deduction, item := some .guaranty } = .lawful := by decide
example : calibrated { kind := .deduction, item := some .guaranty, principalInsolvent := some true } = .unlawful := by decide
/-- 상속개시 뒤의 판결 확정은 부과처분 취소 사유가 아니라 후발적 경정청구 사유. -/
example : calibrated { kind := .deduction, item := some .guaranty, principalInsolvent := some false, laterFixed := some true } = .lawful := by decide
example : calibrated { kind := .deduction, item := some .guaranty, principalInsolvent := some false, laterFixed := some true, refusal := some true } = .unlawful := by decide
/-- 대출명의자가 피상속인이면 내부 사정으로 증명이 부정되어도 피상속인의 채무(calibrated). 통정허위표시면 아니다. -/
example : literal { kind := .deduction, item := some .debt, proven := some false, namedBorrower := some true } = .lawful := by decide
example : calibrated { kind := .deduction, item := some .debt, proven := some false, namedBorrower := some true } = .unlawful := by decide
example : calibrated { kind := .deduction, item := some .debt, namedBorrower := some true, sham := some true } = .lawful := by decide
/-- 증여채무는 합산기간 안에 진 것이면 공제하지 않는다. -/
example : literal { kind := .deduction, item := some .giftDebt, deathLo := 20150601, deathHi := 20150601, giftDate := some 20120301, doneeHeir := some false } = .lawful := by decide
example : literal { kind := .deduction, item := some .giftDebt, deathLo := 20150601, deathHi := 20150601, giftDate := some 20090301, doneeHeir := some false } = .unlawful := by decide
/-- 비거주자: 담보 종류는 버전별. 전세권·임차권·양도담보는 2004. 1. 1.부터, 동산·채권담보권은 2012. 6. 11.부터. 가압류는 담보가 아니다. -/
example : literal { kind := .deduction, resident := some false, item := some .debt, deathLo := 20030601, deathHi := 20030601, security := some .mortgage } = .unlawful := by decide
example : literal { kind := .deduction, resident := some false, item := some .debt, deathLo := 20030601, deathHi := 20030601, security := some .jeonse } = .lawful := by decide
example : literal { kind := .deduction, resident := some false, item := some .debt, deathLo := 20040101, deathHi := 20040101, security := some .jeonse } = .unlawful := by decide
example : literal { kind := .deduction, resident := some false, item := some .debt, deathLo := 20120610, deathHi := 20120610, security := some .movableSecurity } = .lawful := by decide
example : literal { kind := .deduction, resident := some false, item := some .debt, deathLo := 20200101, deathHi := 20200101, security := some .attachment } = .lawful := by decide
example : literal { kind := .deduction, resident := some false, item := some .debt, deathLo := 20200101, deathHi := 20200101, security := some .unsecured, businessBooks := some true } = .unlawful := by decide
example : literal { kind := .deduction, resident := some false, item := some .funeral } = .lawful := by decide
/-- 장례비용: 직접 비용은 500만~1천만 원, 2002. 1. 1. 이후 상속개시분은 봉안시설 등 500만 원까지 추가. -/
example : literal { kind := .deduction, item := some .funeral, deathLo := 20100501, deathHi := 20100501, funeralSpent := some 3000000, funeralAllowed := some 3000000 } = .unlawful := by decide
example : literal { kind := .deduction, item := some .funeral, deathLo := 20100501, deathHi := 20100501, funeralSpent := some 30000000, funeralAllowed := some 10000000 } = .lawful := by decide
example : literal { kind := .deduction, item := some .funeral, deathLo := 20100501, deathHi := 20100501, funeralSpent := some 30000000, shrineSpent := some 8000000, funeralAllowed := some 10000000 } = .unlawful := by decide
example : literal { kind := .deduction, item := some .funeral, deathLo := 20010501, deathHi := 20010501, funeralSpent := some 30000000, shrineSpent := some 8000000, funeralAllowed := some 10000000 } = .lawful := by decide

/-! ## 구 상속세법(1996. 12. 31. 이전 상속개시분): 기간·금액을 계산하지 않고 판결의 판단을 쓴다. -/
example : literal { kind := .giftAdd, deathLo := 19930601, deathHi := 19930601, giftDate := some 19890301, doneeHeir := some true, withinPeriod := some false } = .unlawful := by decide
example : literal { kind := .presumed, deathHi := 19961231, amt1y := some 80000000, thresholdMet := some true, usageClear := some false } = .lawful := by decide

end VJK.Gift.EstateBase
