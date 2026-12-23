import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2023-09-21 선고 2021도11675 (근로자퇴직급여보장법위반[의료소비자생활협동조합의 봉직의가 근로기준법상 ‘근로자’에 해당하는지 여부가 문제되는 사건])

원문: precedent-kr `형사/대법원/대법원_2023-09-21_2021도11675.md` (sha256 `d4b13d2ccd7896b0…`).
문장 대장: `docs/wage36/ledger/2021도11675.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2021Do11675

namespace I1

/-!
## 쟁점 2021도11675-1 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s29] 원문: "공소외 1은 임금을 목적으로 종속적인 관계에서 사용자에게 근로를 제공한 근로기준법상의 근로자에 해당한다고 보인다"

**미증명** (no_facts): 대법원은 근로자성만 판단하고(무죄 원심을 파기환송) 나머지 요건은 판단하지 않았다. 공소외 1의 퇴직과 퇴직일, 퇴직금 지급의무, 14일 이내 미지급은 공소사실 요지(s10)에만 나오고 법원이 인정한 구절이 없다. 인정사실은 계약기간(2017. 8. 1.부터 2019. 7. 31.까지 진료업무를 수행하기로 한 계약, s23)까지만 적는다. 피고인의 지위는 '이 사건 조합의 대표자'(s21)라고만 인정되어 Role로 옮기지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로자퇴직급여 보장법(2021. 4. 13. 법률 제18038호로 개정되기 전의 것) 제2조 제1호, 제9조" -/
  f1 : w.charge = .rba

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "근로기준법상의 근로자에 해당한다고 보인다" -/
  a1 : w.worker

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .rba
    worker := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2021Do11675
