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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [s9] 원문: "호흡측정기의 빨대를 입에 물고" -/
  f3 : w.request = some .breathalyzer
  /-- [s9] 원문: "형식적으로 숨을 부는 시늉만 하였을 뿐 숨을 제대로 불지 아니하여 호흡측정기에 음주측정수치가 나타나지 아니하도록 한 사실" -/
  f4 : w.response = some .insufficient

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "피고인은 객관적으로 음주운전하였다고 인정할 만한 상당한 이유가 있는 상태에서" -/
  a1 : w.suspicion
  /-- [s10] 원문: "정당한 사유 없이" -/
  a2 : ¬ w.unableToBlow

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotComplied w := by
  exact Or.inl ⟨hf.f3, Or.inr ⟨hf.f4, ha.a2⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    request := some .breathalyzer
    response := some .insufficient
    suspicion := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C99Do5210
