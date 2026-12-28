import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2009-03-12 선고 2008두19321 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2009-03-12_2008두19321.md` (sha256 `753c3421aef4f5ef…`).
문장 대장: `docs/devcharge5/ledger/2008두19321.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2008Du19321

namespace I1

/-!
## 쟁점 2008두19321-1 — 보정용

법원의 결론: 처분의 상대방이 납부 의무자다
[s11] 원문: "이 사건 개발사업에 관한 개발부담금의 납부의무가 원고에게 있다고 본 원심의 판단은 정당하고"

**미증명** (rule_gap): 원고가 다툰 것은 개발이익이 자신에게 귀속됐는지와 승계 약정이 있었는지다. 규칙은 이를 specialCircumstance 평가로 받으므로 전제로 받으면 순환이다. 다투지 않은 승계인의 지위에서 원칙상 의무자라는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 2005. 7. 12. 그 앞으로 공장설립승인 명의를 변경한 후, 이 사건 토지 위에 공장을 신축하는 공사를 마치고 2005. 12. 9. 사용승인을 받은 사실" -/
  f1 : w.position = some .successor

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.position = some .successor ∧ LiableByPosition w := by
  exact ⟨hf.f1, _, hf.f1, rfl⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .successor }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2008Du19321
