import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1989-11-28 선고 89누4956 (제2차납세의무자지정처분등취소)

원문: precedent-kr `세무/대법원/대법원_1989-11-28_89누4956.md` (sha256 `445a2b037fe5987f…`).
문장 대장: `docs/nts39/ledger/89누4956.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C89Nu4956

namespace I1

/-!
## 쟁점 89누4956-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s15] 원문: "원고를 소외회사의 과점주주로 보고 한 이 사건 부과처분은 위법하다고 판시하고 있는 바, 기록에 비추어 살펴보면 원심의 위와 같은사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고는 형식상 소외회사의 주주로 주주명부에 등재되어 있을뿐" -/
  f1 : w.role = .shareholder
  /-- [s15] 원문: "원고는 형식상 소외회사의 주주로 주주명부에 등재되어 있을뿐" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → ∃ e, h.status = .entered e
  /-- [s15] 원문: "주식총수에 대한 납입금은 위 백석우 자신이 전액을 마련하여 납입하였고" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.otherFunded = some true
  /-- [s15] 원문: "원고가 새로이 주식을 인수하거나 그 주금을 납입한 사실이 없었으며" -/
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

end VJK.NTS.SecondaryLiability.Cases.C89Nu4956
