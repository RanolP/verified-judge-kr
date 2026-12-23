import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2012-11-15 선고 2011도9077 (근로기준법 위반)

원문: precedent-kr `형사/대법원/대법원_2012-11-15_2011도9077.md` (sha256 `33c5d11d92f04228…`).
문장 대장: `docs/wage36/ledger/2011도9077.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2011Do9077

namespace I1

/-!
## 쟁점 2011도9077-1 — 보정용

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s11] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 판결문은 요양보호사의 근로자성만 판단했다. 피고인의 지위, 요양보호사의 퇴직, 지급하여야 할 금품, 14일 이내 미지급을 말하는 인정사실 구절이 없다('피고인을 유죄로 인정하였다'뿐이다). 근로자라는 판단만 전제로 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "종속적인 관계에서 노무를 제공하는 근로자에 해당한다" -/
  a1 : w.worker

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    worker := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2011Do9077
