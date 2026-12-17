import VerifiedJudgeKr.Copyright.Infringement

/-!
# 저작권 침해 판례 법리·버전 규칙의 일반 정리
-/

namespace VJK.Copyright

theorem and2_false_left (x : Option Bool) : and2 (some false) x = some false := by
  cases x with
  | none => rfl
  | some b => cases b <;> rfl

theorem and2_false_right (x : Option Bool) : and2 x (some false) = some false := by
  cases x with
  | none => rfl
  | some b => cases b <;> rfl

theorem andAll_false_of_mem : ∀ (xs : List (Option Bool)), some false ∈ xs → andAll xs = some false
  | [], h => absurd h (by simp)
  | x :: xs, h => by
    simp only [andAll]
    rcases List.mem_cons.mp h with h | h
    · subst h; exact and2_false_left _
    · rw [andAll_false_of_mem xs h]; exact and2_false_right x

/-- 인터넷 링크만 한 경우 침해가 아니다(2009다4343, 2009다80637). -/
theorem link_not_infringe (f : Facts) (h : f.link = true) : calibrated f = .noInfringe := by
  simp only [calibrated, h, elements, toVerdict]
  rw [andAll_false_of_mem _ (by simp)]

/-- 공정이용 일반조항은 2012. 3. 15. 전 행위에는 없다(2011도5835). -/
theorem no_fair_use_before_2012 (f : Facts) (d : Nat) (hd : f.actDate = some d) (h : d < 20120315) :
    fairUseApplies f = some false := by
  unfold fairUseApplies
  cases hf : f.fairUse with
  | none => rfl
  | some b =>
    cases b with
    | false => rfl
    | true => simp [hd, Nat.not_le.mpr h]

/-- 2000. 7. 1. 전에는 디지털 저장만으로 복제가 되지 않는다(2005도872). -/
theorem digital_before_2000 (f : Facts) (d : Nat) (ha : f.act = .reproduce) (hdig : f.digitalOnly = true)
    (hd : f.actDate = some d) (h : d < 20000701) : digitalCopyCounts f = some false := by
  simp [digitalCopyCounts, ha, hdig, hd, Nat.not_le.mpr h]

end VJK.Copyright
