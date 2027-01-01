import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1997-12-26 선고 97누10178 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-12-26_97누10178.md` (sha256 `73d5fb19706050de…`).
문장 대장: `docs/acq10/ledger/97누10178.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C97Nu10178

namespace I2

/-!
## 쟁점 97누10178-2 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s14] 원문: "그 사실상의 취득가격을 이 사건 부동산에 대한 취득세 과세표준으로 정하여야 할 것이고, 소론과 같이 과세시가표준액을 과세표준으로 정할 수는 없다 할 것이다"

**미증명** (no_facts): 판결문에 처분이 과세표준으로 삼은 가액의 종류(basis)를 말하는 문장이 없고, 취득일을 인정한 문장도 없어(1994. 8. 3.은 낙찰일이다) 구법 표기 없는 법률의 버전(OldRegime, 법률 제2593호 이후)을 정할 수 없다. 법인장부 사유의 사실·판단 부분만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m8] 원문: "구 지방세법시행령(1995. 8. 21. 대통령령 제14753호로 개정되기 전의 것) 제82조의2 제1항 제2호" -/
  f2 : w.decreeBefore = some 14753
  /-- [s10] 원문: "원고 법인은" -/
  f3 : w.acquirerCorp = some true
  /-- [s10] 원문: "소외 한국전력공사가 시행하는 입찰에 참가하여 이 사건 토지를 낙찰받은 사실" -/
  f4 : w.cause = some .sale
  /-- [s14] 원문: "이 사건 부동산은 원고 법인의 원장에 의하여 사실상의 취득가격이 입증된다는 것이므로" -/
  f5 : w.corpBooks = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원심이 확정한 바에 의하면 이 사건 부동산은 원고 법인의 원장에 의하여 사실상의 취득가격이 입증된다는 것이므로" -/
  a1 : w.booksProve

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.corpBooks = some true ∧ w.booksProve := by
  exact ⟨hf.f5, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14753
    acquirerCorp := some true
    cause := some .sale
    corpBooks := some true
    booksProve := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 97누10178-3 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s17] 원문: "이 사건 부동산의 취득세 과세표준인 사실상의 취득가격에 포함된다고 할 것이다"

**미증명** (no_facts): 판결문에 처분이 그 비용을 과세표준에 넣었다(costInBase)는 것을 말하는 문장이 없다. 담합입찰비의 지급원인이 취득시기 이전에 발생·확정되었다는 구절도 없다. 실질적으로 취득 대가로 지급되었다는 포함 근거와 다른 물건·권리에 관한 것이 아니라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m8] 원문: "구 지방세법시행령(1995. 8. 21. 대통령령 제14753호로 개정되기 전의 것) 제82조의2 제1항 제2호" -/
  f2 : w.decreeBefore = some 14753
  /-- [s10] 원문: "원고 법인은" -/
  f3 : w.acquirerCorp = some true
  /-- [s10] 원문: "소외 한국전력공사가 시행하는 입찰에 참가하여 이 사건 토지를 낙찰받은 사실" -/
  f4 : w.cause = some .sale
  /-- [s17] 원문: "다른 입찰자와 담합하면서 지급한 비용 이른바 담합입찰비" -/
  f5 : w.costKind = some .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "실질적으로는 이 사건 부동산의 취득 대가의 일부에 해당하는 것이고" -/
  a1 : w.paidAsPrice
  /-- [s17] 원문: "이 사건 부동산 아닌 다른 물건이나 권리에 관하여 지급된 것은 아니라고 보아야 할 것이므로" -/
  a2 : ¬ w.otherObject

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : CostGroundMet w .asPrice ∧ ¬ w.otherObject := by
  exact ⟨Or.inl ha.a1, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14753
    acquirerCorp := some true
    cause := some .sale
    costKind := some .other
    paidAsPrice := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.AcqBase.Cases.C97Nu10178
