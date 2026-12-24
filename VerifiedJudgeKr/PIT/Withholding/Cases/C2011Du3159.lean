import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2013-04-11 선고 2011두3159 (법인세징수처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-04-11_2011두3159.md` (sha256 `b1155222704148cc…`).
문장 대장: `docs/pit127/ledger/2011두3159.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2011Du3159

namespace I1

/-!
## 쟁점 2011두3159-1 — 보정용

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s20] 원문: "원심의 이러한 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 쟁점은 명목회사(도관)를 부인하고 실질귀속자를 누구로 볼지다. 지배·관리 능력과 조세회피 목적의 종합 판단이 곧 다툼이어서, 그 판단을 전제로 받으면 결론을 받는 것이 된다. 규칙을 만들지 않았다.
-/

end I1

namespace I2

/-!
## 쟁점 2011두3159-2 — 보정용

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s25] 원문: "원심의 이러한 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 쟁점은 CVC 아시아를 외국법인으로 보고 그 뒤의 투자자를 실질귀속자로 보지 않을지다. 설립지 법령과 단체의 실질에 비춘 독립한 권리·의무 귀속주체성의 판단이 곧 다툼이어서 규칙을 만들지 않았다.
-/

end I2

namespace I3

/-!
## 쟁점 2011두3159-3 — 보정용

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s32] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: real_owner_diligence
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "원고는 이 사건 배당소득의 실질적인 귀속자가 CVC 아시아 등임을 알고 있었다고 보이므로" -/
  a1 : w.payerKnewRealOwner

theorem holding (w : World) (ha : Assessments w) : ¬ Excused w := by
  intro h
  exact h.1 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Withholding.Cases.C2011Du3159
