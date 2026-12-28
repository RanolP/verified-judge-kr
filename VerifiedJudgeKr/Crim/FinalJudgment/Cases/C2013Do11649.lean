import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2014-01-16 선고 2013도11649 (보건범죄단속에관한특별조치법위반(부정의료업자))

원문: precedent-kr `형사/대법원/대법원_2014-01-16_2013도11649.md` (sha256 `41e004151593b749…`).
문장 대장: `docs/jeop326/ledger/2013도11649.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2013Do11649

namespace I1

/-!
## 쟁점 2013도11649-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유(제326조 제1호·제2호·제4호)가 있다(면소)
[s15] 원문: "원심의 위와 같은 조치는 정당한 것으로 수긍할 수 있다"

**미증명** (other): 순환: 상고이유가 다툰 점이 보건범죄단속법 위반으로 기소된 무면허 의료행위의 죄수(의료법위반 확정판결의 범죄사실과 포괄일죄인가)이고, 면소에는 그 관계가 필요하다. 확정판결의 존재와 기준시 전의 범행이라는 것만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "의료법위반죄로 징역 8월에 집행유예 2년의 판결을 선고받고" -/
  f1 : w.prior = some .judgment
  /-- [s14] 원문: "그 판결이 2012. 4. 3. 그대로 확정되었는데" -/
  f2 : w.priorFinal = some true
  /-- [s14] 원문: "2012. 3. 26. 광주지방법원에서 의료법위반죄로 징역 8월에 집행유예 2년의 판결을 선고받고 그 판결이 2012. 4. 3. 그대로 확정되었는데" -/
  f3 : w.ref = some (.factRuling 20120326)
  /-- [s14] 원문: "그 사실심판결 선고 이전에 행하여진 이 부분 공소사실" -/
  f4 : w.act = some (.stated true)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HasFinalForce w ∧ BeforeCutoff w := by
  exact ⟨by simp [HasFinalForce, hf.f1, hf.f2], by simp [BeforeCutoff, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .judgment
    priorFinal := some true
    ref := some (.factRuling 20120326)
    act := some (.stated true)
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2013Do11649
