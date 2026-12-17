import VerifiedJudgeKr.LocalTax.Acquisition

/-! # 취득세 납세의무 규칙의 일반 성질 -/

namespace VJK.LocalTax.Acquisition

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

/-- 비과세 대상 취득은 어느 규칙에서도 납세의무가 없다. -/
theorem nontaxable_never (c : Bool) (f : Facts) (h : f.nontaxable = some true) :
    judgeWith c f = .notLiable := by
  simp [judgeWith, h, toVerdict]

/-- 보정 규칙에서 취득 전 해제는 취득이 아니다. -/
theorem rescinded_before_not_liable (f : Facts) (hb : f.branch = .acquire)
    (hn : f.nontaxable ≠ some true) (h : f.rescindedBefore = some true) :
    calibrated f = .notLiable := by
  simp [calibrated, judgeWith, hn, hb, acquired, h, toVerdict]

/-- 등기도 대금 지급도 없는 유상승계(계약상 잔금지급일 도래만)는 보정 규칙에서 취득이 아니다. -/
theorem unpaid_unregistered_not_liable (f : Facts) (hb : f.branch = .acquire)
    (hn : f.nontaxable ≠ some true) (hp : f.paid = some false) (hr : f.registered = some false) :
    calibrated f = .notLiable := by
  simp only [calibrated, judgeWith, hn, hb, acquired, hp, hr]
  repeat' split
  all_goals simp_all [toVerdict]

/-- 보정 규칙에서 법인 설립 시 취득은 과점주주 간주취득이 아니다(시기 무관). -/
theorem establishment_not_liable (f : Facts) (hb : f.branch = .oligopoly)
    (hn : f.nontaxable ≠ some true) (h : f.atEstablishment = some true) :
    calibrated f = .notLiable := by
  simp only [calibrated, judgeWith, hn, hb, oligopolyOk, h]
  rw [andAll_false_of_mem _ (by simp)]; rfl

/-- 지분율이 늘지 않았으면 두 규칙 모두 간주취득이 아니다. -/
theorem no_increase_not_liable (c : Bool) (f : Facts) (b a : Nat) (hb : f.branch = .oligopoly)
    (hn : f.nontaxable ≠ some true) (h1 : f.ratioBefore = some b) (h2 : f.ratioAfter = some a) (hle : a ≤ b) :
    judgeWith c f = .notLiable := by
  have hlt : ¬ b < a := Nat.not_lt.mpr hle
  cases c <;> simp only [judgeWith, hn, hb, oligopolyOk, h1, h2, if_false, ↓reduceIte,
    Bool.false_eq_true] <;> rw [andAll_false_of_mem _ (by simp [given, hlt])] <;> rfl

/-- 2008. 1. 1. 전 50% 정확히는 과점주주가 아니다(51% 이상), 그 후 50.01%는 과점주주다. -/
example : majority 20071231 5000 = false := by decide
example : majority 20080101 5001 = true := by decide

end VJK.LocalTax.Acquisition
