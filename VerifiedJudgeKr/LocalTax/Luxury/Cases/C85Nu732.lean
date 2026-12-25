import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1987-02-10 선고 85누732 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-02-10_85누732.md` (sha256 `2186821c403080de…`).
문장 대장: `docs/lux13/ledger/85누732.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C85Nu732

namespace I1

/-!
## 쟁점 85누732-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s8] 원문: "따라서 연건평에서 이를 공제할 수 없다고 판시하고 있는바, 기록에 비추어보면 원심의 위와 같은 사실인정과 판단은 정당한 것으로 인정이 되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "주거용 건물이므로" -/
  f1 : w.dwelling = true
  /-- [s8] 원문: "원고가 1984.6.1 취득한 이 사건 건물은" -/
  f2 : w.date = some 19840601
  /-- [s8] 원문: "1층이 49평 7홉 9작" -/
  f5 : Area.pyeong 4979 ∈ w.floorParts
  /-- [s8] 원문: "2층이 36평 9홉 8작" -/
  f6 : Area.pyeong 3698 ∈ w.floorParts
  /-- [s8] 원문: "지하실이 18평 2홉 9작" -/
  f7 : Area.pyeong 1829 ∈ w.floorParts
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.decreeBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "그 연건평이 합계 105평 6작으로 100평을 초과하고" -/
  a1 : w.floorCounts (.pyeong 4979)
  /-- [s8] 원문: "그 연건평이 합계 105평 6작으로 100평을 초과하고" -/
  a2 : w.floorCounts (.pyeong 3698)
  /-- [s8] 원문: "따라서 연건평에서 이를 공제할 수 없다" -/
  a3 : w.floorCounts (.pyeong 1829)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : HouseAreaMet w := by
  refine ⟨hf.f1, std80, .v80 ?_, Or.inl (Or.inr ⟨[.pyeong 4979, .pyeong 3698, .pyeong 1829], by decide, ?_, by decide⟩)⟩
  · simp [DecreeV, inForce, hf.f4, hf.f2]
  · intro a h
    simp only [List.mem_cons, List.not_mem_nil, or_false] at h
    rcases h with rfl | rfl | rfl
    · exact ⟨hf.f5, ha.a1⟩
    · exact ⟨hf.f6, ha.a2⟩
    · exact ⟨hf.f7, ha.a3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19840601
    dwelling := true
    floorParts := [.pyeong 4979, .pyeong 3698, .pyeong 1829]
    floorCounts := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C85Nu732
