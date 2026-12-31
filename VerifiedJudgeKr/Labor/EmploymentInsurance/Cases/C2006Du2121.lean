import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2009-01-30 선고 2006두2121 (평균임금정정및구직급여차액분부지급처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2009-01-30_2006두2121.md` (sha256 `9faae146ccb02e0d…`).
문장 대장: `docs/empins70/ledger/2006두2121.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2006Du2121

namespace I1

/-!
## 쟁점 2006두2121-1 — 검증용(사후 검증)

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s15] 원문: "각 구직급여일액을 산정한 피고의 이 사건 처분은 정당하다"

이 판결이 스스로 세운 법리로 증명함: base_wage_order
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "각 구직급여일액을 산정한 피고의 이 사건 처분" -/
  f1 : w.program = .jobseek
  /-- [s13] 원문: "나머지 원고들의 각 평균임금은 대부분 평소 평균임금의 각 25%, 통상임금의 각 50% 정도로 줄어든 사실" -/
  f2 : w.avgBelowOrdinary = some true
  /-- [s15] 원문: "나머지 원고들에 대하여는 통상임금을 기초일액으로 산정하고" -/
  f3 : w.baseWage = some .ordinary

theorem holding (w : World) (hf : Findings w) : w.paidOnStandard ∨ BaseWageRight w := by
  exact Or.inr (Or.inr ⟨hf.f2, hf.f3⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .jobseek
    avgBelowOrdinary := some true
    baseWage := some .ordinary }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2006Du2121
