import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1990-05-08 선고 89누8149 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-05-08_89누8149.md` (sha256 `e451b537f57da51f…`).
문장 대장: `docs/pit96/ledger/89누8149.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C89Nu8149

namespace I2

/-!
## 쟁점 89누8149-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s12] 원문: "원심이 같은 취지로 판시하여 이사건 부과처분은 위법한 것이라고 판단한 것은 정당하고"

**미증명** (rule_gap): 법원의 결론은 재산제세조사사무처리규정 제72조 제3항 제8호(세무서장이 투기거래자로 인정한 때)가 조세법률주의에 위배되어 무효라는 법리에 선다. 규칙에는 이 법리가 없다(rules_notes.md: 제8호 무효 법리는 넣지 못했다). 판결문에는 양도일, 자산, 신고 여부, 피고가 쓴 기준을 직접 말하는 사실 구절도 없다(피고가 제8호를 적용해 실지거래가액으로 과세했다는 것은 법리 설시에서 미루어 알 수 있을 뿐이다). 제8호가 무효라는 판단을 ¬ w.directiveDeal로 옮기면 다른 호의 지정 거래에도 해당하지 않는다는 뜻이 되어 구절보다 넓어지므로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법시행령 (1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제4항 제1호" -/
  f1 : w.decreeBefore = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.assessDate = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 12767 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C89Nu8149
