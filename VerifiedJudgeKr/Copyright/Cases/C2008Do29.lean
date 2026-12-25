import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2009-01-30 선고 2008도29 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2009-01-30_2008도29.md` (sha256 `f69b10fc5f038205…`).
문장 대장: `docs/copyright/ledger/2008도29.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2008Do29

namespace I1

/-!
## 쟁점 2008도29-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s26] 원문: "원심의 그와 같은 조치는 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "기본적으로 건설회사에서 작성한 설계도면을 단순화하여 일반인들이 보기 쉽게 만든 것" -/
  f1 : w.partsInEarlierWorks

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "이미 존재하는 아파트 평면도 및 배치도 형식을 다소 변용한 것에 불과한 것" -/
  a1 : w.restCommonplace

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotInfringes w .reproduction ∧ NotInfringes w .interactiveTransmission := by
  exact ⟨.noWork (.priorAndCommonplace hf.f1 ha.a1), .noWork (.priorAndCommonplace hf.f1 ha.a1)⟩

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

end VJK.Copyright.Ledger.Cases.C2008Do29
