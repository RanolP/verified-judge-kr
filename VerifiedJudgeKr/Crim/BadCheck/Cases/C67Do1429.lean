import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1967-12-29 선고 67도1429 (부정 수표 단속법 위반,상해)

원문: precedent-kr `형사/대법원/대법원_1967-12-29_67도1429.md` (sha256 `48aa2461d44ebe71…`).
문장 대장: `docs/badcheck2/ledger/67도1429.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C67Do1429

namespace I1

/-!
## 쟁점 67도1429-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s16] 원문: "부정수표 단속법 제2조 제2항에서 말하는 "수표를 작성한 자"라고 말할 수는 없다할 것이다"

이 판결이 스스로 세운 법리로 증명함: filling_not_drawing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s13] 원문: "피고인이 월란과 일자란에 피해자의 지시에 따라 숫자를 각기 기입한데 불과하였다" -/
  f2 : w.act = some .filled

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  exact not_offense_of_not_issued w (Or.inl hf.f1) (by simp [Issued, hf.f2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .filled }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C67Do1429
