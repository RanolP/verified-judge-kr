import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1987-01-20 선고 86누727 (제2차납세의무자지정처분등취소)

원문: precedent-kr `세무/대법원/대법원_1987-01-20_86누727.md` (sha256 `656b45f3aebbf7f2…`).
문장 대장: `docs/nts39/ledger/86누727.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C86Nu727

namespace I1

/-!
## 쟁점 86누727-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s10] 원문: "기록에 비추어 원심의 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 위 회사의 주식 3,000주를 가진 주주인양 주주명부에 형식상 등재해 놓았을 뿐" -/
  f1 : w.role = .shareholder
  /-- [s9] 원문: "원고가 위 회사의 주식 3,000주를 가진 주주인양 주주명부에 형식상 등재해 놓았을 뿐" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → ∃ e, h.status = .entered e
  /-- [s9] 원문: "대표이사인 소외인이 원고의 승낙을 받음이 없이 1983.1.17. 원고가 위 회사의 주식 3,000주를 가진 주주인양 주주명부에 형식상 등재해 놓았을 뿐" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.byOther = some true
  /-- [s9] 원문: "원고의 승낙을 받음이 없이" -/
  f4 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.consented = some false

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_self_not_counted w ?_)
  intro x hx hs
  obtain ⟨e, he⟩ := hf.f2 x hx hs
  exact not_counts_of_name_only w x e he (Or.inl ⟨hf.f3 x hx hs e he, Or.inr (hf.f4 x hx hs e he)⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .entered { byOther := some true, consented := some false } }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C86Nu727
