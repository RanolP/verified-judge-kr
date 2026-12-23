import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 1993-05-27 선고 92도3402 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_1993-05-27_92도3402.md` (sha256 `c90b4bff493c018c…`).
문장 대장: `docs/dui44/ledger/92도3402.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C92Do3402

namespace I1

/-!
## 쟁점 92도3402-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s17] 원문: "무죄를 선고한 제1심 판결을 유지하였는바 원심의 위와 같은 사실인정과 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: evidence_request
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [m3] 원문: "구 도로교통법 (1992.12.8. 법률 제4518호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 4518
  /-- [m3] 원문: "제107조의2 제2호" -/
  f3 : w.penalty = some .art107_2
  /-- [s15] 원문: "자신이 승용차를 운전하여" -/
  f4 : w.vehicle = some .automobile
  /-- [s15] 원문: "자신이 승용차를 운전하여" -/
  f5 : w.operation = some .drove
  /-- [s15] 원문: "출동한 경찰관에게 연행되어 파출소에서 음주측정을 요구받았으나" -/
  f6 : w.inCustody = true
  /-- [s15] 원문: "파출소에서 음주측정을 요구받았으나 이에 불응하였다는 사실" -/
  f7 : w.response = some .refused

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "교통의 안전과 위험방지를 위한 음주측정의 필요성이 없고" -/
  a1 : ¬ w.safetyNeed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Refusal w := by
  refine not_refusal_of_not_ground w ?_
  simp [RequestGround, SuspicionGround, byVersion, hf.f1, hf.f2, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4518
    penalty := some .art107_2
    vehicle := some .automobile
    operation := some .drove
    inCustody := true
    response := some .refused }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C92Do3402
