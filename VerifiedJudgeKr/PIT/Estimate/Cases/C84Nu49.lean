import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1985-12-10 선고 84누49 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-12-10_84누49.md` (sha256 `b39a798544930454…`).
문장 대장: `docs/pit80/ledger/84누49.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C84Nu49

namespace I1

/-!
## 쟁점 84누49-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s8] 원문: "원심의 위 판단 또한 정당하게 긍인되고"

이 판결이 스스로 세운 법리로 증명함: procedure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1976.사업년도의 소득금액을 추계조사결정" -/
  f1 : w.estimated = true
  /-- [s8] 원문: "총계정원장등 장부를 작성비치하고 있었는데도" -/
  f2 : w.submittedForReview = true
  /-- [s8] 원문: "위 법인에 대한 소득금액을 실지 조사하지 아니하고" -/
  f3 : w.booksNotExamined = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "추계조사 결정의 필요성이 있다는 점을 인정할 자료가 없으므로" -/
  a1 : w.futilityNotShown

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ProcedureSkipped w := by
  exact ⟨hf.f1, hf.f2, Or.inr hf.f3, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    estimated := true
    submittedForReview := true
    booksNotExamined := true
    futilityNotShown := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C84Nu49
