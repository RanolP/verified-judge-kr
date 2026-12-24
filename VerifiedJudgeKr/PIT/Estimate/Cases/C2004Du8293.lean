import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2005-07-08 선고 2004두8293 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-07-08_2004두8293.md` (sha256 `76e152e68724b922…`).
문장 대장: `docs/pit80/ledger/2004두8293.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C2004Du8293

namespace I2

/-!
## 쟁점 2004두8293-2 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s14] 원문: "원심의 위와 같은 인정과 판단은 수긍할 수 있고"

**미증명** (other): 다툼은 새 자료를 요구하지 않고 추계한 것이 위법한지인데, 법원의 답은 "실지조사를 하였더라도 결정할 수 없었을 것임이 명백"이라는 예외 요건 그 자체다. 그 말을 전제로 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "장부를 작성·비치하지도 아니하고" -/
  f1 : w.nothingSubmitted = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoBooks w ∧ w.nothingSubmitted = true := by
  exact ⟨Or.inr (Or.inl hf.f1), hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    nothingSubmitted := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Estimate.Cases.C2004Du8293
