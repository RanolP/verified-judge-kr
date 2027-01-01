import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1984-01-24 선고 83누607 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-01-24_83누607.md` (sha256 `58bb7003fa065787…`).
문장 대장: `docs/nts39/ledger/83누607.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C83Nu607

namespace I1

/-!
## 쟁점 83누607-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s13] 원문: "원고가 위 소외 회사의 과점주주였음을 전제로 한 이 사건 피고의 부과처분은 위법하다고 판시하였는바, 기록에 의하여 살펴보면 원심의 위 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고는 동 회사의 주주명부에 형식상 주주로서 등재되어 있었으나" -/
  f1 : w.role = .shareholder
  /-- [s13] 원문: "원고는 동 회사의 주주명부에 형식상 주주로서 등재되어 있었으나" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → ∃ e, h.status = .entered e
  /-- [s13] 원문: "주식회사의 설립요건을 갖추기 위하여 원고도 출자하여 주주가 된 것처럼 주주명부에 등재되어 있음에 불과하여" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.acquired = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "실질적으로는 소외 망 정승오의 1인 회사이지만" -/
  a1 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.otherFunded = some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_self_not_counted w ?_)
  intro x hx hs
  obtain ⟨e, he⟩ := hf.f2 x hx hs
  exact not_counts_of_name_only w x e he (Or.inr ⟨ha.a1 x hx hs e he, hf.f3 x hx hs e he⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .entered { acquired := some false, otherFunded := some true } }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C83Nu607
