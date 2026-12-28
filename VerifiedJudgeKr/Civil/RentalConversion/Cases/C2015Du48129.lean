import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2020-07-23 선고 2015두48129 (분양전환승인취소)

원문: precedent-kr `일반행정/대법원/대법원_2020-07-23_2015두48129.md` (sha256 `62fc65e2af268862…`).
문장 대장: `docs/rent21/ledger/2015두48129.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2015Du48129

namespace I1

/-!
## 쟁점 2015두48129-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s38] 원문: "위 원고들이 자신들의 종전 임대주택에 관한 분양전환승인처분을 다툴 법률상 이익은 인정되지 않는다"

**미증명** (rule_gap): 법원은 이 원고들이 승인처분을 다툴 법률상 이익이 없다고 했을 뿐, 이들의 우선 분양전환권이 소멸했다고 판단하지 않았다. 소의 이익은 규칙이 다루지 않는다. 통보일·매각일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "분양전환신청기간 내에 자신들의 임대주택에 관하여 분양계약을 체결하지 아니한 채 퇴거하였고, 이 사건 분양전환승인처분에 관하여 효력정지결정이 이루어지지도 않아 임대사업자가 해당 임대주택을 제3자에게 매각한 사실" -/
  f1 : w.tenantDeclined = some true
  /-- [s38] 원문: "임대사업자가 해당 임대주택을 제3자에게 매각한 사실" -/
  f2 : w.soldToThird = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tenantDeclined := some true
    soldToThird := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015두48129-2 — 검증용(사후 검증)

법원의 결론: 건축비 산정이 기준에 어긋난다
[s45] 원문: "이 사건 분양전환가격은 이를 실제로 투입된 건축비가 아닌 표준건축비를 기준으로 산정하였기 때문에 위법한 것"

**미증명** (no_facts): 산정에 쓴 건축비가 표준건축비와 같다는 사실은 있으나 실제로 투입된 건축비의 금액도, 표준건축비보다 적다는 인정도 없다. 규칙은 실제 투입액을 넘을 때만 어긋난다고 하므로 이 사실만으로는 결론이 나오지 않는다. 법원은 금액 비교 없이 기준을 잘못 쓴 것 자체를 위법으로 보았고, 실제 건축비의 산정 방법은 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s45] 원문: "실제로 투입된 건축비가 아닌 표준건축비를 기준으로 산정하였기" -/
  f1 : w.costUsed = w.costStandard

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2015Du48129
