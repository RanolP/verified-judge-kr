import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2000-04-21 선고 99도5210 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_2000-04-21_99도5210.md` (sha256 `5fc64533dac0c199…`).
문장 대장: `docs/dui44/ledger/99도5210.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C99Do5210

namespace I1

/-!
## 쟁점 99도5210-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s10] 원문: "피고인의 행위는 음주측정불응의 죄에 해당하고"

이 판결이 스스로 세운 법리로 증명함: pretend
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [s9] 원문: "호흡측정기의 빨대를 입에 물고" -/
  f3 : w.request = some .breathalyzer
  /-- [s9] 원문: "형식적으로 숨을 부는 시늉만 하였을 뿐 숨을 제대로 불지 아니하여 호흡측정기에 음주측정수치가 나타나지 아니하도록 한 사실" -/
  f4 : w.response = some .insufficient
  /-- [s9] 원문: "이에 따르도록 거듭 요구하는 한편 제대로 응하지 아니할 경우 음주측정불응이 된다고 알려주기까지 하였는데도 40여 분 동안 여러 차례에 걸쳐 호흡측정기의 빨대를 입에 물고 형식적으로 숨을 부는 시늉만 하였을 뿐" -/
  f5 : w.repeated = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "정당한 사유 없이" -/
  a2 : ¬ UnableToBlow w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotComplied w := by
  exact Or.inl ⟨hf.f3, Or.inr ⟨hf.f4, hf.f5, ha.a2⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    request := some .breathalyzer
    response := some .insufficient
    repeated := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, UnableToBlow, LungShort]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C99Do5210
