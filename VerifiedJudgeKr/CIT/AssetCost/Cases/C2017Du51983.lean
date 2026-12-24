import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2022-01-27 선고 2017두51983 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-01-27_2017두51983.md` (sha256 `d2beebf3695c0703…`).
문장 대장: `docs/cit41/ledger/2017두51983.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2017Du51983

namespace I1

/-!
## 쟁점 2017두51983-1 — 검증용(사후 검증)

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s32] 원문: "안분한 금액을 임대료로 보아 익금에 산입하여야 한다"

이 판결이 스스로 세운 법리로 증명함: no_implicit_pv
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "토지사용기간 만료 후에는 원고에게 해당 건축물의 소유권을 무상으로 이전하기로" -/
  f1 : w.method = .deferredRent
  /-- [s15] 원문: "토지사용기간 만료 시점의 이 사건 각 건축물의 시가를 감정평가한 금액을 전체 토지사용기간으로 안분한 금액" -/
  f2 : w.officeBasis = some .expiryValue

theorem holding (w : World) (hf : Findings w) : OfficeRight w := by
  exact ⟨_, hf.f2, by simp [basis, hf.f1]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .deferredRent
    officeBasis := some .expiryValue }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2017두51983-3 — 검증용(사후 검증)

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s43] 원문: "취득가액 산정에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s42] 원문: "원고에게 정산하기로 한 부분" -/
  f1 : w.reimbursed = true

theorem holding (w : World) (hf : Findings w) : ¬ BorneCost w := by
  intro h
  rw [BorneCost, hf.f1] at h
  cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reimbursed := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2017두51983-4 — 검증용(사후 검증)

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s46] 원문: "자산의 취득가액에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s45] 원문: "138동의 가설건축물은 1단계 공항시설의 건설을 위한 것" -/
  f1 : w.builtForOtherAsset = true

theorem holding (w : World) (hf : Findings w) : PartOfMainAsset w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    builtForOtherAsset := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

namespace I8

/-!
## 쟁점 2017두51983-8 — 검증용(사후 검증)

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s91] 원문: "취득가액에 포함된다고 보아야 하고"

이 판결이 스스로 세운 법리로 증명함: retirement_labor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s84] 원문: "인천국제공항 건설 당시 건설본부에 근무한" -/
  f1 : w.method = .selfMade
  /-- [s90] 원문: "상시적인 명예퇴직의 시행을 예정하고 있는" -/
  f2 : w.regularRetirementPay = true
  /-- [s84] 원문: "건설본부에 근무한 기간이 차지하는 비율에 해당하는 금액" -/
  f3 : w.servedOnConstruction = true

theorem holding (w : World) (hf : Findings w) : LaborCostOfConstruction w := by
  exact ⟨hf.f1, hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .selfMade
    regularRetirementPay := true
    servedOnConstruction := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I8

namespace I9

/-!
## 쟁점 2017두51983-9 — 검증용(사후 검증)

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s111] 원문: "그 개설비용은 원고의 공항부지의 자본적 지출에 해당한다고 봄이 타당하고"

이 판결이 스스로 세운 법리로 증명함: road_capex
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s109] 원문: "원고의 공항부지로 진입하는 용도로 개설된" -/
  f1 : w.accessRoadToOwnLand = true
  /-- [s98] 원문: "준공과 동시에 지방자치단체(인천시)에 귀속하며" -/
  f2 : w.roadForPublicDonation = true

theorem holding (w : World) (hf : Findings w) : LandCapex w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accessRoadToOwnLand := true
    roadForPublicDonation := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I9

end VJK.CIT.AssetCost.Cases.C2017Du51983
