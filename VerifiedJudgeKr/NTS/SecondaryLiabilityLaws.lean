import VerifiedJudgeKr.NTS.SecondaryLiability

/-! # 제2차 납세의무 규칙의 일반 성질 -/

namespace VJK.NTS.SecondaryLiability

theorem and2_false_left (x : Option Bool) : and2 (some false) x = some false := by
  cases x with
  | none => rfl
  | some b => cases b <;> rfl

theorem and2_false_right (a : Option Bool) : and2 a (some false) = some false := by
  cases a with
  | none => rfl
  | some b => cases b <;> rfl

theorem andAll_false_of_mem (xs : List (Option Bool)) (h : some false ∈ xs) : andAll xs = some false := by
  induction xs with
  | nil => cases h
  | cons x xs ih =>
    simp only [andAll, List.foldr] at *
    cases h with
    | head => exact and2_false_left _
    | tail _ h' =>
      have := ih h'
      simp only [andAll] at this
      rw [this]; exact and2_false_right x

/-- 보정 규칙에서 실질 권리 행사가 없으면 시기와 관계없이 책임이 없다. -/
theorem no_control_not_liable (f : Facts) (hk : f.kind = .shareholder) (h : f.actualControl = some false) :
    calibrated f = .notLiable := by
  simp only [calibrated, judgeWith, hk, shareholderOk]
  rw [andAll_false_of_mem _ (by simp [given, h])]; rfl

/-- 명의만 빌려준 형식상 주주는 보정 규칙에서 책임이 없다. -/
theorem nominal_not_liable (f : Facts) (hk : f.kind = .shareholder) (h : f.nominalOnly = some true) :
    calibrated f = .notLiable := by
  simp only [calibrated, judgeWith, hk, shareholderOk]
  rw [andAll_false_of_mem _ (by simp [givenNot, h])]; rfl

/-- 주된 납세의무 성립일 현재 주주가 아니면 두 규칙 모두 책임이 없다. -/
theorem not_shareholder_at_date (c : Bool) (f : Facts) (hk : f.kind = .shareholder)
    (h : f.shareholderAtDate = some false) : judgeWith c f = .notLiable := by
  cases c <;> simp only [judgeWith, hk, shareholderOk, Bool.false_eq_true, ↓reduceIte] <;>
    rw [andAll_false_of_mem _ (by simp [given, h])] <;> rfl

/-- 1993년 전 문언은 실질 행사 없는 집단 구성원에게도 책임을 지웠다(헌재 한정위헌 전). -/
example : literal { date := 19900101, kind := .shareholder, groupRatio := some 6000, actualControl := some false } = .liable := by decide
example : calibrated { date := 19900101, kind := .shareholder, groupRatio := some 6000, actualControl := some false } = .notLiable := by decide

/-- 51% 정확히: 2006년 성립분은 과점주주, 2007년 성립분은 50% 초과라 역시 과점주주. 50%는 둘 다 아님. -/
example : majority 20061231 5100 = true ∧ majority 20070101 5000 = false := by decide

/-- 2015~2020년 성립분은 상장법인도 대상이다. -/
example : listedExcluded 20170601 = false ∧ listedExcluded 20210601 = true := by decide

end VJK.NTS.SecondaryLiability
