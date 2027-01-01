import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2015-01-15 선고 2012두7608 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-01-15_2012두7608.md` (sha256 `474bb7239f2c94ea…`).
문장 대장: `docs/cit19/ledger/2012두7608.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2012Du7608

namespace I1

/-!
## 쟁점 2012두7608-1 — 검증용(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s27] 원문: "따라서 의약품 도매상이 약국 등 개설자에게 의약품 판매촉진의 목적으로 이른바 ‘리베이트’라고 불리는 금전을 지급하는 것은 약사법 등 관계 법령이 이를 명시적으로 금지하고 있지 않더라도 사회질서에 위반하여 지출된 것에 해당하여 그 비용은 손금에 산입할 수 없다고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: rebate
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "태영약품이 약국 등 소매상에게 지급한 제1비용" -/
  f1 : w.paidPharmacy = true
  /-- [s15] 원문: "제1비용은 의약품 판매촉진을 위하여 사전 약정에 따라 지급된 장려금이고" -/
  f2 : w.drugPromotion = true

theorem holding (w : World) (hf : Findings w) : NotDeductible w := by
  exact .pharmacyRebate hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paidPharmacy := true
    drugPromotion := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012두7608-2 — 검증용(사후 검증)

법원의 결론: 손금에 산입한다
[s17] 원문: "앞서 본 법리에 비추어 기록을 살펴보면, 원심의 이러한 판단 중 제2비용 및 제3비용에 관한 부분은 정당한 것으로 수긍할 수 있다"

**미증명** (other): 다툼은 사례금이 통상적 비용인가, 사회질서 위반인가이다. 법령상 금지되지 않았다는 것만으로 손금이 되는 규칙이 없고(같은 판결이 부정한다), 원심 판단을 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "종합병원에 납품하는 데에 제약회사의 협력을 받기 위하여 지급된 사례금" -/
  f1 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Deduction.Cases.C2012Du7608
