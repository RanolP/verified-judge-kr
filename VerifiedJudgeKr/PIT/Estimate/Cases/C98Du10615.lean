import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2000-07-06 선고 98두10615 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-07-06_98두10615.md` (sha256 `364898e571214458…`).
문장 대장: `docs/pit80/ledger/98두10615.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C98Du10615

namespace I1

/-!
## 쟁점 98두10615-1 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s12] 원문: "추계조사의 방법에 의하여 과세표준과 세액을 결정할 수는 없다고 할 것이다"

**미증명** (other): 다툼은 서면조사결정의 예외에 해당하는지이고, 법원의 답은 예외 사유(허위·가공, 객관적 명백한 탈루)가 없다는 것이다. 그 부정을 전제로 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "세무사가 그 기재 내용이 정당하다고 확인한 조정계산서를 첨부" -/
  f1 : w.writtenReview = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    writtenReview := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C98Du10615
