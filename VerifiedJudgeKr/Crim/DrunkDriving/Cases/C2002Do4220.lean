import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2002-10-25 선고 2002도4220 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_2002-10-25_2002도4220.md` (sha256 `da211b86d9bb5df5…`).
문장 대장: `docs/dui44/ledger/2002도4220.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2002Do4220

namespace I1

/-!
## 쟁점 2002도4220-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s7] 원문: "원심의 인정과 판단은 정당한 것으로 수긍되고"

이 판결이 스스로 세운 법리로 증명함: pretend, unable_to_blow
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "경찰공무원이 피고인에게 호흡측정기에 의한 음주측정을 요구하였으나" -/
  f1 : w.request = some .breathalyzer
  /-- [s6] 원문: "피고인은 약 21분간 불대에 입을 대고 부는 시늉만 하면서 입을 떼버리는 것을 반복하여 호흡측정기에 음주측정수치가 나타나지 아니하도록 한 사실" -/
  f2 : w.response = some .insufficient
  /-- [s6] 원문: "약 21분간 불대에 입을 대고 부는 시늉만 하면서 입을 떼버리는 것을 반복하여" -/
  f3 : w.repeated = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s6] 원문: "호흡장애로 인하여 음주측정기 불대를 정상적으로 불 수 없었다고 볼 자료는 없다고 하여" -/
  a2 : ¬ UnableToBlow w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotComplied w := by
  exact Or.inl ⟨hf.f1, Or.inr ⟨hf.f2, hf.f3, ha.a2⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    request := some .breathalyzer
    response := some .insufficient
    repeated := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, UnableToBlow, LungShort]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2002Do4220
