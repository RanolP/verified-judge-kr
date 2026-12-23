import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 1987-05-26 선고 87도604 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_1987-05-26_87도604.md` (sha256 `e4d9f5c95788e75d…`).
문장 대장: `docs/wage36/ledger/87도604.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C87Do604

namespace I1

/-!
## 쟁점 87도604-1 — hold-out(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s9] 원문: "이 사건 범죄를 구성한다 할 것이다"

**미증명** (no_facts): 판결문은 '연장합의도 없이 퇴직금 등을 제때에 지급하지 않았다면 이 사건 범죄를 구성한다'고 가정 꼴로만 적어, 퇴직(퇴직일·경위), 지급의무, 14일 이내 미지급, 연장 합의가 없었다는 것을 인정사실로 말한 구절이 없다. 피고인의 지위도 '피고인의 사업장'이라는 표현뿐이어서 사업주(개인)인지 법인 대표자인지 옮기지 않았다. 근로자성 판단(김태수)만 판단 전제로 옮겼고, 근로자성만으로 닫히는 허용 목표는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "근로기준법 제30조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "위 김태수를 근로기준법상의 근로자로 본 것도 정당하다" -/
  a1 : w.worker

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    worker := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C87Do604
