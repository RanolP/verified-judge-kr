-- 반대 결론 시험(고친 뒤 pit17). 실행: PIT/Dividend 사건 파일을 빌드한 Lake 환경에서 `lake env lean <이 파일>`
import VerifiedJudgeKr.PIT.Dividend.Cases.C2000Du3924
import VerifiedJudgeKr.PIT.Dividend.Cases.C2001Du6227
import VerifiedJudgeKr.PIT.Dividend.Cases.C2002Du4587
import VerifiedJudgeKr.PIT.Dividend.Cases.C2006Du3711
import VerifiedJudgeKr.PIT.Dividend.Cases.C2008Du19628
import VerifiedJudgeKr.PIT.Dividend.Cases.C2016Du49525
import VerifiedJudgeKr.PIT.Dividend.Cases.C2017Du31347
import VerifiedJudgeKr.PIT.Dividend.Cases.C91Nu9824
import VerifiedJudgeKr.PIT.Dividend.Cases.C2007Du10211
import VerifiedJudgeKr.PIT.Dividend.Cases.C2003Du1059
import VerifiedJudgeKr.PIT.Dividend.Cases.C2018Du128
open VJK VJK.PIT.Dividend

/-! 미증명(법원: 과세). 인정사실과 양립하면서 의제배당이 서는 세계가 있으면 `¬ DeemedDividend`는 인정사실에서 나오지 않는다. -/

open VJK.PIT.Dividend.Cases.C2000Du3924.I1 in
theorem u_2000Du3924 : ∃ w, Findings w ∧ DeemedDividend w := by
  refine ⟨{ model with holder := true, gain := True, event := some .reduction }, by constructor <;> simp [model, World.base], ?_⟩
  exact .reduction rfl (Or.inl rfl) (Or.inr trivial)

open VJK.PIT.Dividend.Cases.C2001Du6227.I1 in
theorem u_2001Du6227 : ∃ w, Findings w ∧ DeemedDividend w := by
  refine ⟨{ model with holder := true, gain := True, event := some .reduction }, by constructor <;> simp [model, World.base], ?_⟩
  exact .reduction rfl (Or.inl rfl) (Or.inr trivial)

open VJK.PIT.Dividend.Cases.C2002Du4587.I1 in
theorem u_2002Du4587 : ∃ w, Findings w ∧ DeemedDividend w := by
  refine ⟨{ model with holder := true, gain := True, event := some .merger }, by constructor <;> simp [model, World.base], ?_⟩
  exact .exchange rfl (Or.inr (Or.inl rfl)) (Or.inr trivial)

open VJK.PIT.Dividend.Cases.C2006Du3711.I1 in
theorem u_2006Du3711 : ∃ w, Findings w ∧ DeemedDividend w := by
  refine ⟨{ model with holder := true, gain := True, event := some .reduction }, by constructor <;> simp [model, World.base], ?_⟩
  exact .reduction rfl (Or.inl rfl) (Or.inr trivial)

open VJK.PIT.Dividend.Cases.C2008Du19628.I1 in
theorem u_2008Du19628 : ∃ w, Findings w ∧ DeemedDividend w := by
  refine ⟨{ model with holder := true, gain := True, event := some .reduction }, by constructor <;> simp [model, World.base], ?_⟩
  exact .reduction rfl (Or.inl rfl) (Or.inr trivial)

open VJK.PIT.Dividend.Cases.C2016Du49525.I1 in
theorem u_2016Du49525 : ∃ w, Findings w ∧ DeemedDividend w := by
  refine ⟨{ model with holder := true, gain := True, event := some .reduction }, by constructor <;> simp [model, World.base], ?_⟩
  exact .reduction rfl (Or.inl rfl) (Or.inr trivial)

open VJK.PIT.Dividend.Cases.C2017Du31347.I1 in
theorem u_2017Du31347 : ∃ w, Findings w ∧ DeemedDividend w := by
  refine ⟨{ model with holder := true, gain := True, event := some .reduction }, by constructor <;> simp [model, World.base], ?_⟩
  exact .reduction rfl (Or.inl rfl) (Or.inr trivial)

/-! 2003두9596-1, 93누12961-1은 인정사실이 없어 어느 쪽도 나오지 않는다(아래 세계와 `World.base`). -/
theorem u_nofacts : DeemedDividend { World.base with holder := true, event := some .reduction, gain := True } ∧
    ¬ BonusExcluded World.base := by
  refine ⟨.reduction rfl (Or.inl rfl) (Or.inr trivial), ?_⟩
  rintro (h | ⟨h | ⟨h, _⟩, _⟩ | ⟨h, _⟩) <;> simp [World.base] at h

/-! 91누9824-1: 고친 뒤에도 인정사실만으로는 어느 쪽도 나오지 않는다. -/
open VJK.PIT.Dividend.Cases.C91Nu9824.I1 in
theorem u_91 : (∃ w, Findings w ∧ BonusExcluded w) ∧ (∃ w, Findings w ∧ ¬ BonusExcluded w) := by
  refine ⟨⟨{ model with revaluationNonLand := True }, by constructor <;> simp [model, World.base],
    Or.inr (Or.inl ⟨Or.inr ⟨by simp [model], Or.inr trivial⟩, Or.inr (by simp [model, World.base])⟩)⟩,
    model, consistent, ?_⟩
  rintro (h | ⟨h | ⟨_, (h | h) | h⟩, _⟩ | ⟨h, _⟩)
  · simp [model, World.base] at h
  · simp [model, World.base] at h
  · obtain ⟨x, hx, _⟩ := h; simp [model, World.base] at hx
  · obtain ⟨x, hx, _⟩ := h; simp [model, World.base] at hx
  · simp [model, World.base] at h
  · simp [model, World.base] at h

/-! 판단 전제를 받는 증명 3건: 판단을 빼면 반대 세계가 있다. -/
open VJK.PIT.Dividend.Cases.C2007Du10211.I1 in
theorem a_2007 : ∃ w, Findings w ∧ ¬ BonusExcluded w := by
  refine ⟨{ World.base with bonusSource := some .landRevaluation, bonusBeforeLandClause := true }, ⟨rfl, rfl⟩, ?_⟩
  rintro (h | ⟨h | ⟨h, _⟩, _⟩ | ⟨_, _, h⟩)
  · simp [World.base] at h
  · simp [World.base] at h
  · simp [World.base] at h
  · exact h

open VJK.PIT.Dividend.Cases.C2003Du1059.I2 in
theorem a_2003Du1059 : ∃ w, Findings w ∧ ¬ Dividend w := by
  refine ⟨{ model with attributed := False }, by constructor <;> simp [model, World.base], ?_⟩
  rintro ⟨_, h | ⟨_, h⟩⟩
  · cases h <;> simp_all [model, World.base, Cancellation]
  · exact h

open VJK.PIT.Dividend.Cases.C2018Du128.I2 in
theorem a_2018Du128 : ∃ w, Findings w ∧ ¬ Dividend w := by
  refine ⟨{ model with attributed := False }, by constructor <;> simp [model, World.base], ?_⟩
  rintro ⟨_, h | ⟨_, h⟩⟩
  · cases h <;> simp_all [model, World.base, Cancellation]
  · exact h

#print axioms u_2000Du3924
#print axioms u_2001Du6227
#print axioms u_2002Du4587
#print axioms u_2006Du3711
#print axioms u_2008Du19628
#print axioms u_2016Du49525
#print axioms u_2017Du31347
#print axioms u_nofacts
#print axioms u_91
#print axioms a_2007
#print axioms a_2003Du1059
#print axioms a_2018Du128
