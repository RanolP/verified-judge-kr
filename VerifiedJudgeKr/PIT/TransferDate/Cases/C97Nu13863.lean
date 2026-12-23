import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1999-05-28 선고 97누13863 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-05-28_97누13863.md` (sha256 `2e061d959068aab5…`).
문장 대장: `docs/pit98/ledger/97누13863.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C97Nu13863

namespace I1

/-!
## 쟁점 97누13863-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s8] 원문: "원심의 그 판단은 옳다고 여겨지고"

**미증명** (rule_gap): 법원은 주택조합이 취득한 토지의 가치상승 소득이 실질적으로 조합원(원고)에게 귀속된다는 이유로, 대지권의 목적인 토지의 취득시기를 조합이 조합 명의로 그 토지를 취득한 때로 보았다. 규칙(Timing)에는 조합 명의의 취득시기를 조합원의 취득시기로 삼는 법리가 없고, 조합이 토지를 취득한 날(1990. 11. 30.)을 적을 World 필드도 없다. 처분이 전제한 시기를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제27조" -/
  f1 : w.lawBefore = some 4803
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "대지권의 목적인 위 토지의 취득가액은 이 사건 주택조합이 그 토지를 조합 명의로 취득한 시기를 기준으로" -/
  f3 : w.acquisition = true
  /-- [s8] 원문: "1995. 1. 17. 이를 타에 양도한 사실" -/
  f4 : w.transferDate = some 19950117
  /-- [s8] 원문: "1991. 10. 16. 원고가 분양받을 아파트 분양면적에 상응하는 지분에 관하여 원고 앞으로 신탁재산의 인계를 원인으로 한 소유권이전등기를 하였다가" -/
  f5 : w.reg = some 19911016

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    acquisition := true
    transferDate := some 19950117
    reg := some 19911016 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C97Nu13863
