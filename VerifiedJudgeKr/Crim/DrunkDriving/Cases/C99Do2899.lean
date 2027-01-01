import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 1999-12-28 선고 99도2899 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_1999-12-28_99도2899.md` (sha256 `381a75d5e24ba9e9…`).
문장 대장: `docs/dui44/ledger/99도2899.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C99Do2899

namespace I1

/-!
## 쟁점 99도2899-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s8] 원문: "무죄를 선고한 제1심판결을 그대로 유지한 조치는 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [m1] 원문: "구 도로교통법(1999. 1. 29. 법률 제5712호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 5712
  /-- [m1] 원문: "제107조의2 제2호" -/
  f3 : w.penalty = some .art107_2

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "피고인에게는 술에 취한 상태에서 운전하였다고 인정할 만한 상당한 이유가 있었다고도 볼 수 없다고 판단하여" -/
  a1 : ¬ w.suspicion

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Refusal w := by
  refine not_refusal_of_not_subject w ?_
  simp [RefusalSubject, Suspicion, Art109Era, byVersion, hf.f1, hf.f2, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5712
    penalty := some .art107_2 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C99Do2899
