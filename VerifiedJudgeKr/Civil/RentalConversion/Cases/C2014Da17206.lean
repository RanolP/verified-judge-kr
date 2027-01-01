import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2015-12-23 선고 2014다17206 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2015-12-23_2014다17206.md` (sha256 `2e8f61579582bdbe…`).
문장 대장: `docs/rent21/ledger/2014다17206.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2014Da17206

namespace I1

/-!
## 쟁점 2014다17206-1 — 검증용(사후 검증)

법원의 결론: 분양전환가격의 택지비로 볼 금액은 그 기준에 따른 금액이다
[s13] 원문: "조성원가에 택지개발업무처리지침이 정한 할인율을 적용한 택지공급가격이라고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: land_rate_first_approval, land_self_discount
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 각 아파트를 임대의무기간 5년인 공공건설임대주택으로 건설한 사실" -/
  f1 : w.publicBuilt = some true
  /-- [s12] 원문: "임대의무기간 5년인 공공건설임대주택" -/
  f2 : w.dutyYears = some 5

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 각 아파트는 대한주택공사가 스스로 개발한 택지 위에 직접 공공건설임대주택을 건설한 경우에 해당하므로" -/
  a1 : w.land = some (.selfDeveloped .landPromotion)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LandCostIs w .discountedSupply ∧ RateAtFirstApproval w := by
  exact ⟨⟨hf.f1, Or.inr ⟨.landPromotion, ha.a1, Or.inl ⟨trivial, rfl⟩⟩⟩, hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    dutyYears := some 5
    land := some (.selfDeveloped .landPromotion) }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014다17206-2 — 검증용(사후 검증)

법원의 결론: 추정 조성원가로 셈했다는 이유만으로는 산정기준에 어긋나지 않는다
[s25] 원문: "추정 조성원가와 실제 조성원가의 차액이 분양전환가격 산정에 반영된 범위 내에서 이 사건 분양전환계약이 무효라고 볼 수도 없다"

이 판결이 스스로 세운 법리로 증명함: estimate_self
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 각 아파트를 임대의무기간 5년인 공공건설임대주택으로 건설한 사실" -/
  f1 : w.publicBuilt = some true
  /-- [s12] 원문: "임대의무기간 5년인 공공건설임대주택" -/
  f2 : w.dutyYears = some 5
  /-- [s12] 원문: "미집행 분담금을 공제하지 아니한 추정 조성원가 전액을 택지비로 산정한 다음 이를 기초로 하여 분양전환가격을 산정한 사실" -/
  f3 : w.estimateUsed = some true
  /-- [s12] 원문: "최초 입주자모집공고를 하였는데, 이 사건 토지의 추정 조성원가 전액을 택지비로 산정하여 주택가격을 공고한 사실" -/
  f4 : w.estimateAnnounced = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 각 아파트는 대한주택공사가 스스로 개발한 택지 위에 직접 공공건설임대주택을 건설한 경우에 해당하므로" -/
  a1 : w.land = some (.selfDeveloped .landPromotion)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : EstimateHarmless w := by
  exact ⟨hf.f1, hf.f3, Or.inr ⟨ha.a1, hf.f4⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    dutyYears := some 5
    land := some (.selfDeveloped .landPromotion)
    estimateUsed := some true
    estimateAnnounced := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2014다17206-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s30] 원문: "같은 취지의 원심판단은 정당하고"

**미증명** (no_facts): 법원의 결론은 건축비의 의미에 관한 해석이다. 산정에 쓴 건축비·표준건축비·실제 건축비의 금액이 판결문에 없어 규칙 `CostOk`의 성부를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 각 아파트를 임대의무기간 5년인 공공건설임대주택으로 건설한 사실" -/
  f1 : w.publicBuilt = some true
  /-- [s12] 원문: "임대의무기간 5년인 공공건설임대주택" -/
  f2 : w.dutyYears = some 5

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    dutyYears := some 5 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2014다17206-4 — 검증용(사후 검증)

법원의 결론: 그 항목은 실제 건축비에 들지 않는다
[s37] 원문: "이와 다른 전제에서 자기자본비용과 정상이윤이 실제 건축비에 포함된다고 판단하였으니"

이 판결이 스스로 세운 법리로 증명함: cost_no_own_capital, cost_no_profit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 각 아파트를 임대의무기간 5년인 공공건설임대주택으로 건설한 사실" -/
  f1 : w.publicBuilt = some true
  /-- [s12] 원문: "임대의무기간 5년인 공공건설임대주택" -/
  f2 : w.dutyYears = some 5
  /-- [s37] 원문: "원심은 이와 다른 전제에서 자기자본비용과 정상이윤이 실제 건축비에 포함된다고 판단하였으니" -/
  f3 : w.costItems = [.ownCapital, .normalProfit]

theorem holding (w : World) (hf : Findings w) : CostItemsOut w := by
  refine ⟨by simp [hf.f3], ?_⟩
  intro i hi
  simp [hf.f3] at hi
  rcases hi with rfl | rfl <;> simp [CostItem.Counted]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    dutyYears := some 5
    costItems := [.ownCapital, .normalProfit] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.RentalConversion.Cases.C2014Da17206
