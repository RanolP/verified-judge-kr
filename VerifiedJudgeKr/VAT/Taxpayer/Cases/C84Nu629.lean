import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1984-12-26 선고 84누629 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-12-26_84누629.md` (sha256 `34d60dfe83dfb0ea…`).
문장 대장: `docs/vat3/ledger/84누629.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C84Nu629

namespace I1

/-!
## 쟁점 84누629-1 — hold-out(사후 검증)

법원의 결론: 그 전제가 틀려 처분(의 그 부분)이 위법하다
[s12] 원문: "원고의 위 지금의 공급이 같은 법조항 소정의 사업상 독립하여 재화를 공급한 것이라고 할 수 없어 부가가치세의 납세의무가 없다고 판시하고 있는바"

**미증명** (other): 법원의 요건 판단이 곧 결론(사업자 정의의 적용)이라 전제로 받아 증명하면 순환이다. 여기서는 정의의 부정이다. 또 ¬Liable에는 지금 판매가 업이거나 업에 부수하지 않는다는 점도 필요한데, 정미소업·중장비사업과의 관계를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "미도금속을 경영하는 소외 손경복에게 위 지금 1,100돈의 판매를 위탁하여" -/
  f1 : w.supplier = some .consignee

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "어떠한 사업조직을 갖추고 계속 반복할 의사없이" -/
  a1 : ¬ w.bizForm
  /-- [s12] 원문: "계속 반복할 의사없이" -/
  a2 : ¬ w.continuingIntent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .consignee }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C84Nu629
