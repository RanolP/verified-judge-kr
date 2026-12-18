import VerifiedJudgeKr.Civil.TortLimitation

/-! # 불법행위 손해배상청구권 소멸시효 규칙의 일반 성질 -/

namespace VJK.Civil.TortLimitation

/-- 안 날 2010. 5. 1. → 2013. 5. 1.까지 행사하면 시효 미완성, 5. 2.이면 완성(초일 불산입). -/
example : literal { date := 20100101, know := some 20100501, claim := some 20130501 } = .unlawful := by decide
example : literal { date := 20100101, know := some 20100501, claim := some 20130502 } = .lawful := by decide
/-- 국가에 대한 금전채권: 불법행위일부터 5년. -/
example : literal { date := 20000101, act := some 20000101, stateMoney := some true, claim := some 20060101 } = .lawful := by decide
/-- 과거사정리법 제2조①3·4호 사건: 장기시효 부적용(헌재 2014헌바148), 단기 3년만 본다. -/
example : literal { date := 19500101, act := some 19500701, pastHistory := some true, know := some 20100101, claim := some 20120101 } = .unlawful := by decide
/-- 시효 항변의 권리남용 배척: calibrated만 반영. -/
example : calibrated { date := 19500101, act := some 19500701, claim := some 20120101, abuse := some true } = .unlawful := by decide
example : literal { date := 19500101, act := some 19500701, claim := some 20120101, abuse := some true } = .lawful := by decide
/-- 미성년 성적 침해(2020. 10. 20. 당시 미완성): 성년일부터 장기시효 진행. -/
example : literal { date := 20150101, act := some 20150101, minorSexual := some true, majority := some 20200101, claim := some 20280101 } = .unlawful := by decide

end VJK.Civil.TortLimitation
