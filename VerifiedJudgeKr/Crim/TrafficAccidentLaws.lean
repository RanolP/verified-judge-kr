import VerifiedJudgeKr.Crim.TrafficAccident

/-! # 교통사고처리 특례 규칙의 일반 성질 -/

namespace VJK.Crim.TrafficAccident

/-- 보험 가입 + 치상 + 단서 사유 없음 → 공소 제기 불가. -/
example : literal { date := 20050101, injuryOnly := some true, insured := some true } = .unlawful := by decide
/-- 신호위반 등 단서 사유가 있으면 보험에 가입해도 공소 제기 가능. -/
example : literal { date := 20050101, item := some .signal, exceptionMet := some true, insured := some true } = .lawful := by decide
/-- 어린이보호구역 사유는 2009. 12. 22.부터. -/
example : literal { date := 20090101, item := some .schoolZone, exceptionMet := some true, insured := some true } = .unlawful := by decide
example : literal { date := 20100101, item := some .schoolZone, exceptionMet := some true, insured := some true } = .lawful := by decide
/-- 중상해: 헌재 결정(2009. 2. 26.)과 법률 개정(2010. 1. 25.) 사이 사고에서 두 규칙이 갈린다. -/
example : calibrated { date := 20090601, injuryOnly := some true, insured := some true, seriousInjury := some true } = .lawful := by decide
example : literal { date := 20090601, injuryOnly := some true, insured := some true, seriousInjury := some true } = .unlawful := by decide
/-- 사망 사고·도주에는 특례가 없다. -/
example : literal { date := 20050101, injuryOnly := some false, insured := some true } = .lawful := by decide
example : literal { date := 20050101, fled := some true, insured := some true } = .lawful := by decide

end VJK.Crim.TrafficAccident
