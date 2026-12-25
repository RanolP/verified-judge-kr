import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 1997-11-11 선고 97도1841 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_1997-11-11_97도1841.md` (sha256 `50536e04d9bb9436…`).
문장 대장: `docs/dui44/ledger/97도1841.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C97Do1841

namespace I1

/-!
## 쟁점 97도1841-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s11] 원문: "도로교통법이 규정하고 있는 도로상에서의 주취중운전에 해당한다고 볼 수 없을 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [s11] 원문: "승용차를 운전하여" -/
  f3 : w.vehicle = some .automobile
  /-- [s11] 원문: "이 사건 노상주차장 위를 약 1m 정도 전·후진하였다면" -/
  f4 : w.operation = some .drove
  /-- [s15] 원문: "승용차를 노상주차장의 주차구획선 내에서 약 1m 정도 전·후진을 한" -/
  f5 : w.place = some .streetParking
  /-- [m8] 원문: "도로교통법 제41조" -/
  f6 : w.citesArt41 = true

theorem holding (w : World) (hf : Findings w) : ¬ DrunkDriving w := by
  refine not_drunk_of_not_place w ?_
  simp [PlaceOk, OffRoadIncluded, OnRoad, byVersion, hf.f1, hf.f2, hf.f6, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    vehicle := some .automobile
    operation := some .drove
    place := some .streetParking
    citesArt41 := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97도1841-2 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s15] 원문: "피고인의 위 행위가 음주측정거부행위에 해당하지 아니한다고 판단하였는바, 원심의 위와 같은 인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [s15] 원문: "노상주차장에 주차된 자신의 승용차의 운전석에 잠시 탄 다음" -/
  f3 : w.vehicle = some .automobile
  /-- [s15] 원문: "승용차를 노상주차장의 주차구획선 내에서 약 1m 정도 전·후진을 한" -/
  f4 : w.operation = some .drove
  /-- [s15] 원문: "승용차를 노상주차장의 주차구획선 내에서 약 1m 정도 전·후진을 한" -/
  f5 : w.place = some .streetParking
  /-- [s15] 원문: "경찰공무원의 음주측정 요구에 운전한 사실이 없다는 이유로 불응한 사실" -/
  f6 : w.response = some .refused
  /-- [m8] 원문: "도로교통법 제41조" -/
  f7 : w.citesArt41 = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "경찰공무원이 이러한 상황하에서 음주측정을 요구한 것은 교통안전과 위험방지를 위하여 필요하다고 인정되는 경우에 해당한다고 할 수 없으므로" -/
  a1 : ¬ w.safetyNeed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Refusal w := by
  refine not_refusal_of_not_place w ?_
  simp [PlaceOk, OffRoadIncluded, OnRoad, byVersion, hf.f1, hf.f2, hf.f7, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    vehicle := some .automobile
    operation := some .drove
    place := some .streetParking
    response := some .refused
    citesArt41 := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DrunkDriving.Cases.C97Do1841
