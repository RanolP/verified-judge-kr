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

**미증명** (rule_gap): 규칙이 구직급여의 기초일액을 정하는 법리를 담고 있지 않다. 다툰 점은 이직 직전 임금이 크게 줄었을 때 평균임금·통상임금을 기초일액으로 할지, 구 근로기준법 시행령 제4조나 기준임금(구 고용보험법 제35조 제3항, 현행 제45조)에 따를지다. 처분은 구직급여일액을 정한 것이어서 Measure의 어느 종류에도 맞지 않고, 통상임금·기준임금을 담을 필드도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "각 구직급여일액을 산정한 피고의 이 사건 처분" -/
  f1 : w.program = .jobseek

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .jobseek }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2006Du2121
