import VerifiedJudgeKr.LocalTax.Metro

/-! # 대도시 법인 중과 규칙의 일반 성질 -/

namespace VJK.LocalTax.Metro

theorem and2_false_right (x : Option Bool) : and2 x (some false) = some false := by
  cases x with
  | none => rfl
  | some b => cases b <;> rfl

/-- 합병 예외가 인정되면 어느 규칙으로도 중과되지 않는다. -/
theorem merger_not_heavy (c : Bool) (f : Facts) (h : f.merger = some true) : judgeWith c f = .notHeavy := by
  have e : and2 (some false) (some true) = some false := rfl
  simp [judgeWith, andAll, givenNot, h, e, and2_false_right, toVerdict]

/-- 2010년 전 휴면법인 인수는 설립이 아니다. -/
theorem dormant_before_2010 (f : Facts) (h : f.dormant = some true) (hd : f.date < 20100101) :
    triggerOk f = some false := by
  simp [triggerOk, h, dormantFrom, hd]

/-- 제외 업종에 직접 사용하면 중과되지 않는다. -/
theorem excluded_direct (f : Facts) (h1 : f.excludedIndustry = some true) (h2 : f.directUse = some true) :
    notExempt f = some false := by
  simp [notExempt, h1, h2]

/-- calibrated는 literal보다 좁다: 관련성이 부정되면 5년 이내라도 중과되지 않는다. -/
example : calibrated { date := 20000609, trigger := some .relocation, within5y := some true, related := some false } = .notHeavy := by decide
example : literal { date := 20000609, trigger := some .relocation, within5y := some true, related := some false } = .heavy := by decide

end VJK.LocalTax.Metro
