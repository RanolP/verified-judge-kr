import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2006-01-13 선고 2005도7125 (도로교통법위반(음주측정거부))

원문: precedent-kr `형사/대법원/대법원_2006-01-13_2005도7125.md` (sha256 `1684d883053fff2e…`).
문장 대장: `docs/dui44/ledger/2005도7125.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2005Do7125

namespace I1

/-!
## 쟁점 2005도7125-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s8] 원문: "원심의 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: unable_to_blow
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "도로교통법(2005. 5. 31. 법률 제7545호로 전문 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 7545
  /-- [s7] 원문: "음주측정기를 불었으나" -/
  f2 : w.request = some .breathalyzer
  /-- [s7] 원문: "피고인은 3시간 동안 20여 회에 걸쳐 음주측정기를 불었으나 끝내 음주측정이 되지 아니한 사실" -/
  f3 : w.response = some .insufficient

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "피고인은 이 사건 음주측정 당시 통증으로 인하여 깊은 호흡을 하기 어려웠고 그 결과 음주측정이 제대로 되지 아니하였던 것으로 보이므로" -/
  a1 : w.unableToBlow

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Refusal w := by
  refine not_refusal_of_complied w ?_
  simp [NotComplied, UnableToBlow, hf.f2, hf.f3, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7545
    request := some .breathalyzer
    response := some .insufficient
    unableToBlow := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2005Do7125
