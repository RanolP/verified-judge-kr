import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1983-05-24 선고 83누32 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-05-24_83누32.md` (sha256 `7fc67cdaca5e7b58…`).
문장 대장: `docs/lux13/ledger/83누32.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C83Nu32

namespace I1

/-!
## 쟁점 83누32-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s8] 원문: "위 지방세법등이 정하는 일구의 건물이라고 할 것이고 그 연면적이 100평을 초과하는 고급주택에 해당한다고 할 것이다"

**미증명** (no_facts): (1) 조문 버전을 고를 수 없다. '개정되기 전의 것' 표기가 없고, 과세된 취득(증축으로 고급주택이 된 때)의 날짜를 특정한 구절이 없다(차고 신축은 '1980.4.'로 달까지만 적혔고 어느 취득이 과세 대상인지도 적히지 않았다). 그래서 HouseVer를 보일 수 없어 HouseAreaMet도 증명되지 않는다. (2) 이 사건 건물의 과세시가표준액(w.bldgValue)과 세목·처분 근거를 사실로 적은 구절이 없다(100평·1,500만원은 법리 문장 s7에만 있다). 주거용 건물이고 1구의 연면적이 100평을 넘는다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "처 소외인 등 가족들과 함께 이곳에서 거주하여 오다가" -/
  f1 : w.dwelling = true
  /-- [s8] 원문: "주택 1동 건평 93평4홉8작(1층 42평9작, 2층 30평6홉2작, 지하실 20평7홉7작)" -/
  f2 : Area.pyeong 9348 ∈ w.floorParts
  /-- [s8] 원문: "철근콘크리트조 스라브 평가건 차고 1동 건평 30평6홉을 신축하여" -/
  f3 : Area.pyeong 3060 ∈ w.floorParts
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.decreeBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "지하차고는 본건물을 위한 정원 및 차고의 용도로 쓰여진 것이므로 위 지방세법등이 정하는 일구의 건물이라고 할 것이고" -/
  a1 : w.floorCounts (.pyeong 3060)
  /-- [s8] 원문: "지하차고는 본건물을 위한 정원 및 차고의 용도로 쓰여진 것이므로 위 지방세법등이 정하는 일구의 건물이라고 할 것이고" -/
  a2 : w.floorCounts (.pyeong 9348)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.dwelling = true ∧ FloorOver w (pyeongT 100) := by
  refine ⟨hf.f1, Or.inr ⟨[.pyeong 9348, .pyeong 3060], by decide, ?_, by decide⟩⟩
  intro a hm
  simp at hm
  rcases hm with rfl | rfl
  · exact ⟨hf.f2, Or.inl ha.a2⟩
  · exact ⟨hf.f3, Or.inl ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dwelling := true
    floorParts := [.pyeong 9348, .pyeong 3060]
    floorCounts := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C83Nu32
