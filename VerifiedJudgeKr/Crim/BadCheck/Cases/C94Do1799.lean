import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1994-11-08 선고 94도1799 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1994-11-08_94도1799.md` (sha256 `407265085cee1bbb…`).
문장 대장: `docs/badcheck2/ledger/94도1799.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C94Do1799

namespace I1

/-!
## 쟁점 94도1799-1 — 보정용

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s9] 원문: "피고인에게 무죄를 선고한 제1심판결을 유지하였는바, 위에서 본 법리와 원심판결이 설시한 증거관계를 기록과 대조하여 검토하면, 원심판결의 위 인정판단에 수긍이 가고"

**미증명** (other): 순환: 다툰 점이 바로 결과발생의 인식·예견인데, 경영에 관여하지 않았고 발행사실을 몰랐다는 사실에서 예견이 없었다는 결론을 끌어내는 규칙이 없고, 법원의 예견 부정을 전제로 받으면 결론을 되풀이하게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .dishonor }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C94Do1799
