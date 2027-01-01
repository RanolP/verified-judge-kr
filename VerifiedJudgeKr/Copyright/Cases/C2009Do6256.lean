import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2011-03-10 선고 2009도6256 (컴퓨터 프로그램 보호법 위반)

원문: precedent-kr `형사/대법원/대법원_2011-03-10_2009도6256.md` (sha256 `d17eb66274f2476a…`).
문장 대장: `docs/copyright/ledger/2009도6256.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2009Do6256

namespace I2

/-!
## 쟁점 2009도6256-2 — 보정용

법원의 결론: 그 죄의 단독정범이 아님
[s29] 원문: "단독정범으로 처벌할 수는 없고"

이 판결이 스스로 세운 법리로 증명함: actual_user_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "피고인 1 주식회사의 직원들이고" -/
  f1 : w.employeesUsedCopy
  /-- [s24] 원문: "직접 설치하거나 업무상 사용한 것은 아니라는 것" -/
  f2 : ¬ w.accusedUsedDirectly

theorem holding (w : World) (hf : Findings w) : NotSolePrincipal w := by
  exact .employeeActed hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    employeesUsedCopy := True
    accusedUsedDirectly := False }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2009Do6256
