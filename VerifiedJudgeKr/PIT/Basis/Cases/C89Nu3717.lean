import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1989-09-12 선고 89누3717 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-09-12_89누3717.md` (sha256 `ed5014ffadce3b4b…`).
문장 대장: `docs/pit96/ledger/89누3717.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C89Nu3717

namespace I1

/-!
## 쟁점 89누3717-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s25] 원문: "이와 견해를 같이 한 원심의 판단은 정당하다"

**미증명** (no_facts): 판결문은 법리(구 시행령 제170조 제4항 제1호에 해당하면 신고가 없어도 양쪽 실지거래가액이 확인되는 한 실지거래가액에 의한다)와 '원심의 판단은 정당하다'는 말만 적었다. 피고가 실지거래가액으로 과세했다는 구절, 취득 또는 양도의 상대방이 법인 등이라는 구절, 실지양도가액이 확인되었다는 구절이나 금액, 신고 여부, 자산의 종류, 양도일이나 소득세법의 개정 표기가 모두 없다. 확인되는 것은 실지취득가액 465,000,000원과 시행령 표기뿐이어서 Lawful w도 DealKind w도 세울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "같은법시행령(1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제4항" -/
  f1 : w.decreeBefore = some 12767
  /-- [s46] 원문: "원고가 이 사건 양도자산을 취득하는데 소요된 실지거래가액이 금 465,000,000원으로서" -/
  f2 : w.acqPrice = some 465000000
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.assessDate = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 12767
    acqPrice := some 465000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 89누3717-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s46] 원문: "이 사건 양도자산의 양도차익을 계산함에 있어서 양도가액에서 개량비를 필요경비로 공제하지 아니한 원심판결에 채증법칙을 위반한 위법이나 판단을 유탈한 위법이 있다고 볼 수 없으므로"

**미증명** (rule_gap): 쟁점은 개량비의 액이 확인되지 않을 때 취득가액 자체를 확인할 수 없는 것으로 보아 기준시가로 정해야 하는지다. 법원은 실지취득가액이 확인되는 이상 취득가액만 필요경비로 공제한다고 했다. 규칙에는 필요경비 가운데 개량비(구 법 제45조 제1항 제2호)에 관한 것이 없고, 개량비 지출·금액 미확인을 담는 어휘도 없다. 피고가 쓴 기준, 거래 상대방, 양도일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "같은법시행령(1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제4항" -/
  f1 : w.decreeBefore = some 12767
  /-- [s46] 원문: "원고가 이 사건 양도자산을 취득하는데 소요된 실지거래가액이 금 465,000,000원으로서" -/
  f2 : w.acqPrice = some 465000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 12767
    acqPrice := some 465000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C89Nu3717
