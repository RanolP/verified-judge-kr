import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2006-11-23 선고 2005두4731 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-11-23_2005두4731.md` (sha256 `addf45e9a482c927…`).
문장 대장: `docs/cit34/ledger/2005두4731.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2005Du4731

namespace I2

/-!
## 쟁점 2005두4731-2 — 보정용

법원의 결론: 과세처분이 위법하다
[s15] 원문: "당해 사업연도에 귀속된 대손금으로 보아 손금에 산입함이 상당할 것이나"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "주채무자인 경희종합건설은 부도로 관할 세무서장으로부터 국세결손처분을 받아" -/
  f1 : w.ground = .insolvency

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "그에 대한 구상채권을 행사할 수 없는 상태였고" -/
  a1 : w.confirmedUncollectible

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : GroundMet w := by
  simp only [GroundMet, hf.f1]
  exact ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .insolvency
    confirmedUncollectible := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2005두4731-3 — 보정용

법원의 결론: 과세처분(대손 부인·익금산입·충당금 부인)이 적법하다
[s15] 원문: "이를 곧바로 당해 사업연도의 손금으로 산입할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "세원건설이 청주지방법원으로부터 화의인가결정을 받아" -/
  f1 : w.ground = .insolvency

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "2004년 이후부터 구상권 행사가 가능한 상태에 있었음" -/
  a1 : ¬ w.confirmedUncollectible

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ LossDeductible w := by
  intro h
  have hg := h.2.2.2.2.2.1
  simp [GroundMet, hf.f1] at hg
  exact ha.a1 hg

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .insolvency
    confirmedUncollectible := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.BadDebt.Cases.C2005Du4731
