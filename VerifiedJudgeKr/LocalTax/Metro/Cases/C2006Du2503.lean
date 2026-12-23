import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2006-06-15 선고 2006두2503 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-06-15_2006두2503.md` (sha256 `0f006e7a237cbc4f…`).
문장 대장: `docs/metro13/ledger/2006두2503.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2006Du2503

namespace I1

/-!
## 쟁점 2006두2503-1 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s9] 원문: "비영리법인인 원고는 위 규정 소정의 정부출자법인에 해당한다고 볼 수 없다"

**미증명** (no_facts): 판결문이 "판시와 같은 사실"이라고만 하고 사실을 적지 않았다. 등기부상 본점 소재지 용인이 대도시 밖이라는 구절, 이 사건 건물의 소재지, 부동산 취득일·등기일과 전입일, 전입과 관련하여 취득했다는 판단 구절이 없어 본문 요건(전입 경로, 부동산 소재지, 범위)을 끌어낼 수 없다. 법원이 이 쟁점에서 판단한 것은 중과 제외 업종(정부출자법인)에 해당하지 않는다는 것뿐이고, 그것만으로는 허용된 목표(Heavy w 등)가 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 지방세법(2005. 1. 5. 법률 제7332호로 개정되기 전의 것) 제131조" -/
  f1 : w.lawBefore = some 7332
  /-- [m4] 원문: "구 지방세법 시행령(2005. 1. 5. 대통령령 제18669호로 개정되기 전의 것) 제101조 제1항 제31호" -/
  f2 : w.decreeBefore = some 18669
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s22] 원문: "법 제138조 제1항 제3호의" -/
  f4 : w.basis = .metroCorp
  /-- [s21] 원문: "이 사건 건물에 설치된 원고의 사무소로 실질적인 본점 전입이 이루어진 것으로 보아야 한다" -/
  f5 : w.eventKind = .relocation

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "비영리법인인 원고는 위 규정 소정의 정부출자법인에 해당한다고 볼 수 없다" -/
  a1 : ¬ w.exemptIndustry

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ExemptUse w := by
  exact not_exemptUse_of_not_industry w ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7332
    decreeBefore := some 18669
    eventKind := .relocation }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006두2503-2 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s18] 원문: "부동산임대업이 그 설립목적을 위하여 수행하는 사업이라고 볼 수도 없다"

**미증명** (no_facts): 판결문이 "판시와 같은 사실"이라고만 하고 사실을 적지 않았다. 등기부상 본점 소재지 용인이 대도시 밖이라는 구절, 이 사건 건물의 소재지, 부동산 취득일·등기일과 전입일, 전입과 관련하여 취득했다는 판단 구절이 없어 본문 요건(전입 경로, 부동산 소재지, 범위)을 끌어낼 수 없다. 법원이 이 쟁점에서 판단한 것은 임대한 부분이 제외 업종에 직접 사용되지 않는다는 것뿐이고, 그것만으로는 허용된 목표(Heavy w 등)가 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m5] 원문: "구 지방세법(2005. 1. 5. 법률 제7332호로 개정되기 전의 것) 제131조" -/
  f1 : w.lawBefore = some 7332
  /-- [m4] 원문: "구 지방세법 시행령(2005. 1. 5. 대통령령 제18669호로 개정되기 전의 것) 제101조 제1항 제31호" -/
  f2 : w.decreeBefore = some 18669
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s22] 원문: "법 제138조 제1항 제3호의" -/
  f4 : w.basis = .metroCorp
  /-- [s21] 원문: "이 사건 건물에 설치된 원고의 사무소로 실질적인 본점 전입이 이루어진 것으로 보아야 한다" -/
  f5 : w.eventKind = .relocation

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "원고가 이 사건 건물 중 1층 내지 8층을 금융기관 등에 임대한 것을 그 목적 사업에 해당한다고 보기 어려울" -/
  a1 : ¬ w.directUse

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ExemptUse w := by
  exact not_exemptUse_of_not_direct w ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7332
    decreeBefore := some 18669
    eventKind := .relocation }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2006두2503-3 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s21] 원문: "원심의 사실인정과 판단도 옳은 것으로 수긍이 가고"

**미증명** (no_facts): 법원은 실질적인 본점 전입이 있었다고 판단했다(deFactoMove). 그러나 TriggerMet w에는 전입 경로(RouteOk)가 필요한데, 등기부상 본점 소재지 용인이 대도시 밖이라는 구절과 이 사건 건물의 소재지를 말하는 구절이 판결문에 없다(피고 표시에서 소재지를 짐작하지 않았다). 남는 것은 실질적 전입이라는 판단 전제 하나뿐이어서 부분 증명도 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m5] 원문: "구 지방세법(2005. 1. 5. 법률 제7332호로 개정되기 전의 것) 제131조" -/
  f1 : w.lawBefore = some 7332
  /-- [m4] 원문: "구 지방세법 시행령(2005. 1. 5. 대통령령 제18669호로 개정되기 전의 것) 제101조 제1항 제31호" -/
  f2 : w.decreeBefore = some 18669
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s22] 원문: "법 제138조 제1항 제3호의" -/
  f4 : w.basis = .metroCorp
  /-- [s21] 원문: "이 사건 건물에 설치된 원고의 사무소로 실질적인 본점 전입이 이루어진 것으로 보아야 한다" -/
  f5 : w.eventKind = .relocation

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "이 사건 건물에 설치된 원고의 사무소로 실질적인 본점 전입이 이루어진 것으로 보아야 한다" -/
  a1 : w.deFactoMove

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7332
    decreeBefore := some 18669
    eventKind := .relocation
    deFactoMove := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.Metro.Cases.C2006Du2503
