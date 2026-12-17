import VerifiedJudgeKr.NTS.Penalty

/-! # 가산세 정당한 사유 규칙의 일반 성질 -/

namespace VJK.NTS.Penalty

/-- 법령 부지·착오와 제3자 잘못만으로는 어느 규칙으로도 가산세를 면하지 못한다. -/
theorem ignorance_only (c : Bool) (f : Facts) (h1 : f.dispute ≠ some true) (h2 : f.reliance ≠ some true)
    (h3 : f.impossibility ≠ some true) : judgeWith c f = .penalty := by
  simp [judgeWith, justified, h1, h2, h3]

/-- 2007년 이후 의무에서는 literal과 calibrated가 같다. -/
theorem agree_after_2007 (f : Facts) (h : 20070101 ≤ f.date) : literal f = calibrated f := by
  simp [literal, calibrated, judgeWith, statuteFrom, h]

/-- calibrated는 literal보다 가산세를 덜 매긴다. -/
theorem calibrated_le (f : Facts) (h : literal f = .noPenalty) : calibrated f = .noPenalty := by
  revert h; simp only [literal, calibrated, judgeWith]; split <;> simp_all

end VJK.NTS.Penalty
