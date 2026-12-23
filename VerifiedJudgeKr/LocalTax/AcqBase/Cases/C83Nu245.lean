import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1985-02-26 선고 83누245 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-02-26_83누245.md` (sha256 `c2dccefbe6e1cfe2…`).
문장 대장: `docs/acq10/ledger/83누245.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C83Nu245

namespace I2

/-!
## 쟁점 83누245-2 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s21] 원문: "이는 위에서 말하는 사실상의 취득가격의 일부를 이루는 것으로 봄이 상당하다 할 것인바"

**미증명** (no_facts): 판결문에 처분이 연체료를 과세표준에 넣었다는 문장(costInBase)과 연체료의 지급원인이 취득시기 이전에 생겼다는 문장(costBeforeAcq)이 없다. 지방자치단체로부터의 취득이어서 제5항 제1호 사유가 충족된다는 점과, 연체료에 포함 근거(실질적으로 취득을 위하여 지급한 금액)가 있다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s15] 원문: "원고가 이 사건 부동산을 소외 서울특별시로부터 1981.3.23 취득한 다음" -/
  f3 : w.acqDate = 19810323
  /-- [s15] 원문: "원고가 이 사건 부동산을 소외 서울특별시로부터 1981.3.23 취득한 다음" -/
  f4 : w.fromState = some true
  /-- [s21] 원문: "이 사건 부동산의 매매대금지급의 지체로 인한 연체료" -/
  f5 : w.cause = some .sale
  /-- [s21] 원문: "이 사건 부동산의 매매대금지급의 지체로 인한 연체료" -/
  f6 : w.costKind = some .lateFee

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "그 명목은 비록 연체료이나 취득자인 원고가 실질적으로 그 부동산의 취득을 위하여 지급한 금액이라 할 것이니" -/
  a1 : w.paidAsPrice

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : GroundMet w .state ∧ ∃ g, CostGroundMet w g := by
  refine ⟨⟨?_, hf.f4⟩, .asPrice, ha.a1⟩
  simp [lawOn, hf.f1, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := 19810323
    fromState := some true
    cause := some .sale
    costKind := some .lateFee
    paidAsPrice := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.AcqBase.Cases.C83Nu245
