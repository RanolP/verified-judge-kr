import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2022-06-30 선고 2022도742 (근로기준법위반·근로자퇴직급여보장법위반)

원문: precedent-kr `형사/대법원/대법원_2022-06-30_2022도742.md` (sha256 `fed8e13387743c99…`).
원심: 춘천지방법원 2021-12-24 선고 2020노1052, precedent-kr `형사/대법원/춘천지방법원_2021-12-24_2020노1052.md` (sha256 `c0c9b70cfee9fe1a…`).
문장 대장: `docs/wage36/ledger/2022도742.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2022Do742

namespace I1

/-!
## 쟁점 2022도742-1 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s13] 원문: "퇴직급여법위반 부분에 관한 원심의 판단은 정당하고"

**미증명** (rule_gap): 원심 2020노1052 a85(퇴직일부터 14일 이내 미지급)를 가져와 NonPayment w까지 부분 증명했다. 원심 a59의 지급의무 판단까지 받으면 Offense w가 나오지만, Offense w는 대법원에서 다툰 퇴직급여법 위반의 고의를 담지 않는다. 고의(¬ w.disputable)는 사실에서 끌어내는 규칙이 없고 전제로 받으면 결론을 받는 것이다. Offense w를 약한 목표로 셀지는 사람이 정할 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "퇴직급여법위반 부분" -/
  f1 : w.charge = .rba
  /-- [s17] 원문: "공소외인은 피고인의 교회에서 2018. 6. 27.까지 근무하다가 퇴직하였으므로" -/
  f2 : w.endKind = some .retire
  /-- [s17] 원문: "2018. 6. 27.까지 근무하다가 퇴직하였으므로" -/
  f3 : w.endDate = some 20180627
  /-- [원심 춘천지방법원 2021-12-24 선고 2020노1052 · a85] 원문: "각각 그 퇴직일로부터 14일 이내에 지급하지 아니하였다"
  상급심이 수긍함: [s13] "퇴직급여법위반 부분에 관한 원심의 판단은 정당하고" -/
  f4 : w.paidWithin14 = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "근로기준법과 「근로자퇴직급여 보장법」(이하 ‘퇴직급여법’이라 한다)에서 정한 근로자에 해당한다고 판단하였다" -/
  a1 : w.worker
  /-- [s12] 원문: "피고인이 공소외인의 사용자로서" -/
  a2 : Employer w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.worker ∧ Employer w ∧ Terminated w ∧ NonPayment w := by
  refine ⟨ha.a1, ha.a2, ?_, nonPayment_since1981 w hf.f3 (by decide) (Or.inl hf.f4)⟩
  simp [Terminated, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .rba
    endKind := some .retire
    endDate := some 20180627
    worker := True
    actsForOwner := True
    paidWithin14 := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, Employer, OutwardOwner, BusinessManager, ActualManager]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022도742-2 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s18] 원문: "피고인에게 이 부분 임금과 수당 미지급으로 인한 근로기준법 위반죄의 고의가 있었다고 단정하기 어렵다"

이 판결이 스스로 세운 법리로 증명함: dispute_ground, prescribed_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa
  /-- [s17] 원문: "공소외인은 피고인의 교회에서 2018. 6. 27.까지 근무하다가 퇴직하였으므로" -/
  f2 : w.endKind = some .retire
  /-- [s17] 원문: "2018. 6. 27.까지 근무하다가 퇴직하였으므로" -/
  f3 : w.endDate = some 20180627

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "근로기준법 제49조가 정한 3년의 소멸시효 기간이 이미 경과한 것으로 보인다" -/
  a1 : w.prescriptionRun

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  have _ := hf.f1
  exact exempt_of_noIntent w (Or.inr (Or.inr (Or.inl ha.a1)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    endDate := some 20180627
    prescriptionRun := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C2022Do742
