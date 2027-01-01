import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 1993-01-19 선고 92도2901 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_1993-01-19_92도2901.md` (sha256 `d3d6b18497299281…`).
문장 대장: `docs/dui44/ledger/92도2901.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C92Do2901

namespace I1

/-!
## 쟁점 92도2901-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s11] 원문: "무죄를 선고한 조처는 그 이유의 일부에 적절하지 못한 설시가 있기는 하나 그 판단결과는 정당하고"

이 판결이 스스로 세운 법리로 증명함: street_parking
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [s11] 원문: "피고인이 혈중알콜농도 0.31%의 주취상태에서" -/
  f3 : w.bac = some (.found 310)
  /-- [s11] 원문: "노상주차장에 주차하여 놓은 승용차에 승차하여" -/
  f4 : w.vehicle = some .automobile
  /-- [s11] 원문: "서서히 출발하여 약 1m정도를 운전하여 나가던중" -/
  f5 : w.operation = some .drove
  /-- [s11] 원문: "노상주차장으로 부터 도로로 진입하기 위하여 핸들을 왼쪽으로 약간 움직이면서 서서히 출발하여 약 1m정도를 운전하여 나가던중 경찰관에게 단속되었을 뿐 위 승용차의 일부분도 아직 도로에 진입하였다고 인정되지 아니한다" -/
  f6 : w.place = some .streetParking
  /-- [m5] 원문: "도로교통법 제41조 제1항" -/
  f7 : w.citesArt41 = true

theorem holding (w : World) (hf : Findings w) : ¬ DrunkDriving w := by
  refine not_drunk_of_not_place w ?_
  simp [PlaceOk, OffRoadIncluded, OnRoad, byVersion, hf.f1, hf.f2, hf.f7, hf.f6]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    vehicle := some .automobile
    operation := some .drove
    place := some .streetParking
    citesArt41 := true
    bac := some (.found 310) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C92Do2901
