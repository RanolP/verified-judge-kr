import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2024-12-12 선고 2023도5476 (근로기준법위반·근로자퇴직급여보장법위반)

원문: precedent-kr `형사/대법원/대법원_2024-12-12_2023도5476.md` (sha256 `ff79b84074515927…`).
문장 대장: `docs/wage36/ledger/2023도5476.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2023Do5476

namespace I1

/-!
## 쟁점 2023도5476-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s23] 원문: "필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 대법원은 연차휴가 미사용수당 청구권이 발생했는지(지급의무가 있는지)를 판단하지 않았다. 강사별 근로 개시일부터 기산한 계속근로기간별로 상시 5인 이상 사업장인지를 심리하라며 무죄 부분을 파기환송했다(s21~s23).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023도5476-2 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s27] 원문: "근로자퇴직급여 보장법 위반죄의 고의와 그 증명책임, 이 사건 강사들의 근로자성에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 대법원은 유죄 부분에 대한 피고인의 상고이유(고의, 근로자성)를 배척했을 뿐이고 원심의 사실인정을 옮기지 않았다. 피고인의 지위, 강사들의 퇴직과 퇴직일, 퇴직금 지급의무, 14일 이내 미지급을 인정한 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "근로자퇴직급여 보장법 위반죄" -/
  f1 : w.charge = .rba

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "이 사건 강사들의 근로자성에 관한 법리를 오해한 잘못이 없다" -/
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

end VJK.Labor.WageSettlement.Cases.C2023Do5476
