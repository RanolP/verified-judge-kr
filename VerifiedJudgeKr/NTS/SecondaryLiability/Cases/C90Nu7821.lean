import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1991-06-11 선고 90누7821 (갑종근로소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-06-11_90누7821.md` (sha256 `de9f804a42999d09…`).
문장 대장: `docs/nts39/ledger/90누7821.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C90Nu7821

namespace I1

/-!
## 쟁점 90누7821-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s9] 원문: "원고들에게 과점주주로서의 제2차 납세의무를 부담시킬 수 없다고 판시하였는바 기록에 대조하여 살펴보면 원심의 이와 같은 사실인정과 판단은 수긍이 되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 각 회사의 주주명부에 각기 등재되어 있기는 하나" -/
  f1 : w.role = .shareholder
  /-- [s9] 원문: "위 각 회사의 주주명부에 각기 등재되어 있기는 하나" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → ∃ e, h.status = .entered e
  /-- [s9] 원문: "위 회사들은 소외인이 혼자의 자금으로 설립하고 그 주식 전부를 실질적으로 소유하고 있는 회사이며" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.otherFunded = some true
  /-- [s9] 원문: "실제로 주식을 취득하거나 위 회사의 운영에 주주로서 간여하거나 주주로서의 배당을 받은 사실이 전혀 없이" -/
  f4 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.acquired = some false

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_self_not_counted w ?_)
  intro x hx hs
  obtain ⟨e, he⟩ := hf.f2 x hx hs
  exact not_counts_of_name_only w x e he (Or.inr ⟨hf.f3 x hx hs e he, hf.f4 x hx hs e he⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .entered { acquired := some false, otherFunded := some true } }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C90Nu7821
