import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1985-12-24 선고 85누421 (취득세등부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_1985-12-24_85누421.md` (sha256 `14a5841696ca8154…`).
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

**미증명** (no_facts): 판결문에 처분이 공제액(7할)을 과세표준에 넣었다는 문장(costInBase), 그 금액의 지급원인이 취득시기 이전에 생겼다는 문장(costBeforeAcq), 취득일을 말하는 문장이 없다(1984.4.30은 매수일, 6.29는 등기일). 공제 전 매각가격이 물건 자체의 가격이라는 판단에서 포함 근거가 있다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "원고들이 1984.4.30 소외 나라로부터 나라명의로 소유권이전등기가 되어 있던 원판시 이 사건 토지들을 매수하고" -/
  f3 : w.fromState = some true
  /-- [s8] 원문: "원고들이 1984.4.30 소외 나라로부터 나라명의로 소유권이전등기가 되어 있던 원판시 이 사건 토지들을 매수하고" -/
  f4 : w.cause = some .sale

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
    ownPrice := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.AcqBase.Cases.C85Nu421
