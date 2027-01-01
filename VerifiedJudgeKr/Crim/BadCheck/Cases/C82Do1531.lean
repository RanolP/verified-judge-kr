import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1982-09-14 선고 82도1531 (근로기준법위반·부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1982-09-14_82도1531.md` (sha256 `be058d9bd5e99883…`).
문장 대장: `docs/badcheck2/ledger/82도1531.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C82Do1531

namespace I1

/-!
## 쟁점 82도1531-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s11] 원문: "그 수표의 발행행위를 부정수표단속법 제2조 제2항에 해당하는 범죄라고 할 수는 없게 된다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: date_needed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s10] 원문: "그 발행일이 보충되지 아니한 채 지급제시된 사실이 인정되고" -/
  f2 : w.faceDate = some .blank

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  exact not_offense_of_not_presented w hf.f1 (by simp [PresentedInTime, hf.f2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    faceDate := some .blank }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C82Do1531
