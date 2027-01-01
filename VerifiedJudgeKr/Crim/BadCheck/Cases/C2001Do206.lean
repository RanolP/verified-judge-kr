import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2002-01-11 선고 2001도206 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2002-01-11_2001도206.md` (sha256 `f0b9e72e537bdf1d…`).
문장 대장: `docs/badcheck2/ledger/2001도206.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2001Do206

namespace I1

/-!
## 쟁점 2001도206-1 — 보정용

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s10] 원문: "피고인에게 부정수표단속법위반의 죄책을 물을 수도 없다"

이 판결이 스스로 세운 법리로 증명함: fill_right_6months, fill_right_start
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s9] 원문: "1996. 6. 20.경 발행일란에 '1996. 6. 20.'이라고 보충기재하고도" -/
  f2 : w.filledOn = some 19960620
  /-- [s9] 원문: "1995. 10. 20.경 공소외인에게 액면 4,000만 원으로 된 이 사건 당좌수표를 발행 교부하여 월 3%의 선이자 120만 원을 공제한 3,880만 원을 할인받으면서 수표금을 1개월 후까지 갚지 않으면 발행일을 보충하여 지급제시하라고 하였는데" -/
  f3 : w.fillAgreedOn = some 19951120
  /-- [s9] 원문: "피고인이 수표금을 갚지 아니하였는데도" -/
  f4 : w.debtPaid = some false

theorem holding (w : World) (hf : Findings w) : w.newFillRight ≠ some true → ¬ Offense w := by
  intro hn
  exact not_offense_of_expired w hf.f1 ⟨hn, _, _, ⟨hf.f3, hf.f4⟩, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filledOn := some 19960620
    fillAgreedOn := some 19951120
    debtPaid := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2001Do206
