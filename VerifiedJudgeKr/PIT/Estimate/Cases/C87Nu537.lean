import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1988-10-11 선고 87누537 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-10-11_87누537.md` (sha256 `6c177f9cb36882da…`).
문장 대장: `docs/pit80/ledger/87누537.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C87Nu537

namespace I1

/-!
## 쟁점 87누537-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s14] 원문: "추계과세를 한 것은 부적법하다 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: procedure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 추계과세에 이른 사정" -/
  f1 : w.estimated = true
  /-- [s10] 원문: "원고는 상품수불부(을 제3호증) 등 세법에서 요구하는 제반장부와 증빙서류를 비치 기장하여" -/
  f2 : w.submittedForReview = true
  /-- [s14] 원문: "원고가 비치 기장한 장부와 증빙서류에 의한 필요경비를 계산하여 보지도 않고" -/
  f3 : w.booksNotExamined = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "피고가 이들 자료에 의하여 총매출액을 산출해 냈으므로" -/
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

end VJK.PIT.Estimate.Cases.C87Nu537
