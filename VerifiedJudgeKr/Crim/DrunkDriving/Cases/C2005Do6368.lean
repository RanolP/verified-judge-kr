import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2006-11-23 선고 2005도6368 (도로교통법위반(음주운전)·도로교통법위반(무면허운전))

원문: precedent-kr `형사/대법원/대법원_2006-11-23_2005도6368.md` (sha256 `2130d8bc8c94e427…`).
문장 대장: `docs/dui44/ledger/2005도6368.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2005Do6368

namespace I1

/-!
## 쟁점 2005도6368-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s16] 원문: "도로교통법위반(음주운전)의 점에 대하여 무죄로 판단하였는바, 앞서 본 법리에 비추어 보건대 이러한 원심의 인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [m1] 원문: "구 도로교통법(2005. 5. 31. 법률 제7545호로 전문 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 7545
  /-- [m3] 원문: "제107조의2 제1호" -/
  f3 : w.penalty = some .art107_2
  /-- [s16] 원문: "피고인이 이 사건 화물차를 운전한 시각은" -/
  f4 : w.vehicle = some .automobile
  /-- [s16] 원문: "피고인이 이 사건 화물차를 운전한 시각은" -/
  f5 : w.operation = some .drove

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이 사건 화물차의 운전 당시 피고인의 혈중 알코올농도가 처벌기준치인 0.05% 이상이었다고 단정할 수는 없다" -/
  a1 : ¬ OverLimit w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DrunkDriving w := by
  exact not_drunk_of_not_over w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7545
    penalty := some .art107_2
    vehicle := some .automobile
    operation := some .drove }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, OverLimit]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2005Do6368
