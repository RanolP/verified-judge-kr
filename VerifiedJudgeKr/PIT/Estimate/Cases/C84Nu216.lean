import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1986-03-25 선고 84누216 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-03-25_84누216.md` (sha256 `274037a244b7a479…`).
문장 대장: `docs/pit80/ledger/84누216.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C84Nu216

namespace I3

/-!
## 쟁점 84누216-3 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s16] 원문: "원심의 조치는 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "소득표준율에 의하여 추계결정" -/
  f1 : w.estimated = true
  /-- [s15] 원문: "위 장부와 증빙서류 모두를 피고에게 제출한 사실" -/
  f2 : w.submittedForReview = true
  /-- [s15] 원문: "원고회사의 사업소득을 위장부등에 의하여 실지 조사하지 아니하고" -/
  f3 : w.booksNotExamined = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "위 장부와 증빙서류가 미비 또는 허위라는 주장입증이 없는" -/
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

end I3

end VJK.PIT.Estimate.Cases.C84Nu216
