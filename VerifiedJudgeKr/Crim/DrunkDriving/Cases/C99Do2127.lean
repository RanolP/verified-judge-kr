import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 1999-12-10 선고 99도2127 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_1999-12-10_99도2127.md` (sha256 `916e5ba7e3def9b5…`).
문장 대장: `docs/dui44/ledger/99도2127.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C99Do2127

namespace I1

/-!
## 쟁점 99도2127-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s9] 원문: "원심의 판단 역시 정당하며"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [m1] 원문: "구 도로교통법(1999. 1. 29. 법률 제5712호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 5712
  /-- [m1] 원문: "제107조의2 제2호" -/
  f3 : w.penalty = some .art107_2
  /-- [s8] 원문: "자신의 승용차를 위 아파트 구내 지하주차장으로 옮겨 놓기 위하여 위 승용차를 위 노상주차장으로부터 위 지하주차장 입구 부근까지 40m 내지 50m 가량 운전한 사실" -/
  f4 : w.vehicle = some .automobile
  /-- [s8] 원문: "자신의 승용차를 위 아파트 구내 지하주차장으로 옮겨 놓기 위하여 위 승용차를 위 노상주차장으로부터 위 지하주차장 입구 부근까지 40m 내지 50m 가량 운전한 사실" -/
  f5 : w.operation = some .drove
  /-- [s8] 원문: "자신이 거주하고 있는 아파트의 구내 노상주차장에 주차시켜 준 자신의 승용차를 위 아파트 구내 지하주차장으로 옮겨 놓기 위하여 위 승용차를 위 노상주차장으로부터 위 지하주차장 입구 부근까지 40m 내지 50m 가량 운전한 사실" -/
  f6 : w.place = some .premises

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "불특정 다수의 사람이나 차량 등의 통행을 위하여 공개된 장소로서 경찰권이 미치는 공공성이 있는 장소라고 인정되지 아니한다고 하여" -/
  a1 : ¬ w.openToPublic

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Refusal w := by
  refine not_refusal_of_not_place w ?_
  simp [PlaceOk, OffRoadIncluded, OnRoad, byVersion, hf.f1, hf.f2, hf.f6, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5712
    penalty := some .art107_2
    vehicle := some .automobile
    operation := some .drove
    place := some .premises }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C99Do2127
