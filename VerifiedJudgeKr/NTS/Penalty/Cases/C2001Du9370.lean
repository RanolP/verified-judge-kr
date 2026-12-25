import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2002-09-04 선고 2001두9370 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-09-04_2001두9370.md` (sha256 `9de1b863c4af66bd…`).
문장 대장: `docs/nts48/ledger/2001두9370.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2001Du9370

namespace I3

/-!
## 쟁점 2001두9370-3 — 보정용

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s15] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 다툼: 면세사업자등록증 교부·신고 수리를 믿고 신고하지 않은 것이 정당한 사유인가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. s12의 "공적인 견해표명이라 할 수 없다"는 신의성실 원칙의 법리이고, 공적 견해가 아니면 정당한 사유가 아니라는 법리는 없다. 자기 해석 규칙(NotExcusing .ownInterpretation)은 면제된다고 보아 신고하지 않았다는 사실(s15)은 말할 수 있으나, 견해의 대립이 없었다는 판단 문장이 없다. "부지·오해에 불과"는 결론이라 그 문장으로 삼지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "그에 대한 부가가치세 신고를 하지 아니한 것" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Penalty.Cases.C2001Du9370
