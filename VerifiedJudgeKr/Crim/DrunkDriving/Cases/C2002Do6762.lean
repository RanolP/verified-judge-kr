import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2003-04-25 선고 2002도6762 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2003-04-25_2002도6762.md` (sha256 `8c968e5de4db1dc1…`).
문장 대장: `docs/dui44/ledger/2002도6762.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2002Do6762

namespace I1

/-!
## 쟁점 2002도6762-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s10] 원문: "도로교통법위반(음주운전)의 점에 대하여 무죄를 선고한 결론은 정당하므로"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "피고인의 사고 당시 혈중알코올농도가 처벌기준치를 초과하였으리라고 단정할 수는 없다" -/
  a1 : ¬ OverLimit w

theorem holding (w : World) (ha : Assessments w) : ¬ DrunkDriving w := by
  exact not_drunk_of_not_over w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩
  intro ⟨b, hb, _⟩
  simp [model, World.base] at hb

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2002Do6762
