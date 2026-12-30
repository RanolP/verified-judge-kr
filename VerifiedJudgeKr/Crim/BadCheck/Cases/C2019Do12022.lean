import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2019-11-28 선고 2019도12022 (부정수표단속법위반·유가증권위조·위조유가증권행사·사기)

원문: precedent-kr `형사/대법원/대법원_2019-11-28_2019도12022.md` (sha256 `7fc230d28ccde66f…`).
문장 대장: `docs/badcheck2/ledger/2019도12022.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2019Do12022

namespace I1

/-!
## 쟁점 2019도12022-1 — 검증용(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s26] 원문: "제5조에 해당한다는 잘못된 전제에서 쟁점 공소사실을 유죄로 판단하였다"

이 판결이 스스로 세운 법리로 증명함: endorsement_not_check_forgery
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제5조" -/
  f1 : w.charge = .forgery
  /-- [s26] 원문: "수표의 배서를 위조한 경우" -/
  f2 : w.forgeAct = some .endorsementOnly

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  exact not_offense_of_not_forged w hf.f1 (by simp [ForgedCheck, hf.f2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .forgery
    forgeAct := some .endorsementOnly }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2019Do12022
