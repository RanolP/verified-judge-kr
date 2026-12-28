import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2004-02-13 선고 2002도4464 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2004-02-13_2002도4464.md` (sha256 `6cb71a4a12e3de38…`).
문장 대장: `docs/badcheck2/ledger/2002도4464.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2002Do4464

namespace I1

/-!
## 쟁점 2002도4464-1 — 보정용

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s9] 원문: "원심의 이와 같은 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: issue_is_delivery
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제1항 제2호" -/
  f1 : w.charge = .illegal
  /-- [s8] 원문: "피고인이 공소외인의 요청으로 2000. 5. 23. 이 사건 수표의 액면금을 1억 8,500만 원으로 기재한 것은 이미 발행된 이 사건 수표의 백지부분을 보충한 것" -/
  f2 : w.act = some .filled

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  exact not_offense_of_not_issued w (Or.inr hf.f1) (by simp [Issued, hf.f2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .illegal
    act := some .filled }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2002Do4464
