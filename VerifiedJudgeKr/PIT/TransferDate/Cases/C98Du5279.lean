import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2000-12-08 선고 98두5279 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-12-08_98두5279.md` (sha256 `19f1ebd02d84f2d5…`).
문장 대장: `docs/pit98/ledger/98두5279.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C98Du5279

namespace I1

/-!
## 쟁점 98두5279-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s14] 원문: "이 사건 토지의 취득시기를 위 소유권이전등기일로 보아 양도차익을 계산한 것이 적법하다고 판단한 것은 정당하고"

**미증명** (rule_gap): 법원은 해산한 재단법인의 잔여재산이 정관에 따라 귀속권리자에게 이전된 경우 그 취득시기를 소유권이전등기일로 본 처분을 적법하다고 했다. 규칙(Timing)에는 대가 없는 잔여재산 귀속의 취득시기를 등기일로 정하는 생성자가 없다(대금청산일이 없고, 제1호·제2호는 대금청산을 전제한다). 또 판결문에 등기일을 비롯한 날짜가 하나도 없어 등기접수일(reg)과 처분의 전제(premise)를 적을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제23조 제4항 제1호(현행 제96조 제1항 참조), 제27조" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제53조 제1항" -/
  f2 : w.decreeBefore = some 14467
  /-- [s14] 원문: "이 사건 토지의 취득시기를 위 소유권이전등기일로 보아" -/
  f3 : w.acquisition = true
  /-- [s14] 원문: "해산시 잔여재산이 원고에게 귀속한다는 정관 규정에 따라 구체적으로 확정된 잔여재산이전의무의 이행으로서 잔여재산인 이 사건 토지를 그 귀속권리자인 원고에게 이전" -/
  f4 : w.kind = .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    acquisition := true
    kind := .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C98Du5279
