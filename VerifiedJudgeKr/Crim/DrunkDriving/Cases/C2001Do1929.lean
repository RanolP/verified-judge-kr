import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2001-07-13 선고 2001도1929 (교통사고처리특례법위반·도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_2001-07-13_2001도1929.md` (sha256 `de16c55cd58a2490…`).
문장 대장: `docs/dui44/ledger/2001도1929.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2001Do1929

namespace I1

/-!
## 쟁점 2001도1929-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s11] 원문: "피고인의 사고 당시 혈중알코올농도가 0.05%를 넘는다는 점에 대한 증명이 없다는 취지에서 도로교통법위반의 점에 대하여는 무죄를 선고하고, 교통사고처리특례법위반의 점에 대하여는 공소를 기각한 결론에 있어서 정당하므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제107조의2" -/
  f1 : w.penalty = some .art107_2
  /-- [s6] 원문: "피고인이 운전한 승용차가" -/
  f2 : w.vehicle = some .automobile ∧ w.operation = some .drove

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "사고시점의 혈중알코올농도가 처벌기준치를 초과한 것이라고 단정할 수는 없는 것이다" -/
  a1 : ¬ OverLimit w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DrunkDriving w := by
  exact not_drunk_of_not_over w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art107_2
    vehicle := some .automobile
    operation := some .drove }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, OverLimit]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2001Do1929
