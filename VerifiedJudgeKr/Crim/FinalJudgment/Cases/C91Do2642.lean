import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1991-12-10 선고 91도2642 (업무상과실치사)

원문: precedent-kr `형사/대법원/대법원_1991-12-10_91도2642.md` (sha256 `2d91e8fa1fdd717f…`).
문장 대장: `docs/jeop326/ledger/91도2642.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C91Do2642

namespace I1

/-!
## 쟁점 91도2642-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유(제326조 제1호·제2호·제4호)가 있다(면소)
[s8] 원문: "원심의 위와 같은 인정판단은 정당한 것으로 수긍이 되고"

**미증명** (other): 순환: 산업안전보건법위반죄와 업무상과실치사죄가 1개의 행위로 한 상상적 경합인지가 상고이유로 다툰 바로 그 점이다(s8). 원심의 상상적 경합 판단(s7)을 전제로 받으면 결론을 되풀이하게 된다. 확정된 약식명령이 있다는 점까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "벌금 1,000,000원에 처하는 약식명령을 고지받고" -/
  f1 : w.prior = some .summaryOrder
  /-- [s7] 원문: "그 약식명령이 확정되었는바" -/
  f2 : w.priorFinal = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HasFinalForce w := by
  simp [HasFinalForce, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .summaryOrder
    priorFinal := some true
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C91Do2642
