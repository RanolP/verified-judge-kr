import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2023-08-31 선고 2023도6323 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2023-08-31_2023도6323.md` (sha256 `bb3a6a60b27cbb9e…`).
문장 대장: `docs/wage36/ledger/2023도6323.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2023Do6323

namespace I1

/-!
## 쟁점 2023도6323-1 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s23] 원문: "피고인은 공소외인으로 하여금 임금을 목적으로 종속적인 관계에서 근로를 제공하도록 한 사용자에 해당한다고 봄이 타당하다"

**미증명** (no_facts): 대법원은 공소외인의 근로자성(피고인이 그 사용자라는 점)만 판단하고 파기환송했다. 피고인의 지위(각자대표)는 공소사실 요지(s8)에만 있고, 연차수당 지급의무와 퇴직일부터 14일 이내 미지급도 공소사실 요지(s10)에만 있다. 근로관계 종료는 해고 의결(s29)로 인정되나 해고의 효력에 관한 법원의 판단이 없다(오히려 노동위원회가 부당해고 구제신청을 인용했다는 사실만 적혀 있다, s30). 근로자성 판단만으로 닫히는 허용 목표는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제36조" -/
  f1 : w.charge = .lsa
  /-- [s29] 원문: "인사위원회를 개최하여 공소외인을 해고하는 의결을 하였는데" -/
  f2 : w.endKind = some .dismissal

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "공소외인으로 하여금 임금을 목적으로 종속적인 관계에서 근로를 제공하도록 한" -/
  a1 : w.worker

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .dismissal
    worker := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2023Do6323
