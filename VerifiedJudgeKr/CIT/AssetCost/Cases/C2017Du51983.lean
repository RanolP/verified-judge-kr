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

이 판결이 스스로 세운 법리로 증명함: deferred_rent_value, no_implicit_pv
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "토지사용기간 만료 후에는 원고에게 해당 건축물의 소유권을 무상으로 이전하기로" -/
  f1 : w.method = .deferredRent
  /-- [s15] 원문: "토지사용기간 만료 시점의 이 사건 각 건축물의 시가를 감정평가한 금액을 전체 토지사용기간으로 안분한 금액" -/
  f2 : w.officeBasis = some .expiryValue

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "실질적으로 이 사건 토지에 대한 임대료의 일부를 후불로 지급받는 것에 해당한다고 보고" -/
  a1 : w.transferIsRent

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OfficeRight w := by
  exact ⟨fun _ => ha.a1, _, hf.f2, by simp [basis, hf.f1]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .deferredRent
    officeBasis := some .expiryValue
    transferIsRent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2017두51983-3 — 검증용(사후 검증)

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s43] 원문: "취득가액 산정에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

**미증명** (rule_gap): 다툼은 협약에 따라 정산받기로 한 사업비가 수도시설이용권의 취득가액인가다. 판결문은 원심 결론을 수긍할 뿐 일반 법리를 적지 않았고, 조문에도 정산분을 원가에서 뺀다는 문언이 없다. 결론을 [법리] 규칙으로 옮긴 증명은 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s42] 원문: "원고에게 정산하기로 한 부분" -/
  f1 : w.reimbursed = true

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

**미증명** (rule_gap): 다툼은 가설건축물이 독립된 감가상각 자산인가다. "다른 자산의 건설을 위한 것"이라는 원심 판단을 사실로 받으면 목표가 그 사실과 같다. 판결문에 일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s45] 원문: "138동의 가설건축물은 1단계 공항시설의 건설을 위한 것" -/
  f1 : w.builtForOtherAsset = true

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

**미증명** (rule_gap): 다툼은 명예퇴직금이 근로의 대가(노무비)인가 위로금인가다. 영 제72조 제1항 제2호의 노무비에 드는지를 가르는 일반 법리가 판결문에 없고, "상시 명예퇴직금은 근로의 대가"라는 규칙은 이 사건 판단(s91)을 법리 모양으로 옮긴 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s84] 원문: "인천국제공항 건설 당시 건설본부에 근무한" -/
  f1 : w.method = .selfMade
  /-- [s90] 원문: "상시적인 명예퇴직의 시행을 예정하고 있는" -/
  f2 : w.regularRetirementPay = true
  /-- [s84] 원문: "건설본부에 근무한 기간이 차지하는 비율에 해당하는 금액" -/
  f3 : w.servedOnConstruction = true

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

**미증명** (rule_gap): 다툼은 기부채납이 끝나지 않은 진입도로의 개설비용이 토지의 자본적 지출인가다. 판결이 든 법리(2006두5502)는 무상 공여한 경우인데, 귀속하기로 한 것만으로 충분하다고 넓힌 부분이 이 판결의 판단(s111)이다. 이를 규칙의 필드 뜻에 넣으면 다툼이 정의에 숨는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s109] 원문: "원고의 공항부지로 진입하는 용도로 개설된" -/
  f1 : w.accessRoadToOwnLand = true
  /-- [s98] 원문: "준공과 동시에 지방자치단체(인천시)에 귀속하며" -/
  f2 : w.roadForPublicDonation = true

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
