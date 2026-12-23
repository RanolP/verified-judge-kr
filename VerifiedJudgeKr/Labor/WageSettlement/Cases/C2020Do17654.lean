import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2021-02-25 선고 2020도17654 (근로기준법위반ㆍ근로자퇴직급여보장법위반ㆍ최저임금법위반)

원문: precedent-kr `형사/대법원/대법원_2021-02-25_2020도17654.md` (sha256 `65b1c40f8935f9f5…`).
문장 대장: `docs/wage36/ledger/2020도17654.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2020Do17654

namespace I1

/-!
## 쟁점 2020도17654-1 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s9] 원문: "근로자성 판단에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 대법원은 근로자성에 관한 원심 판단만 수긍했다. 피고인의 지위(판결문은 '피고인이 운영하는 공소외 주식회사'라고만 적는다), 근로자들의 퇴직, 지급하여야 할 금품, 14일 이내 미지급을 인정한 구절이 판결문에 없어 Offense w의 Employer·Terminated·owed·NonPayment를 채울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로기준법(2017. 11. 28. 법률 제15108호로 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "피해근로자들은 근로기준법이 정한 근로자에 해당한다고 판단하였다" -/
  a1 : w.worker

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    worker := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020도17654-2 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s9] 원문: "근로자성 판단에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 대법원은 근로자성에 관한 원심 판단만 수긍했다. 피고인의 지위, 근로자들의 퇴직과 퇴직일, 퇴직금 지급의무, 14일 이내 미지급을 인정한 구절이 판결문에 없어 Offense w의 Employer·Terminated·owed·NonPayment를 채울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로자퇴직급여 보장법 제9조" -/
  f1 : w.charge = .rba

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "피해근로자들은 근로기준법이 정한 근로자에 해당한다고 판단하였다" -/
  a1 : w.worker

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .rba
    worker := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C2020Do17654
