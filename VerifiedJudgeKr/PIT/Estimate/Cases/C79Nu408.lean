import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1980-03-11 선고 79누408 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1980-03-11_79누408.md` (sha256 `e2a3620612854b02…`).
문장 대장: `docs/pit80/ledger/79누408.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C79Nu408

namespace I1

/-!
## 쟁점 79누408-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s10] 원문: "근거과세의 원칙인 실지조사 과세제도를 무시한 위법한 부과처분이라는 취지로 판단하고"

이 판결이 스스로 세운 법리로 증명함: procedure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "총수입금액을 금700만원으로 추계조사 결정" -/
  f1 : w.estimated = true
  /-- [s10] 원문: "원고가 제시한 제반증빙서류" -/
  f2 : w.submittedForReview = true
  /-- [s10] 원문: "피고는 아무런 자료조사도 함이 없이" -/
  f3 : w.noDefectPointedOut = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "막연한 이유만으로 아무런 근거도 없이" -/
  a1 : w.futilityNotShown

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ProcedureSkipped w := by
  exact ⟨hf.f1, hf.f2, Or.inl hf.f3, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    estimated := true
    submittedForReview := true
    noDefectPointedOut := true
    futilityNotShown := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C79Nu408
