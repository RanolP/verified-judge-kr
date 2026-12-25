import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1985-12-24 선고 85누421 (취득세등부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_1985-12-24_85누421.md` (sha256 `14a5841696ca8154…`).
원심: 대구고등법원 1985-04-26 선고 85구25, precedent-kr `세무/하급심/대구고등법원_1985-04-26_85구25.md` (sha256 `d39eb7a100d36511…`).
문장 대장: `docs/acq10/ledger/85누421.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C85Nu421

namespace I2

/-!
## 쟁점 85누421-2 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s12] 원문: "이와 견해를 같이 한 원심판결은 정당하고"

**미증명** (rule_gap): 원심에서 처분이 공제 전 매각가액을 과세표준으로 삼았다는 사실(a36)을 가져왔다. 다툼은 7할 공제액이 사실상의 취득가격에 들어가는지인데, 이를 말하는 것은 원심과 대법원(s11)의 법 해석 결론뿐이고 그 결론을 국유재산법의 공제와 연결해 끌어내는 규칙이 없다. 기존 평가 전제 ownPrice는 그 결론 자체라서 CostGrounded w까지 올리지 않았다. 공제액은 실제로 지급하지 않았으므로 지급원인 발생 시점(costBeforeAcq)을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "원고들이 1984.4.30 소외 나라로부터 나라명의로 소유권이전등기가 되어 있던 원판시 이 사건 토지들을 매수하고" -/
  f3 : w.fromState = some true
  /-- [s8] 원문: "원고들이 1984.4.30 소외 나라로부터 나라명의로 소유권이전등기가 되어 있던 원판시 이 사건 토지들을 매수하고" -/
  f4 : w.cause = some .sale
  /-- [원심 대구고등법원 1985-04-26 선고 85구25 · a36] 원문: "이건 토지들의 사실상의 취득가액은 위 매각금액인 금 538,000,000원이라 하여"
  상급심에서 파기·배척되지 않음: 부과처분의 내용으로 반증 없이 인정(a36) -/
  f5 : w.costInBase = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "제5항 소정의 "사실상의 취득가격"이란 국유재산법 제53조의 2 소정의 7할을 공제하지 아니한 원래의 매각가격을 가리키는 것이라고 봄이 상당하다" -/
  a1 : w.ownPrice

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ g, CostGroundMet w g := by
  exact ⟨.direct, Or.inr ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fromState := some true
    cause := some .sale
    ownPrice := True
    costInBase := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.AcqBase.Cases.C85Nu421
