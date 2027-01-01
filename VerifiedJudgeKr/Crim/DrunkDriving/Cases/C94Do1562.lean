import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 1994-09-27 선고 94도1562 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_1994-09-27_94도1562.md` (sha256 `d0e8f1d2fd4c9f86…`).
문장 대장: `docs/dui44/ledger/94도1562.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C94Do1562

namespace I1

/-!
## 쟁점 94도1562-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s10] 원문: "도로교통법 제41조 제2항 소정의 필요성을 가졌다고 판단한 조치 또한 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 운전한 곳이 도로라고 적은 인정사실 구절이 없다. '승용차를 운전하고 가다가 … 도로 옆의 휴게소 신축공사장의 주차장에 위 차를 정차'했다고만 적혀 있어 place를 옮기지 못했다. 행위일·구법 표기가 없고 벌칙이 제107조의2여서 도로에서의 운전이어야 하므로 PlaceOk w, 따라서 Driver w가 나오지 않는다. 나머지 요건(자동차등, 운전, 벌칙 조문의 주체, 측정 사유, 측정 불응)은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [m3] 원문: "제107조의2 제2호" -/
  f3 : w.penalty = some .art107_2
  /-- [s7] 원문: "자신의 승용차를 운전하고 가다가" -/
  f4 : w.vehicle = some .automobile
  /-- [s7] 원문: "자신의 승용차를 운전하고 가다가" -/
  f5 : w.operation = some .drove
  /-- [s7] 원문: "위 지서에 비치되어 있던 풍선 모양의 음주측정기를 불라는 경찰관의 요구" -/
  f6 : w.request = some .breathalyzer
  /-- [s7] 원문: "다시 경찰관이 음주측정기를 제대로 불라고 요구하여도 이에 응하지 아니한 사실" -/
  f7 : w.response = some .refused

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "피고인이 음주측정을 요구받을 당시 술을 먹었다고 의심할 만한 상당한 이유가 있었고" -/
  a1 : Suspicion w
  /-- [s10] 원문: "도로교통법 제41조 제2항 소정의 필요성을 가졌다고 판단한 조치 또한 정당한 것으로 수긍이 가고" -/
  a2 : w.safetyNeed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : CoveredVehicle w ∧ Driving w ∧ RefusalSubject w ∧ RequestGround w ∧ NotComplied w := by
  refine ⟨Or.inl hf.f4, Or.inl hf.f5, Or.inr ⟨?_, ha.a1⟩, Or.inl ha.a2, Or.inl ⟨hf.f6, Or.inl hf.f7⟩⟩
  simp [SuspicionEra, byVersion, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art107_2
    vehicle := some .automobile
    operation := some .drove
    request := some .breathalyzer
    response := some .refused
    suspicion := True
    safetyNeed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, Suspicion, SensorOnly, OpenPlace, ClosedPremises, UnableToBlow, LungShort]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C94Do1562
