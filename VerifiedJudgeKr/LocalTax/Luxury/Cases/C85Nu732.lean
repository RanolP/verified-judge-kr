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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "주거용 건물이므로" -/
  f1 : w.dwelling = true
  /-- [s8] 원문: "원고가 1984.6.1 취득한 이 사건 건물은" -/
  f2 : w.date = some 19840601
  /-- [s8] 원문: "그 연건평이 합계 105평 6작으로" -/
  f3 : w.floorArea = some (.pyeong 10506)
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.decreeBefore = none

theorem holding (w : World) (hf : Findings w) : HouseAreaMet w := by
  refine ⟨hf.f1, std80, .v80 ?_, Or.inl (Or.inl ⟨.pyeong 10506, hf.f3, by decide⟩)⟩
  simp [DecreeV, inForce, hf.f4, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19840601
    dwelling := true
    floorArea := some (.pyeong 10506) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C85Nu732
