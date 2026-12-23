import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2005-07-14 선고 2005도3298 (교통사고처리특례법위반·도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2005-07-14_2005도3298.md` (sha256 `9ee7388a7205ac3e…`).
문장 대장: `docs/dui44/ledger/2005도3298.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2005Do3298

namespace I1

/-!
## 쟁점 2005도3298-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s15] 원문: "피고인에 대한 도로교통법위반의 점에 대하여 무죄를 선고한 제1심판결을 그대로 유지한 것은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고인은 2004. 4. 6. 19:55경 음주를 종료하고 이 사건 차량을 운전하여 25분 후인 같은 날 20:20경 이 사건 교통사고를 야기하였으며" -/
  f1 : w.actDate = some 20040406
  /-- [m4] 원문: "제107조의2" -/
  f2 : w.penalty = some .art107_2
  /-- [s13] 원문: "이 사건 차량을 운전하여 25분 후인 같은 날 20:20경 이 사건 교통사고를 야기하였으며" -/
  f3 : w.operation = some .drove

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "이 사건 사고 당시 피고인의 혈중 알코올농도가 처벌기준치인 0.05% 이상이었다고 단정할 수는 없다" -/
  a1 : ¬ OverLimit w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DrunkDriving w := by
  exact not_drunk_of_not_over w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20040406
    penalty := some .art107_2
    operation := some .drove }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, OverLimit]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2005Do3298
