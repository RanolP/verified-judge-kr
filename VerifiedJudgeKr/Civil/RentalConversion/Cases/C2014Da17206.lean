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

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s13] 원문: "조성원가에 택지개발업무처리지침이 정한 할인율을 적용한 택지공급가격이라고 보아야 한다"

**미증명** (rule_gap): 규칙은 택지비의 항목별 산정을 다루지 않는다(Rules.lean "다루지 않는 것"). 할인율과 그 적용 기준 시점(최초 사업계획 승인 무렵)을 옮길 어휘가 없다.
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

end I1

namespace I2

/-!
## 쟁점 2014다17206-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s25] 원문: "추정 조성원가와 실제 조성원가의 차액이 분양전환가격 산정에 반영된 범위 내에서 이 사건 분양전환계약이 무효라고 볼 수도 없다"

**미증명** (rule_gap): 규칙은 택지비의 항목별 산정을 다루지 않는다(Rules.lean "다루지 않는 것"). 법원은 추정 조성원가를 기초로 했다는 사유만으로는 무효가 아니라고 했고, 할인율과 건축비는 달리 보아 파기환송했으므로 계약 전체가 산정기준 안이라고 결론 낸 것은 아니다.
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

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s37] 원문: "이와 다른 전제에서 자기자본비용과 정상이윤이 실제 건축비에 포함된다고 판단하였으니"

**미증명** (rule_gap): 규칙은 실제 건축비(`costActual`)를 금액으로만 받고 어떤 항목이 들어가는지는 다루지 않는다. 법원의 결론은 둘 다 실제 건축비에 포함되지 않는다는 것이다(s35, s36).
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

end I4

end VJK.Civil.RentalConversion.Cases.C2014Da17206
