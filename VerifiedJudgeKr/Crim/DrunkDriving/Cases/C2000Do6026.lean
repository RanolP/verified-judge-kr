import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2001-08-24 선고 2000도6026 (재물손괴·도로교통법위반·도로교통법위반(음주측정거부))

원문: precedent-kr `형사/대법원/대법원_2001-08-24_2000도6026.md` (sha256 `72d2f1db520306a2…`).
문장 대장: `docs/dui44/ledger/2000도6026.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2000Do6026

namespace I1

/-!
## 쟁점 2000도6026-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s13] 원문: "피고인이 이에 불응한 이상 같은 법 제107조의2 제2호 소정의 음주측정불응죄가 성립한다고 할 것임에도 불구하고"

**미증명** (no_facts): 운전 장소를 말하는 구절이 없다(식당에서 '화물차를 타고 도주'했다고만 하고 도로인지 적지 않았다). 2000년 행위라 도로에서의 운전이어야 하므로 PlaceOk w, 따라서 Driver w가 나오지 않는다. 측정 방법도 '음주측정을 요구'라고만 적혀 호흡측정기인지 구절이 없어 request를 옮기지 못했고 NotComplied w도 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고인은 2000. 4. 6. 낮부터" -/
  f1 : w.actDate = some 20000406
  /-- [s7] 원문: "화물차를 타고 도주한 사실" -/
  f2 : w.vehicle = some .automobile
  /-- [s11] 원문: "피고인이 운전행위를 종료한 후 5시간 가량이 경과하였고" -/
  f3 : w.operation = some .drove
  /-- [s7] 원문: "파출소로 연행한 후 피고인에게 음주측정을 요구하였으나" -/
  f4 : w.inCustody = true
  /-- [s7] 원문: "피고인에게 음주측정을 요구하였으나 피고인이 이에 응하지 않은 사실" -/
  f5 : w.response = some .refused

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "피고인이 술에 취한 상태에서 자동차 등을 운전하였다고 인정할 만한 상당한 이유가 있다고 할 것이다" -/
  a1 : Suspicion w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : CoveredVehicle w ∧ Driving w ∧ RefusalSubject w ∧ RequestGround w := by
  refine ⟨Or.inl hf.f2, Or.inl hf.f3, Or.inr ⟨?_, ha.a1⟩, Or.inr ⟨?_, ha.a1⟩⟩
  · simp [SuspicionEra, byVersion, hf.f1]
  · simp [SuspicionGround, byVersion, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20000406
    vehicle := some .automobile
    operation := some .drove
    inCustody := true
    response := some .refused
    suspicion := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, Suspicion, SensorOnly, OpenPlace, ClosedPremises, UnableToBlow, LungShort]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2000Do6026
