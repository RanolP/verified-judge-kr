import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2017-09-21 선고 2017도11687 (명예훼손·업무방해)

원문: precedent-kr `형사/대법원/대법원_2017-09-21_2017도11687.md` (sha256 `5c609ed839c82a46…`).
문장 대장: `docs/jeop326/ledger/2017도11687.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2017Do11687

namespace I1

/-!
## 쟁점 2017도11687-1 — 보정용

법원의 결론: 다툰 면소 사유(제326조 제1호·제2호·제4호)가 있다(면소)
[s16] 원문: "확정판결의 기판력은 이 사건 업무방해의 점에도 미친다고 보아야 한다"

**미증명** (other): 순환: 두 업무방해가 1개의 행위로 한 상상적 경합인지가 이 판결이 원심을 뒤집은 바로 그 점이다(s15, s16, s18). 이를 전제로 받으면 결론을 되풀이하게 된다. 유죄의 확정판결이 있다는 점까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "울산지방법원 2015. 11. 20. 선고 2015고정1165 판결" -/
  f1 : w.prior = some .judgment
  /-- [s11] 원문: "피고인 1에 대하여 유죄판결이 확정된" -/
  f2 : w.priorFinal = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HasFinalForce w := by
  simp [HasFinalForce, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .judgment
    priorFinal := some true
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2017Do11687
