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

이 판결이 스스로 세운 법리로 증명함: basement_tanks
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "주거용 건물이므로" -/
  f1 : w.dwelling = true
  /-- [s8] 원문: "원고가 1984.6.1 취득한 이 사건 건물은" -/
  f2 : w.date = some 19840601
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.decreeBefore = none
  /-- [s8] 원문: "1층이 49평 7홉 9작" -/
  f5 : Area.pyeong 4979 ∈ w.floorParts
  /-- [s8] 원문: "2층이 36평 9홉 8작" -/
  f6 : Area.pyeong 3698 ∈ w.floorParts
  /-- [s8] 원문: "지하실이 18평 2홉 9작" -/
  f7 : Area.pyeong 1829 ∈ w.floorParts
  /-- [s8] 원문: "이 사건 건물은 그 건평이 1층이 49평 7홉 9작, 2층이 36평 9홉 8작" -/
  f8 : (Area.pyeong 4979, FloorUse.storey) ∈ w.floorUses ∧ (Area.pyeong 3698, FloorUse.storey) ∈ w.floorUses
  /-- [s8] 원문: "이 사건 건물의 지하실 안에 설치되어 있는 소론 주장의 물탱크나 기름탱크 및 배관핏트 등의 구조물" -/
  f9 : (Area.pyeong 1829, FloorUse.basementWithTanks) ∈ w.floorUses
  /-- [s8] 원문: "그 과세표준금액이 27,923,724원으로서 1,500만 원을 초과하는 주거용 건물이므로" -/
  f10 : ∃ v, w.bldgValue = some v ∧ 15000000 < v
  /-- [s8] 원문: "이 사건 건물은 취득세의 중과세 대상이 되는 지방세법 제112조 제2항" -/
  f11 : w.tax = .acquisition
  /-- [s8] 원문: "소정의 고급주택에 해당하는 것이고" -/
  f12 : w.ground = .house

theorem holding (w : World) (hf : Findings w) : Heavy w := by
  simp only [Heavy, hf.f12, LuxuryHouse]
  refine ⟨hf.f11, hf.f1, std80, .v80 ?_, Or.inl ⟨Or.inr ⟨[.pyeong 4979, .pyeong 3698, .pyeong 1829], by decide, ?_, by decide⟩, ?_, ?_⟩⟩
  · simp [DecreeV, inForce, hf.f4, hf.f2]
  · intro a h
    simp only [List.mem_cons, List.not_mem_nil, or_false] at h
    rcases h with rfl | rfl | rfl
    · exact ⟨hf.f5, Or.inr (Or.inr (Or.inl hf.f8.1))⟩
    · exact ⟨hf.f6, Or.inr (Or.inr (Or.inl hf.f8.2))⟩
    · exact ⟨hf.f7, Or.inr (Or.inr (Or.inr hf.f9))⟩
  · simpa [ValueOver, std80] using hf.f10
  · simp [ValueOver, std80, std75]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19840601
    dwelling := true
    floorParts := [.pyeong 4979, .pyeong 3698, .pyeong 1829]
    floorUses := [(.pyeong 4979, .storey), (.pyeong 3698, .storey), (.pyeong 1829, .basementWithTanks)]
    bldgValue := some 27923724
    tax := .acquisition
    ground := .house }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C85Nu732
