import VerifiedJudgeKr.PIT.Dividend

/-! # 배당소득·의제배당 규칙의 일반 성질 -/

namespace VJK.PIT.Dividend

/-- 자본준비금 전입: 1978. 12. 5. 전에는 의제배당, 그 뒤에는 아니다. -/
example : literal { date := 19781204, event := some .capitalization, source := some .capitalReserve } = .lawful := by decide
example : literal { date := 19781205, event := some .capitalization, source := some .capitalReserve } = .unlawful := by decide
/-- 이익잉여금 전입은 언제나 의제배당. -/
example : literal { date := 20200101, event := some .capitalization, source := some .earned } = .lawful := by decide
/-- 재평가적립금(토지분 아님): 1979년 과세, 1980~1990 제외, 1991~1994 '대통령령이 정하는 법인'만 제외, 1995년부터 제외. -/
example : literal { date := 19791231, event := some .capitalization, source := some .revalOther } = .lawful := by decide
example : literal { date := 19800101, event := some .capitalization, source := some .revalOther } = .unlawful := by decide
example : literal { date := 19920101, event := some .capitalization, source := some .revalOther, revalCorp := some false } = .lawful := by decide
example : literal { date := 19920101, event := some .capitalization, source := some .revalOther, revalCorp := some true } = .unlawful := by decide
example : literal { date := 19920101, event := some .capitalization, source := some .revalOther } = .undetermined := by decide
example : literal { date := 19950101, event := some .capitalization, source := some .revalOther, revalCorp := some false } = .unlawful := by decide
/-- 재평가적립금 토지분: 1998년까지 제외, 1999. 1. 1. 이후 전입분부터 과세. -/
example : literal { date := 19981231, event := some .capitalization, source := some .revalLand } = .unlawful := by decide
example : literal { date := 19990101, event := some .capitalization, source := some .revalLand } = .lawful := by decide
/-- 섞인 재평가적립금 일부 전입: literal은 1999년(안분 규정 없음) 판단 유보·2000년부터 과세, calibrated는 1999년에도 과세. -/
example : literal { date := 19990601, event := some .capitalization, source := some .revalMixed } = .undetermined := by decide
example : literal { date := 20000101, event := some .capitalization, source := some .revalMixed } = .lawful := by decide
example : calibrated { date := 19990601, event := some .capitalization, source := some .revalMixed } = .lawful := by decide
example : calibrated { date := 19981231, event := some .capitalization, source := some .revalMixed } = .unlawful := by decide
/-- 자기주식소각익: 1991년부터 제외 요건(2년 경과 등)을 충족하지 못하면 과세. -/
example : literal { date := 19900101, event := some .capitalization, source := some .treasuryCancelGain } = .unlawful := by decide
example : literal { date := 19910101, event := some .capitalization, source := some .treasuryCancelGain, reserveExcl := some false } = .lawful := by decide
example : literal { date := 19910101, event := some .capitalization, source := some .treasuryCancelGain, reserveExcl := some true } = .unlawful := by decide
/-- 자기주식 몫 초과배정: 1991년 전에는 근거가 없고, 초과 여부는 주식 수로 계산한다. -/
example : literal { date := 19901231, event := some .treasuryAllot, source := some .capitalReserve, treasuryHeld := some true, excess := some true } = .unlawful := by decide
example : literal { date := 19910101, event := some .treasuryAllot, source := some .capitalReserve, treasuryHeld := some true, allotted := some 110, proRata := some 100 } = .lawful := by decide
example : literal { date := 20050101, event := some .treasuryAllot, source := some .capitalReserve, treasuryHeld := some true, allotted := some 100, proRata := some 100 } = .unlawful := by decide
example : literal { date := 20050101, event := some .treasuryAllot, source := some .capitalReserve, treasuryHeld := some false, excess := some true } = .unlawful := by decide
/-- 감자: 받은 가액이 취득에 소요된 금액을 넘어야 한다(계산). -/
example : literal { date := 20050101, event := some .reduction, received := some 100, cost := some 100 } = .unlawful := by decide
example : literal { date := 20050101, event := some .reduction, received := some 101, cost := some 100 } = .lawful := by decide
/-- 주주가 아닌 자가 받은 것은 배당이 아니다. -/
example : literal { date := 20050101, event := some .reduction, holder := some false } = .unlawful := by decide
/-- 발행법인에 대한 주식 매도: literal은 양도, calibrated는 소각 목적 취득·실제 소각이면 의제배당. -/
example : literal { date := 20050101, event := some .reduction, formSale := some true, cancelled := some true, cancelPurpose := some true } = .unlawful := by decide
example : calibrated { date := 20050101, event := some .reduction, formSale := some true, cancelled := some true, cancelPurpose := some true } = .lawful := by decide
example : calibrated { date := 20050101, event := some .reduction, formSale := some true, cancelled := some true, cancelPurpose := some false } = .unlawful := by decide
example : calibrated { date := 20050101, event := some .reduction, formSale := some true, cancelled := some false } = .unlawful := by decide
/-- 배당 결의 없는 이익 귀속: literal은 배당 부정, calibrated는 확정적 귀속이면 배당. 귀속도 없으면 둘 다 부정. -/
example : literal { date := 19920101, event := some .profit, formal := some false, attributed := some true } = .unlawful := by decide
example : calibrated { date := 19920101, event := some .profit, formal := some false, attributed := some true } = .lawful := by decide
example : calibrated { date := 19920101, event := some .profit, formal := some false, attributed := some false } = .unlawful := by decide
example : calibrated { date := 19920101, event := some .profit, holder := some false, attributed := some true } = .unlawful := by decide
/-- 감자 대가로 받은 주식: 1998년까지 액면가액, 1999년부터 시가. 1996년 전은 판단하지 않는다. -/
example : literal { date := 19981231, event := some .reduction, stockValuation := some .par } = .lawful := by decide
example : literal { date := 19990101, event := some .reduction, stockValuation := some .par } = .unlawful := by decide
example : literal { date := 19990101, event := some .reduction, stockValuation := some .market } = .lawful := by decide
example : literal { date := 19951231, event := some .reduction, stockValuation := some .par } = .undetermined := by decide
/-- 합병 대가 주식: 1999~2000 적격이면 액면, 2001~2010. 6. 적격이고 시가>액면일 때만 액면, 2010. 7. 1.부터 적격이면 종전 취득가액. -/
example : literal { date := 20000601, event := some .merger, stockValuation := some .par, qualified := some true } = .lawful := by decide
example : literal { date := 20000601, event := some .merger, stockValuation := some .par, qualified := some false } = .unlawful := by decide
example : literal { date := 20010101, event := some .merger, stockValuation := some .par, qualified := some true, marketAbovePar := some false } = .unlawful := by decide
example : literal { date := 20010101, event := some .merger, stockValuation := some .market, qualified := some true, marketAbovePar := some false } = .lawful := by decide
example : literal { date := 20100630, event := some .merger, stockValuation := some .par, qualified := some true, marketAbovePar := some true } = .lawful := by decide
example : literal { date := 20100701, event := some .merger, stockValuation := some .par, qualified := some true, marketAbovePar := some true } = .unlawful := by decide
example : literal { date := 20100701, event := some .merger, stockValuation := some .oldCost, qualified := some true } = .lawful := by decide
example : literal { date := 20100701, event := some .merger, stockValuation := some .market, qualified := some false } = .lawful := by decide
example : literal { date := 20050101, event := some .merger, stockValuation := some .par } = .undetermined := by decide
/-- 분할 의제배당은 1998. 1. 1. 이후 분할분부터. 1982년 전 합병은 판단하지 않는다. -/
example : literal { date := 19971231, event := some .division } = .unlawful := by decide
example : literal { date := 19980101, event := some .division } = .lawful := by decide
example : literal { date := 19811231, event := some .merger } = .undetermined := by decide
/-- 조직변경에 따른 해산: 2008년부터 의제배당 제외. -/
example : literal { date := 20071231, event := some .liquidation, orgChange := some true } = .lawful := by decide
example : literal { date := 20080101, event := some .liquidation, orgChange := some true } = .unlawful := by decide
/-- 무상주 액면가액의 취득가액 산입: 과세된 무상주는 넣고, 제외된 무상주는 넣지 않는다.
literal은 사유 발생일 조문, calibrated는 받을 당시 조문(bonusDate) 또는 판결 인정 사실로 본다. -/
example : literal { date := 20050101, event := some .division, bonusSource := some .revalLand, bonusParInCost := some true } = .lawful := by decide
example : literal { date := 20050101, event := some .division, bonusSource := some .revalLand, bonusParInCost := some false } = .unlawful := by decide
example : calibrated { date := 20050101, event := some .division, bonusSource := some .revalLand, bonusDate := some 19970301, bonusParInCost := some false } = .lawful := by decide
example : calibrated { date := 20050101, event := some .division, bonusSource := some .revalLand, bonusDate := some 19990301, bonusParInCost := some false } = .unlawful := by decide
example : calibrated { date := 20050101, event := some .division, bonusUntaxed := some true, bonusParInCost := some true } = .unlawful := by decide
example : calibrated { date := 20050101, event := some .division, bonusSource := some .earned, bonusDate := some 19970301, bonusParInCost := some true } = .lawful := by decide
/-- 사유를 모르면 판단하지 않는다. -/
example : literal { date := 20050101 } = .undetermined := by decide
example : calibrated { date := 20050101, event := some .other } = .undetermined := by decide
/-- 시행령 제27조 제5항 안분: 전입액 100, 토지 재평가차액 30, 재평가차액 합계 120 → 토지분 25. -/
example : landPortion 100 30 120 = 25 := by decide
/-- 시행령 제27조 제2항: 구주 100주(장부가액 합계 1,000,000)에 과세 제외 무상주 100주 → 1주당 5,000. -/
example : dilutedUnitCost 1000000 100 100 = 5000 := by decide

end VJK.PIT.Dividend
