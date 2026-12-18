import VerifiedJudgeKr.PIT.Basis

/-! # 양도가액 산정 기준 규칙의 일반 성질 -/

namespace VJK.PIT.Basis

/-- 2007년 이후 양도분은 실가가 확인되면 실가 과세가 적법하다. -/
theorem actual_after_2007 (c : Bool) (f : Facts) (ha : f.assessed = .actual) (hd : 20070101 ≤ f.date)
    (hk : f.actualKnown = some true) : judgeWith c f = .lawful := by
  simp [judgeWith, ha, actualAllowed, allActualFrom, hd, given, hk, toVerdict]

/-- 2007년 전에는 법령상 실가 사유가 아니면 실가 과세가 위법이다. -/
theorem actual_not_decree (c : Bool) (f : Facts) (ha : f.assessed = .actual) (hd : f.date < 20070101)
    (hn : f.decreeCase = some false) : judgeWith c f = .unlawful := by
  have : ¬ 20070101 ≤ f.date := by omega
  simp only [judgeWith, ha, actualAllowed, allActualFrom, this, ↓reduceIte, given, hn, Option.getD_some]
  repeat' split
  all_goals simp_all [and2, toVerdict]

/-- calibrated: 구법 시기 실가 과세가 납세자에게 불리하면 위법(한정위헌 취지). -/
example : calibrated { date := 19900101, assessed := .actual, decreeCase := some true, actualKnown := some true, actualFavorable := some false } = .unlawful := by decide
example : literal { date := 19900101, assessed := .actual, decreeCase := some true, actualKnown := some true, actualFavorable := some false } = .lawful := by decide

end VJK.PIT.Basis
