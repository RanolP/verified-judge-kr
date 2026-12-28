import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2007-01-25 선고 2005두9583 (토지수용재결처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2007-01-25_2005두9583.md` (sha256 `506022908050bdb1…`).
문장 대장: `docs/plan48/ledger/2005두9583.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2005Du9583

namespace I1

/-!
## 쟁점 2005두9583-1 — 보정용

법원의 결론: 수용할 수 있다(다툰 요건을 갖췄다)
[s11] 원문: "원고의 주장을 배척한 것은 정당하다"

**미증명** (no_facts): 건축물을 수용했다는 사실과 그 건축물이 사업에 필요하다는 판단을 법원이 직접 말한 구절이 없다(건축물 수용은 배척된 주장 안에만 나온다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 도시계획시설사업의 시행자인 서울특별시장" -/
  f1 : w.selfExecuting = some true
  /-- [s14] 원문: "이를 각 고시한 것" -/
  f2 : w.planNoticed = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "별도의 인가절차가 필요 없음은 명백하다" -/
  a1 : w.approvalExempt = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Implementer w ∧ PlanInPlace w := by
  exact ⟨Or.inl hf.f1, Or.inr ha.a1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    selfExecuting := some true
    planNoticed := some true
    approvalExempt := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두9583-2 — 보정용

법원의 결론: 수용할 수 있다(다툰 요건을 갖췄다)
[s17] 원문: "권한 있는 관할청에 의한 적법한 인가·고시가 없었다는 원고의 주장을 배척한 결론은 정당하고"

**미증명** (rule_gap): 순환: 인가가 필요 없다는 것(s16)이 다툰 점에 대한 법원의 판단이라 전제로 받지 않았다. 실시계획 작성·인가·고시 권한의 위임도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 도시계획시설사업의 시행자인 서울특별시장" -/
  f1 : w.selfExecuting = some true
  /-- [s14] 원문: "이를 각 고시한 것" -/
  f2 : w.planNoticed = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    selfExecuting := some true
    planNoticed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.UrbanPlan.Cases.C2005Du9583
