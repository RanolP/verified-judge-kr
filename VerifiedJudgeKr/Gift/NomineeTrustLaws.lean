import VerifiedJudgeKr.Gift.NomineeTrust

/-! # 명의신탁 증여의제 규칙의 일반 성질 -/

namespace VJK.Gift.NomineeTrust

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

/-- 조세회피목적이 없었음이 증명되면 증여의제는 성립하지 않는다. -/
theorem no_purpose_not_deemed (c : Bool) (f : Facts) (h : f.avoidance = some false) :
    judgeWith c f = .notDeemed := by
  simp only [judgeWith]
  rw [andAll_false_of_mem _ (by simp [avoidanceOk, h])]; rfl

/-- 주주명부 명의개서가 없으면(계좌부·변동상황명세서 기재만) 성립하지 않는다. -/
theorem unregistered_not_deemed (c : Bool) (f : Facts) (h : f.registered = some false) :
    judgeWith c f = .notDeemed := by
  simp only [judgeWith]
  rw [andAll_false_of_mem _ (by simp [h])]; rfl

/-- 1997년 이후 토지·건물은 대상이 아니다. -/
theorem real_estate_excluded (c : Bool) (f : Facts) (d : Nat) (hp : f.property = .realEstate)
    (hd : f.date = some d) (h97 : 19970101 ≤ d) : judgeWith c f = .notDeemed := by
  simp only [judgeWith]
  rw [andAll_false_of_mem _ (by simp [targetProperty, hp, hd, h97])]; rfl

/-- 목적 판단이 없으면(추정 유지) 나머지 요건 충족 시 성립한다: 증명책임은 납세자에게 있다. -/
theorem presumption_holds : calibrated {} = .deemed := by decide

end VJK.Gift.NomineeTrust
