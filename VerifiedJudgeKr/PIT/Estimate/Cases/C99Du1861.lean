import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2002-03-29 선고 99두1861 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-03-29_99두1861.md` (sha256 `37a886a985a56394…`).
문장 대장: `docs/pit80/ledger/99두1861.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C99Du1861

namespace I1

/-!
## 쟁점 99두1861-1 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s11] 원문: "원심의 위와 같은 사실인정 및 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: written_review
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 3년 간의 과세기간 중의 원고에 대한 과세표준 및 세액을 서면심리로 결정한 사실" -/
  f1 : w.writtenReview = true
  /-- [s10] 원문: "수입금액을 누락시켜 과소 신고한 것을 확인" -/
  f2 : w.omittedNeverReported = true
  /-- [s10] 원문: "원고가 과세표준의 결정에 필요한 장부 및 증빙서류를 제출하지 아니하자" -/
  f3 : w.nothingSubmitted = true

theorem holding (w : World) (hf : Findings w) : (w.noOtherEvidence = true → EstimateAfterReview w) := by
  intro h
  exact ⟨hf.f1, hf.f2, Or.inr hf.f3, h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    writtenReview := true
    omittedNeverReported := true
    nothingSubmitted := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C99Du1861
