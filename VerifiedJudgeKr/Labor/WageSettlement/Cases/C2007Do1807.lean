import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2007-05-10 선고 2007도1807 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2007-05-10_2007도1807.md` (sha256 `45ee33ce863525d1…`).
문장 대장: `docs/wage36/ledger/2007도1807.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2007Do1807

namespace I1

/-!
## 쟁점 2007도1807-1 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s22] 원문: "무죄를 선고하였는바, 위 법리 및 기록에 의하여 관계 증거들을 살펴보면, 원심의 위 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m6] 원문: "제36조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "피고인이 임금체불에 관한 근로기준법 소정의 사용자에 해당한다는 취지의 판시 증거들은 믿을 수 없고 그 외 검사가 제출한 증거만으로는 이를 인정하기에 부족하고 달리 이를 인정할 증거가 없어" -/
  a1 : ¬ Employer w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Offense w := by
  exact not_offense_of_not_employer w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, Employer, BusinessManager]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2007Do1807
