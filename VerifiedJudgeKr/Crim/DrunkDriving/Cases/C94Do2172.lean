import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 1994-10-07 선고 94도2172 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_1994-10-07_94도2172.md` (sha256 `e09396063a5ddc38…`).
문장 대장: `docs/dui44/ledger/94도2172.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C94Do2172

namespace I1

/-!
## 쟁점 94도2172-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s9] 원문: "피고인에게 무죄를 선고한 제1심판결을 유지하였는 바, 원심의 위와같은 사실인정과 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: evidence_request
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [m1] 원문: "제107조의2 제2호" -/
  f3 : w.penalty = some .art107_2
  /-- [s9] 원문: "자신의 승용차로 약 500m 정도를 운전하여 위 예식장 앞까지 진행한 후" -/
  f4 : w.vehicle = some .automobile
  /-- [s9] 원문: "자신의 승용차로 약 500m 정도를 운전하여 위 예식장 앞까지 진행한 후" -/
  f5 : w.operation = some .drove
  /-- [s9] 원문: "그 곳에서 피고인에게 음주측정을 요구하였으나 피고인이 이에 불응하였다는 사실" -/
  f6 : w.response = some .refused

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "경찰관의 음주측정요구는 그 요구경위에 비추어 교통안전과 위험방지의 필요성을 위한 것이 아니라 이미 저지른 음주운전의 증거확보를 위한 것으로서" -/
  a1 : ¬ w.safetyNeed
  /-- [s9] 원문: "이미 저지른 음주운전의 증거확보를 위한 것으로서 도로교통법 제41조 제2항 소정의 요건이 결여된 부적법한 것이라 할 것이므로" -/
  a2 : w.safetyOnlyLaw

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Refusal w := by
  refine not_refusal_of_not_ground w ?_
  simp [RequestGround, SuspicionGround, byVersion, hf.f1, hf.f2, hf.f3, ha.a1, ha.a2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art107_2
    vehicle := some .automobile
    operation := some .drove
    response := some .refused
    safetyOnlyLaw := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C94Do2172
