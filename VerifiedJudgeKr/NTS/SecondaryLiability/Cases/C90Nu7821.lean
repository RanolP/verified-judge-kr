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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 각 회사의 주주명부에 각기 등재되어 있기는 하나" -/
  f1 : w.role = .shareholder
  /-- [s9] 원문: "위 각 회사의 주주명부에 각기 등재되어 있기는 하나" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .registered

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "자신들의 명의를 빌려준 사실이 있을 뿐이고 실제로 주식을 취득하거나 위 회사의 운영에 주주로서 간여하거나 주주로서의 배당을 받은 사실이 전혀 없이" -/
  a1 : ∀ h, h ∈ w.holders → h.rel = .self → w.nominal h

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  exact not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_no_self w (fun x hx hs => ⟨hf.f2 x hx hs, ha.a1 x hx hs⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .registered }]
    nominal := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C90Nu7821
