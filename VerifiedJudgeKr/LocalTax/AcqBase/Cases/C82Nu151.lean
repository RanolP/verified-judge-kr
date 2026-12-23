import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1984-03-13 선고 82누151 (등록세추징과세처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-03-13_82누151.md` (sha256 `96fd6fa3140ad46e…`).
문장 대장: `docs/acq10/ledger/82누151.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C82Nu151

namespace I1

/-!
## 쟁점 82누151-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s14] 원문: "위 지방세법에서 말하는 사실상의 취득가격의 일부를 이루는 것이라고 봄이 상당하다"

이 판결이 스스로 세운 법리로 증명함: real_payment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "위 대금 상당액에 위 연체료 상당액을 합산한 금액을 과세표준으로 산출한 등록세액에서 위 기납부세액을 공제하여" -/
  f3 : w.costInBase = some true
  /-- [s14] 원문: "이 사건 토지매매 대금지급의 지체로 인한 연체료 금 1,066,491,543원" -/
  f4 : w.costKind = some .lateFee
  /-- [s8] 원문: "원고가 1978.9.18 서울특별시로부터" -/
  f5 : w.fromState = some true
  /-- [s8] 원문: "대금 190억원에 매수함에 있어" -/
  f6 : w.cause = some .sale

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "그 명목은 연체료이나 취득자인 원고가 실질적으로 그 토지의 취득을 위하여 지급한 금액이라 할 것이므로" -/
  a1 : w.paidAsPrice

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CostGrounded w := by
  exact ⟨hf.f3, .asPrice, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    costInBase := some true
    costKind := some .lateFee
    fromState := some true
    cause := some .sale
    paidAsPrice := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C82Nu151
