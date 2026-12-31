import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2007-03-30 선고 2006다83130 (채무금등)

원문: precedent-kr `민사/대법원/대법원_2007-03-30_2006다83130.md` (sha256 `ac690bf931669e2f…`).
문장 대장: `docs/guar428/ledger/2006다83130.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2006Da83130

namespace I1

/-!
## 쟁점 2006다83130-1 — 검증용(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에 미치지 않는다
[s11] 원문: "정리계획인가의 결정에 의하여 이미 소멸한 신화기공의 주채무 부분에 대하여는 피고들의 연대보증채무가 소멸하지 아니한다는 취지로 판단하였음은 정당하고"

이 판결이 스스로 세운 법리로 증명함: exempted_part_gone
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "정리계획인가의 결정에 의하여 일부 면제된 신화기공의 주채무" -/
  f1 : w.exemptedByPlan = true

theorem holding (w : World) (hf : Findings w) : ¬ LaterCutReaches w := by
  intro h
  have := h.2
  rw [hf.f1] at this
  cases this

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exemptedByPlan := true
    settledAfter := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2006Da83130
