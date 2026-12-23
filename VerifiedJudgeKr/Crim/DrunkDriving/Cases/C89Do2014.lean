import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 1990-03-09 선고 89도2014 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_1990-03-09_89도2014.md` (sha256 `83579052c04278b6…`).
문장 대장: `docs/dui44/ledger/89도2014.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C89Do2014

namespace I1

/-!
## 쟁점 89도2014-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s16] 원문: "피고인에게 무죄를 선고한 원심의 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: art109_subject
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [m2] 원문: "제109조 제3호" -/
  f3 : w.penalty = some .art109

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "피고인이 대통령령에서 정한 한계수치를 초과한 알콜을 체내에 보유하고 있는 상태에 있음을 인정할 증거가 없다고 하여" -/
  a1 : ¬ OverLimit w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Refusal w := by
  refine not_refusal_of_not_subject w ?_
  intro h
  cases h with
  | inl h => exact ha.a1 h.2
  | inr h => simp [SuspicionEra, byVersion, hf.f1, hf.f2, hf.f3] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art109 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, OverLimit]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C89Do2014
