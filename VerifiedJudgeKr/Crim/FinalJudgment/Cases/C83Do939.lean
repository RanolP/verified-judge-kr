import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1983-06-14 선고 83도939 (의료법위반)

원문: precedent-kr `형사/대법원/대법원_1983-06-14_83도939.md` (sha256 `24ce131a903e7945…`).
문장 대장: `docs/jeop326/ledger/83도939.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C83Do939

namespace I1

/-!
## 쟁점 83도939-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유(제326조 제1호·제2호·제4호)가 있다(면소)
[s15] 원문: "이미 확정판결이 있는 때에 해당한다고 하여 면소의 선고를 하였음은 정당하며"

**미증명** (other): 순환: 상고이유가 다툰 점이 무면허의료행위가 포괄일죄인가 경합범인가이고, 면소에는 그 포괄일죄 관계가 필요하다. 법원의 그 결론을 전제로 받지 않았다. 또 판결문은 약식명령의 고지일만 적어 발령 전의 범행이라는 것도 규칙으로 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "각 약식기소되어 1982.7.7 서울지방법원 동부지원에서 각 벌금 200,000원을 고지받아" -/
  f1 : w.prior = some .summaryOrder
  /-- [s14] 원문: "그달 29 그 약식명령이 확정된 사실을 인정한 다음" -/
  f2 : w.priorFinal = some true
  /-- [s14] 원문: "1982.7.7 서울지방법원 동부지원에서 각 벌금 200,000원을 고지받아" -/
  f3 : w.ref = some (.orderServed 19820707)
  /-- [s11] 원문: "1의 이 사건 의료행위는 1982.1.30부터 동년 6.17 사이에 걸쳐서 이루어졌고" -/
  f4 : w.act = some (.dates 19820130 19820617)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HasFinalForce w := by
  simp [HasFinalForce, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .summaryOrder
    priorFinal := some true
    ref := some (.orderServed 19820707)
    act := some (.dates 19820130 19820617)
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C83Do939
