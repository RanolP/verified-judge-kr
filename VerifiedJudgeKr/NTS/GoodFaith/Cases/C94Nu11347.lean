import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1994-12-22 선고 94누11347 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-12-22_94누11347.md` (sha256 `44ed7da82862c85d…`).
문장 대장: `docs/nts15/ledger/94누11347.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C94Nu11347

namespace I1

/-!
## 쟁점 94누11347-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s9] 원문: "법리오해의 위법이 있다는 주장은 받아들일 수 없다"

이 판결이 스스로 세운 법리로 증명함: guidance_reference
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "국세청의 기본통칙은 과세관청 내부에 있어서 세법의 해석기준 및 집행기준을 시달한 행정규칙" -/
  a1 : w.ruleKind = .internalGuidance

theorem holding (w : World) (ha : Assessments w) : ¬ RetroBreach w := by
  exact no_retro_of_kind w (by simp [ha.a1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ruleKind := .internalGuidance }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C94Nu11347
