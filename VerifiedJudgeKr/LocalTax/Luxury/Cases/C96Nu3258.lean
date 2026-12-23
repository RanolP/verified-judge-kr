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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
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

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이 사건 지하주차장과 아파트 각 호실은 경제적으로 1구의 건물을 이루고 있다고 봄이 상당하고" -/
  a1 : w.floorCounts (.m2 2321600)
  /-- [s8] 원문: "1구의 건물에는 전유부분뿐만 아니라 공용부분도 포함되는 것이라 할 것인바" -/
  a2 : w.floorCounts (.m2 425308)
  /-- [s8] 원문: "원고들이 분양받은 지하주차장 면적은 공유면적으로서 1구의 건물의 연면적에 포함되어야 할 것이다" -/
  a3 : w.floorCounts (.m2 357821)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : HouseAreaMet w := by
  refine ⟨hf.f2, std85, .v85 ?_, Or.inr (Or.inr ⟨hf.f3, ?_⟩)⟩
  · simp [DecreeV, inForce, hf.f1]
  · show FloorOver w (sqmT 298)
    refine Or.inr ⟨[.m2 2321600, .m2 425308, .m2 357821], by decide, ?_, by decide⟩
    intro a hm
    simp at hm
    rcases hm with rfl | rfl | rfl
    · exact ⟨hf.f4, ha.a1⟩
    · exact ⟨hf.f5, ha.a2⟩
    · exact ⟨hf.f6, ha.a3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14481
    dwelling := true
    collective := true
    floorParts := [.m2 2321600, .m2 425308, .m2 357821]
    floorCounts := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C96Nu3258
