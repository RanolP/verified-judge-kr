import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2011-05-13 선고 2008두12986 (부가 가치세 부과 처분 취소)

원문: precedent-kr `세무/대법원/대법원_2011-05-13_2008두12986.md` (sha256 `cc363ffe21b28d15…`).
문장 대장: `docs/nts48/ledger/2008두12986.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2008Du12986

namespace I2

/-!
## 쟁점 2008두12986-2 — 보정용

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s19] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (rule_gap): 다툼: 면세대상이라고 착오해 신고·납부하지 않은 것이 정당한 사유인가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. "착오로"라고 인정하고 법령의 착오는 정당한 사유가 아니라는 법리를 적용했는데, 착오라는 성격 판단을 전제로 받으면 결론이 된다. 면세 여부의 견해 대립이 없었다는 판단 문장도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "세금계산서를 교부하지 아니하고 부가가치세도 신고·납부하지 아니하였으므로" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2008두12986-3 — 보정용

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s19] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (rule_gap): 다툼: 계산서를 교부한 것으로 세금계산서 교부의무를 실질적으로 이행했다고 볼 수 있어 정당한 사유가 있는가. 규칙에는 교부의무의 이행을 정하는 조문(부가가치세법 세금계산서 조항)이 없고, 의무를 이행하지 않았다는 사실은 결론 쪽 인정 그대로라 그것을 되풀이하는 목표는 두지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "세금계산서를 교부하지 아니하고" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Penalty.Cases.C2008Du12986
