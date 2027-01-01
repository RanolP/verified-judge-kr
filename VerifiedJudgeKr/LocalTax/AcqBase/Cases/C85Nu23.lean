import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1985-03-26 선고 85누23 (등록세등추징과세처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-03-26_85누23.md` (sha256 `e112d91d094c0117…`).
문장 대장: `docs/acq10/ledger/85누23.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C85Nu23

namespace I1

/-!
## 쟁점 85누23-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s12] 원문: "위 “사실상의 취득”의 일부를 이루는 것이라고 판단한 것은 정당하고"

**미증명** (no_facts): 판결문에 처분이 연체료를 과세표준에 넣었다는 문장(costInBase)과 연체료의 지급원인이 취득시기 이전에 생겼다는 문장(costBeforeAcq)이 없다. 취득일·매도인도 적혀 있지 않다. 연체료에 포함 근거(실질적으로 취득을 위하여 지급한 금액)가 있다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s12] 원문: "토지매매대금 지급의 지체로 인한 원판시 연체료" -/
  f3 : w.cause = some .sale
  /-- [s12] 원문: "토지매매대금 지급의 지체로 인한 원판시 연체료" -/
  f4 : w.costKind = some .lateFee

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "그 명목은 연체료이나 취득자인 원고가 실질적으로 그 토지의 취득을 위하여 지급한 금액으로서" -/
  a1 : w.paidAsPrice

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ g, CostGroundMet w g := by
  exact ⟨.asPrice, Or.inl ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .sale
    costKind := some .lateFee
    paidAsPrice := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C85Nu23
