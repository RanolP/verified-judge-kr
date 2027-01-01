import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1996-12-10 선고 96누3258 (지방세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-12-10_96누3258.md` (sha256 `3d31960b4cdc63be…`).
문장 대장: `docs/lux13/ledger/96누3258.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C96Nu3258

namespace I1

/-!
## 쟁점 96누3258-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s8] 원문: "원고들이 분양받은 지하주차장 면적은 공유면적으로서 1구의 건물의 연면적에 포함되어야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: one_unit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "구 지방세법시행령(1994. 12. 31. 대통령령 제14481호로 개정되기 전의 것) 제84조의3 제1항 제2호 (4)목" -/
  f1 : w.decreeBefore = some 14481
  /-- [s7] 원문: "팔공보성아파트 83.09평형을 대금 239,921,000원에 각 분양받고" -/
  f2 : w.dwelling = true
  /-- [s7] 원문: "팔공보성아파트 83.09평형을 대금 239,921,000원에 각 분양받고" -/
  f3 : w.collective = true
  /-- [s7] 원문: "전용면적 232.16㎡" -/
  f4 : Area.m2 2321600 ∈ w.floorParts
  /-- [s7] 원문: "공용면적 42.5308㎡" -/
  f5 : Area.m2 425308 ∈ w.floorParts
  /-- [s7] 원문: "지하주차장 면적 35.7821㎡" -/
  f6 : Area.m2 357821 ∈ w.floorParts
  /-- [s7] 원문: "전용면적 232.16㎡" -/
  f7 : (Area.m2 2321600, FloorUse.exclusive) ∈ w.floorUses
  /-- [s7] 원문: "공용면적 42.5308㎡" -/
  f8 : (Area.m2 425308, FloorUse.common) ∈ w.floorUses
  /-- [s7] 원문: "위 지하주차장은 위 아파트 단지 내 6개 아파트 동 사이의 지하에 3개 동으로 설치된 것으로서 소외 회사는 아파트 수분양자들에 대하여는 일정면적의 지하주차장을 분양하였으나" -/
  f9 : (Area.m2 357821, FloorUse.complexParking) ∈ w.floorUses

theorem holding (w : World) (hf : Findings w) : HouseAreaMet w := by
  have hd : DecreeV w 9702 14481 19800101 19950101 := by simp [DecreeV, inForce, hf.f1]
  refine ⟨hf.f2, std85, .v85 ?_, Or.inr (Or.inr ⟨hf.f3, ?_⟩)⟩
  · simp [DecreeV, inForce, hf.f1]
  · show FloorOver w (sqmT 298)
    refine Or.inr ⟨[.m2 2321600, .m2 425308, .m2 357821], by decide, ?_, by decide⟩
    intro a hm
    simp at hm
    rcases hm with rfl | rfl | rfl
    · exact ⟨hf.f4, Or.inr (Or.inl ⟨hf.f3, hd, Or.inl hf.f7⟩)⟩
    · exact ⟨hf.f5, Or.inr (Or.inl ⟨hf.f3, hd, Or.inr (Or.inl hf.f8)⟩)⟩
    · exact ⟨hf.f6, Or.inr (Or.inl ⟨hf.f3, hd, Or.inr (Or.inr (Or.inl hf.f9))⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14481
    dwelling := true
    collective := true
    floorParts := [.m2 2321600, .m2 425308, .m2 357821]
    floorUses := [(.m2 2321600, .exclusive), (.m2 425308, .common), (.m2 357821, .complexParking)] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C96Nu3258
