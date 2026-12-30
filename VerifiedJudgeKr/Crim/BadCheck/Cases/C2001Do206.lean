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

이 판결이 스스로 세운 법리로 증명함: fill_right_6months
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s9] 원문: "1996. 6. 20.경 발행일란에 '1996. 6. 20.'이라고 보충기재하고도" -/
  f2 : w.filledOn = some 19960620

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "1개월이 지난 1995. 11. 20. 이후에는 이 사건 수표에 관한 백지보충권을 행사할 수 있었던 것으로 보이는바" -/
  a1 : w.fillableFrom = some 19951120

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Offense w := by
  exact not_offense_of_expired w hf.f1 ⟨_, _, ha.a1, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filledOn := some 19960620
    fillableFrom := some 19951120 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2001Do206
