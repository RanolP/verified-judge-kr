import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1985-09-10 선고 85도1501 (부정수표단속법위반ㆍ위조유가증권행사)

원문: precedent-kr `형사/대법원/대법원_1985-09-10_85도1501.md` (sha256 `5c04c1ac6090a803…`).
문장 대장: `docs/badcheck2/ledger/85도1501.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C85Do1501

namespace I1

/-!
## 쟁점 85도1501-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s9] 원문: "부정수표단속법상의 수표위조의 기수가 된다고 볼 수 없다고 한 원심판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: unsealed_not_forged
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "부정수표단속법상의 수표위조" -/
  f1 : w.charge = .forgery
  /-- [s8] 원문: "원심이 확정한 바와 같이 발행인의 날인이 없는 것" -/
  f2 : w.forgeAct = some .unsealed

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  exact not_offense_of_not_forged w hf.f1 (by simp [ForgedCheck, hf.f2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .forgery
    forgeAct := some .unsealed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C85Do1501
