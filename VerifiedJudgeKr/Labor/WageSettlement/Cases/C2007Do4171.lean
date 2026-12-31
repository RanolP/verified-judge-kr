import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2007-08-23 선고 2007도4171 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2007-08-23_2007도4171.md` (sha256 `673dbeaaac2e4c66…`).
문장 대장: `docs/wage36/ledger/2007도4171.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2007Do4171

namespace I1

/-!
## 쟁점 2007도4171-1 — 보정용

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s15] 원문: "‘퇴직금 지급의무의 존부에 관하여 다툴 만한 근거가 있어 사용자가 퇴직금을 지급하지 아니한 데에 상당한 이유가 있는 경우’에 해당한다고 할 수 없다"

**미증명** (no_facts): 법원은 고의(다툴 만한 근거)만 판단하고 파기환송했다. Offense w에 필요한 근로자성(worker), 지급하여야 할 퇴직금이라는 판단(owed), 14일 이내 미지급(NonPayment)을 법원이 인정한 구절이 없다. 퇴직일(2005. 10. 1.)·퇴직금 액수·14일 이내 미지급은 공소사실 요지(s7)에만 있고, 원심 인정사실(s9)도 '퇴직금을 지급하지 않은 사실'이라고만 한다. 다툴 만한 근거가 없다는 판단만으로 ¬ NoIntent w를 결론으로 삼는 것은 순환이라 목표에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로기준법(2007. 4. 11. 법률 제8372호로 전문 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa
  /-- [s15] 원문: "이는 공소외인이 퇴직한 이후에 작성된 것인 점" -/
  f2 : w.endKind = some .retire

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "‘퇴직금 지급의무의 존부에 관하여 다툴 만한 근거가 있어 사용자가 퇴직금을 지급하지 아니한 데에 상당한 이유가 있는 경우’에 해당한다고 할 수 없다" -/
  a1 : ¬ w.disputable
  /-- [s15] 원문: "사용자인 피고인이" -/
  a2 : Employer w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Terminated w ∧ Employer w ∧ ¬ w.disputable := by
  exact ⟨by simp [Terminated, hf.f2], ha.a2, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    role := some .owner }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, Employer, OutwardOwner, BusinessManager, ActualManager]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2007Do4171
