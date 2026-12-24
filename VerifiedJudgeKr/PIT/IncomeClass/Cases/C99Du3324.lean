import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2001-09-14 선고 99두3324 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-09-14_99두3324.md` (sha256 `3915697e6f923155…`).
문장 대장: `docs/pit20/ledger/99두3324.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C99Du3324

namespace I2

/-!
## 쟁점 99두3324-2 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s15] 원문: "위 금원은 소외인의 근로소득에 해당되어"

이 판결이 스스로 세운 법리로 증명함: diverted_salary
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고들의 대주주이자 실질적인 경영자인 소외인" -/
  f1 : w.insider = some true
  /-- [s15] 원문: "금원을 횡령하여 그에게 귀속시킨 사실" -/
  f2 : w.divertedToSelf = some true

theorem holding (w : World) (hf : Findings w) : EmploymentIncome w := by
  exact Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f1, hf.f2⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    insider := some true
    divertedToSelf := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.IncomeClass.Cases.C99Du3324
