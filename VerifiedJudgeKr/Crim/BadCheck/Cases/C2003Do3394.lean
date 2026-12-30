import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2003-09-26 선고 2003도3394 (부정수표단속법위반·횡령)

원문: precedent-kr `형사/대법원/대법원_2003-09-26_2003도3394.md` (sha256 `0a00eb37b5d30cdc…`).
문장 대장: `docs/badcheck2/ledger/2003도3394.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2003Do3394

namespace I1

/-!
## 쟁점 2003도3394-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "공소시효가 완성된 때에 해당한다고 판단하여 면소를 선고한 제1심판결을 그대로 유지한 것은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 법원은 죄가 발행한 때 성립하므로 공소시효가 완성되었다고 보아 면소를 수긍했다. 규칙에는 공소시효(면소)의 목표가 없다. 발행일도 판결문에 없다.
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

end VJK.Crim.BadCheck.Cases.C2003Do3394
