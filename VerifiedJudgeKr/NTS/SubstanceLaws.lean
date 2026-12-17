import VerifiedJudgeKr.NTS.Substance

/-! # 실질과세 규칙의 일반 성질 -/

namespace VJK.NTS.Substance

/-- 형식과 실질이 괴리되면 실질에 따른 과세는 적법, 괴리가 없으면 위법. -/
example : literal { date := 20050101, bySubstance := some true, gap := some true } = .lawful := by decide
example : literal { date := 20050101, bySubstance := some true, gap := some false } = .unlawful := by decide
/-- 형식대로 과세했는데 괴리가 인정되면 위법. -/
example : literal { date := 20050101, bySubstance := some false, gap := some true } = .unlawful := by decide
/-- 다단계 거래 재구성은 2008. 1. 1. 전이면 특별 규정이 있어야 한다. -/
example : literal { date := 20050101, type := some .multistep, bySubstance := some true, gap := some true } = .unlawful := by decide
example : literal { date := 20090101, type := some .multistep, bySubstance := some true, gap := some true } = .lawful := by decide
example : literal { date := 20050101, type := some .multistep, bySubstance := some true, gap := some true, specificRule := some true } = .lawful := by decide
/-- calibrated는 조세회피 목적이 부정되면 실질과세를 허용하지 않는다. -/
example : calibrated { date := 20050101, bySubstance := some true, gap := some true, avoidance := some false } = .unlawful := by decide
example : literal { date := 20050101, bySubstance := some true, gap := some true, avoidance := some false } = .lawful := by decide

end VJK.NTS.Substance
