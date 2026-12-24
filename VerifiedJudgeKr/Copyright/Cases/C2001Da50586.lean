import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2003-10-09 선고 2001다50586 (저작권침해금지등)

원문: precedent-kr `민사/대법원/대법원_2003-10-09_2001다50586.md` (sha256 `c4963d0aa49aee83…`).
문장 대장: `docs/copyright/ledger/2001다50586.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2001Da50586

namespace I1

/-!
## 쟁점 2001다50586-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s9] 원문: "원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: prior_and_common
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "국내 및 일본에서 발행되었던 지도책들이 채택하였던 표현방식과 그 표현된 내용의 취사선택에 있어 동일·유사하고" -/
  f1 : w.partsInEarlierWorks

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이를 제외한 원고 주장의 나머지 표현방식 및 그 표현내용의 취사선택도 국내외에서 보편적으로 통용되는 기호의 형태를 약간 변형시킨 것에 불과하므로" -/
  a1 : w.restCommonplace

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotInfringes w := by
  exact .noWork (.priorAndCommonplace hf.f1 ha.a1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    partsInEarlierWorks := True
    restCommonplace := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2001Da50586
