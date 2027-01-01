import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2005-01-13 선고 2003두14116 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-01-13_2003두14116.md` (sha256 `a32e6eca9457fa05…`).
문장 대장: `docs/pit80/ledger/2003두14116.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C2003Du14116

namespace I2

/-!
## 쟁점 2003두14116-2 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s12] 원문: "원심의 위와 같은 인정과 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 대금업을 하면서 작성하였을 장부 등이 사실심 변론종결시까지도 제출되지 않고 있으며" -/
  f1 : w.nothingSubmitted = true
  /-- [s11] 원문: "달리 필요경비를 확인할 수 있는 증빙의 제출도 없으므로" -/
  f2 : w.noOtherEvidence = true

theorem holding (w : World) (hf : Findings w) : EstimateAllowed w := by
  exact ⟨Or.inr hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    nothingSubmitted := true
    noOtherEvidence := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Estimate.Cases.C2003Du14116
