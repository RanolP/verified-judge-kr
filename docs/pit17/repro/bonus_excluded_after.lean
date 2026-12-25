-- 고친 뒤 서는 것. 실행: `lake env lean docs/pit17/repro/bonus_excluded_after.lean`
import VerifiedJudgeKr.PIT.Dividend.Rules
open VJK VJK.PIT.Dividend

/-- 앞 재현의 세계에서 제외가 선다(따라서 그 부정은 증명되지 않는다). -/
theorem fixed : BonusExcluded { World.base with date := some 20050101, bonusSource := some .revaluation } :=
  Or.inr (Or.inl ⟨Or.inl rfl, Or.inr (by simp [World.base])⟩)

/-- 재원 미구분 적립금은 1999년 뒤에는 토지분인지에 달려 있다. 양쪽 세계가 있다. -/
theorem unspecified_open :
    BonusExcluded { World.base with date := some 20050101, bonusSource := some .revaluationUnspecified, revaluationNonLand := True } ∧
    ¬ BonusExcluded { World.base with date := some 20050101, bonusSource := some .revaluationUnspecified } := by
  refine ⟨Or.inr (Or.inl ⟨Or.inr ⟨rfl, Or.inr trivial⟩, Or.inr (by simp [World.base])⟩), ?_⟩
  rintro (h | ⟨h | ⟨_, (h | h) | h⟩, _⟩ | ⟨h, _⟩)
  · simp [World.base] at h
  · simp [World.base] at h
  · obtain ⟨x, hx, hlt⟩ := h
    have e : (20050101 : Nat) = x := Option.some.inj hx
    subst e; exact absurd hlt (by decide)
  · obtain ⟨y, hy, _⟩ := h; simp [World.base] at hy
  · exact h
  · simp [World.base] at h

#print axioms fixed
#print axioms unspecified_open
