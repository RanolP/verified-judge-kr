import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1998-05-29 선고 96누8789 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-05-29_96누8789.md` (sha256 `fcd9c6ce3e1069cf…`).
문장 대장: `docs/lux13/ledger/96누8789.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C96Nu8789

namespace I2

/-!
## 쟁점 96누8789-2 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s18] 원문: "원고들이 취득한 이 사건 각 아파트가 고급주택에 해당한다고 한 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: one_unit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법시행령(1993. 12. 31. 대통령령 제14041호로 개정되기 전의 것) 제84조의3 제1항 제2호 (4)목" -/
  f1 : w.decreeBefore = some 14041
  /-- [s15] 원문: "모두 고급주택에 해당한다 하여 취득세를 중과한 사실" -/
  f2 : w.tax = .acquisition
  /-- [s15] 원문: "모두 고급주택에 해당한다 하여 취득세를 중과한 사실" -/
  f3 : w.ground = .house
  /-- [s15] 원문: "전용면적이 241.97㎡인 90평형 아파트 23구(構)가 포함되어 있고" -/
  f4 : w.dwelling = true
  /-- [s15] 원문: "전용면적이 241.97㎡인 90평형 아파트 23구(構)가 포함되어 있고" -/
  f5 : w.collective = true
  /-- [s15] 원문: "전용면적 241.97㎡" -/
  f6 : Area.m2 2419700 ∈ w.floorParts
  /-- [s15] 원문: "공유면적 55.681㎡" -/
  f7 : Area.m2 556810 ∈ w.floorParts
  /-- [s15] 원문: "공용주차장 면적 4.904㎡" -/
  f8 : Area.m2 49040 ∈ w.floorParts

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "공동주택인 1구의 건물에는 전유부분뿐만 아니라 공용 부분도 포함되는 것이고" -/
  a1 : w.floorCounts (.m2 2419700)
  /-- [s11] 원문: "공동주택인 1구의 건물에는 전유부분뿐만 아니라 공용 부분도 포함되는 것이고" -/
  a2 : w.floorCounts (.m2 556810)
  /-- [s12] 원문: "위 시행령 규정상의 공유면적에 주차장 면적이 제외되어야 한다고 볼 근거가 될 수는 없다" -/
  a3 : w.floorCounts (.m2 49040)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Heavy w := by
  simp only [Heavy, hf.f3, LuxuryHouse]
  refine ⟨hf.f2, hf.f4, std85, .v85 ?_, Or.inr (Or.inr (Or.inr ⟨hf.f5, ?_, ?_⟩))⟩
  · simp [DecreeV, inForce, hf.f1]
  · show FloorOver w (sqmT 298)
    refine Or.inr ⟨[.m2 2419700, .m2 556810, .m2 49040], by decide, ?_, by decide⟩
    intro a hm
    simp at hm
    rcases hm with rfl | rfl | rfl
    · exact ⟨hf.f6, ha.a1⟩
    · exact ⟨hf.f7, ha.a2⟩
    · exact ⟨hf.f8, ha.a3⟩
  · simp [ValueOver, std85, std80, std75]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14041
    ground := .house
    dwelling := true
    collective := true
    floorParts := [.m2 2419700, .m2 556810, .m2 49040]
    floorCounts := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 96누8789-3 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s18] 원문: "원고들이 취득한 이 사건 각 아파트가 고급주택에 해당한다고 한 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: one_unit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법시행령(1993. 12. 31. 대통령령 제14041호로 개정되기 전의 것) 제84조의3 제1항 제2호 (4)목" -/
  f1 : w.decreeBefore = some 14041
  /-- [s15] 원문: "모두 고급주택에 해당한다 하여 취득세를 중과한 사실" -/
  f2 : w.tax = .acquisition
  /-- [s15] 원문: "모두 고급주택에 해당한다 하여 취득세를 중과한 사실" -/
  f3 : w.ground = .house
  /-- [s15] 원문: "전용면적이 241.97㎡인 90평형 아파트 23구(構)가 포함되어 있고" -/
  f4 : w.dwelling = true
  /-- [s15] 원문: "전용면적이 241.97㎡인 90평형 아파트 23구(構)가 포함되어 있고" -/
  f5 : w.collective = true
  /-- [s15] 원문: "전용면적 241.97㎡" -/
  f6 : Area.m2 2419700 ∈ w.floorParts
  /-- [s15] 원문: "공유면적 55.681㎡" -/
  f7 : Area.m2 556810 ∈ w.floorParts
  /-- [s15] 원문: "공용주차장 면적 4.904㎡" -/
  f8 : Area.m2 49040 ∈ w.floorParts
  /-- [s15] 원문: "원고 2가 승계취득한 위 아파트" -/
  f9 : w.successive = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "공동주택인 1구의 건물에는 전유부분뿐만 아니라 공용 부분도 포함되는 것이고" -/
  a1 : w.floorCounts (.m2 2419700)
  /-- [s11] 원문: "공동주택인 1구의 건물에는 전유부분뿐만 아니라 공용 부분도 포함되는 것이고" -/
  a2 : w.floorCounts (.m2 556810)
  /-- [s12] 원문: "위 시행령 규정상의 공유면적에 주차장 면적이 제외되어야 한다고 볼 근거가 될 수는 없다" -/
  a3 : w.floorCounts (.m2 49040)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Heavy w := by
  simp only [Heavy, hf.f3, LuxuryHouse]
  refine ⟨hf.f2, hf.f4, std85, .v85 ?_, Or.inr (Or.inr (Or.inr ⟨hf.f5, ?_, ?_⟩))⟩
  · simp [DecreeV, inForce, hf.f1]
  · show FloorOver w (sqmT 298)
    refine Or.inr ⟨[.m2 2419700, .m2 556810, .m2 49040], by decide, ?_, by decide⟩
    intro a hm
    simp at hm
    rcases hm with rfl | rfl | rfl
    · exact ⟨hf.f6, ha.a1⟩
    · exact ⟨hf.f7, ha.a2⟩
    · exact ⟨hf.f8, ha.a3⟩
  · simp [ValueOver, std85, std80, std75]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14041
    ground := .house
    dwelling := true
    collective := true
    floorParts := [.m2 2419700, .m2 556810, .m2 49040]
    floorCounts := fun _ => True
    successive := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.Luxury.Cases.C96Nu8789
