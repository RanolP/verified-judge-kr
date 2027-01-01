import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2017-06-08 선고 2016도16121 (도로교통법위반(음주측정거부)·도로교통법위반(무면허운전))

원문: precedent-kr `형사/대법원/대법원_2017-06-08_2016도16121.md` (sha256 `8ecb26cb95aa21ec…`).
문장 대장: `docs/dui44/ledger/2016도16121.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2016Do16121

namespace I1

/-!
## 쟁점 2016도16121-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s13] 원문: "이 사건 공소사실 중 도로교통법 위반(음주측정거부)의 점을 무죄로 판단한 원심 결론은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [m1] 원문: "구 도로교통법(2014. 12. 30. 법률 제12917호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 12917
  /-- [s12] 원문: "경찰공무원이 음주감지기에 의한 시험을 요구하였을 당시" -/
  f3 : w.request = some .sensor
  /-- [s12] 원문: "피고인은 자신의 차량을 운전하여 이 사건 현장에 도착한 이후" -/
  f4 : w.operation = some .drove

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "피고인이 술에 취한 상태에서 자동차를 운전하였다고 인정할 만한 상당한 이유가 있다고 하기에 부족하다" -/
  a1 : ¬ w.suspicion

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Refusal w := by
  refine not_refusal_of_not_subject w ?_
  simp [RefusalSubject, Suspicion, Art109Era, byVersion, hf.f1, hf.f2, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 12917
    request := some .sensor
    operation := some .drove }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2016Do16121
