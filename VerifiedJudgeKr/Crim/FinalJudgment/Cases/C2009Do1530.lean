import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2010-03-25 선고 2009도1530 (전자금융거래법위반)

원문: precedent-kr `형사/대법원/대법원_2010-03-25_2009도1530.md` (sha256 `d2f44fce92f9b20a…`).
문장 대장: `docs/jeop326/ledger/2009도1530.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2009Do1530

namespace I1

/-!
## 쟁점 2009도1530-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유(제326조 제1호·제2호·제4호)가 있다(면소)
[s11] 원문: "이 사건 공소사실에 대하여 면소를 선고하였는바, 원심의 이러한 조치는 위 법리에 따른 것으로 정당하고"

**미증명** (other): 순환: 한꺼번에 양도한 여러 접근매체에 관한 죄들이 상상적 경합인지가 이 판결에서 다툰 바로 그 점이다(s10, s11). "모두 동일하거나 … 상상적 경합관계에 있다"는 판단을 전제로 받으면 결론을 되풀이하게 된다. 확정된 약식명령이 있다는 점까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "약식명령으로 확정된 판시 전자금융거래법 위반죄" -/
  f1 : w.prior = some .summaryOrder
  /-- [s11] 원문: "피고인에 대하여 약식명령으로 확정된 판시 전자금융거래법 위반죄" -/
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

end VJK.Crim.FinalJudgment.Cases.C2009Do1530
