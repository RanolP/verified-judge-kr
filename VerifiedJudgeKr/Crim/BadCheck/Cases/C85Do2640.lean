import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1986-03-11 선고 85도2640 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1986-03-11_85도2640.md` (sha256 `3168f57757a17222…`).
문장 대장: `docs/badcheck2/ledger/85도2640.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C85Do2640

namespace I1

/-!
## 쟁점 85도2640-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "공소시효기간도 위 발행일부터 진행한다고 한 제1심 판결에 법리오해가 있다고 할 수 없다고 판시하고 있는바, 이는 정당하고("

**미증명** (rule_gap): 법원은 제2조 제2항의 죄가 발행한 때 성립하므로 공소시효도 발행일부터 진행한다고 판단했다(s9, s10). 규칙의 결론에는 공소시효가 없고, 성립시기는 다른 죄의 판결 확정일과 비교하는 BeforePriorFinal로만 말할 수 있다. 발행일과 공소제기일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C85Do2640
