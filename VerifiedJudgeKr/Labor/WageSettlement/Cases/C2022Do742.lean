import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2022-06-30 선고 2022도742 (근로기준법위반·근로자퇴직급여보장법위반)

원문: precedent-kr `형사/대법원/대법원_2022-06-30_2022도742.md` (sha256 `fed8e13387743c99…`).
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

**미증명** (no_facts): 퇴직금을 14일 이내에 지급하지 않았다는 인정(NonPayment)이 없다. 원심 판단 소개(s12)는 '퇴직금을 지급하지 않은 데에' 고의가 인정된다고만 하고 언제까지 지급하지 않았는지를 적지 않았다. 퇴직금 지급의무(owed)를 따로 판단한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "퇴직급여법위반 부분" -/
  f1 : w.charge = .rba
  /-- [s17] 원문: "공소외인은 피고인의 교회에서 2018. 6. 27.까지 근무하다가 퇴직하였으므로" -/
  f2 : w.endKind = some .retire
  /-- [s17] 원문: "2018. 6. 27.까지 근무하다가 퇴직하였으므로" -/
  f3 : w.endDate = some 20180627

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "근로기준법과 「근로자퇴직급여 보장법」(이하 ‘퇴직급여법’이라 한다)에서 정한 근로자에 해당한다고 판단하였다" -/
  a1 : w.worker
  /-- [s12] 원문: "피고인이 공소외인의 사용자로서" -/
  a2 : Employer w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.worker ∧ Employer w ∧ Terminated w := by
  refine ⟨ha.a1, ha.a2, ?_⟩
  simp [Terminated, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .rba
    endKind := some .retire
    endDate := some 20180627
    worker := True
    actsForOwner := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, Employer]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022도742-2 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s18] 원문: "피고인에게 이 부분 임금과 수당 미지급으로 인한 근로기준법 위반죄의 고의가 있었다고 단정하기 어렵다"

이 판결이 스스로 세운 법리로 증명함: dispute_ground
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
  /-- [s18] 원문: "위 임금 부분과 연차유급휴가 미사용 수당 부분의 지급의무 존부에 관하여 다툴 만한 근거가 있어" -/
  a1 : w.disputable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  have _ := hf.f1
  exact exempt_of_noIntent w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    endDate := some 20180627
    disputable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C2022Do742
