import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2007-03-29 선고 2005다44138 (저작권침해정지등)

원문: precedent-kr `민사/대법원/대법원_2007-03-29_2005다44138.md` (sha256 `cec1d1e4b2ad3202…`).
문장 대장: `docs/copyright/ledger/2005다44138.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2005Da44138

namespace I1

/-!
## 쟁점 2005다44138-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s16] 원문: "번역저작권이 침해된 것이라고 볼 수 없다는 결론에 있어서는 정당하므로"

**미증명** (no_facts): 줄거리·인물 등의 유사성이 대비 대상에서 빠진다는 것은 부분 증명된다. 남은 어휘·구문의 유사성은 "창작적 특성이 감지된다고 보기는 어렵다"는 실질적 유사성 판단 자체뿐이고, 이를 끌어낼 원자 사실(비중 "미미"는 평가)이 없다. 빠진 사실: 남은 어휘·구문 가운데 어느 표현이 원고 번역과 같은지.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "프랑스어 원작소설을 우리말로 번역한 저작물" -/
  f1 : w.claimIsTranslation

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "위와 같은 부분들은 위 프랑스어 원작소설의 창작적 표현이지" -/
  a1 : w.similarPartsFromOriginal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ExcludedFromComparison w := by
  exact .originalsExpression hf.f1 ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimIsTranslation := True
    similarPartsFromOriginal := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2005Da44138
