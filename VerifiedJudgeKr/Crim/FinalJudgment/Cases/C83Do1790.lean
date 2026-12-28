import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1984-10-10 선고 83도1790 (강간)

원문: precedent-kr `형사/대법원/대법원_1984-10-10_83도1790.md` (sha256 `6f81a054696baad3…`).
문장 대장: `docs/jeop326/ledger/83도1790.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C83Do1790

namespace I1

/-!
## 쟁점 83도1790-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유(제326조 제1호·제2호·제4호)가 있다(면소)
[s13] 원문: "피고인에 대하여 면소를 선고한 제 1심판결을 유지한 원심판결은 정당하고"

**미증명** (other): 순환: 두 범죄사실의 기본적 사실관계가 동일한지가 이 판결에서 다툰 바로 그 점이다. 법원의 동일성 판단(s12)을 전제로 받으면 결론을 되풀이하게 되고, 원자 사실에서 동일성을 끌어내는 규칙은 없다. 확정판결의 효력이 있는 처분이 먼저 있었다는 점까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "경범죄처벌법위반으로 즉결심판을 받고" -/
  f1 : w.prior = some .quickTrial
  /-- [s10] 원문: "즉결심판을 받고 확정된 범죄사실" -/
  f2 : w.priorFinal = some true
  /-- [s10] 원문: "1982.3.20 부산지방법원 밀양지원에서 경범죄처벌법위반으로 즉결심판을 받고" -/
  f3 : w.ref = some (.quickRuling 19820320)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HasFinalForce w := by
  simp [HasFinalForce, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .quickTrial
    priorFinal := some true
    ref := some (.quickRuling 19820320)
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C83Do1790
