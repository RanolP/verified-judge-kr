import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1987-04-14 선고 84누277 (방위세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-04-14_84누277.md` (sha256 `57714ba53c3ec39a…`).
문장 대장: `docs/cit40/ledger/84누277.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C84Nu277

namespace I1

/-!
## 쟁점 84누277-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (no_facts): 1979 사업년도의 개시일·종료일이 판결문에 없다. 기준일(만기)까지만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "산업금융채권을 금 560,847,260원에 매입" -/
  f1 : w.item = Item.interest
  /-- [s9] 원문: "1981.1.31부터 1982.11.30까지의 각 해당만기일에 가서야 비로소 지급받을 수 있는" -/
  f2 : ∃ d, w.dueDate = some d ∧ 19810131 ≤ d ∧ d ≤ 19821130

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ d, Ref w d ∧ 19810131 ≤ d ∧ d ≤ 19821130 := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f2
  exact ⟨d, Ref.interest d (Or.inl hf.f1) hd, h1, h2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.interest
    dueDate := some 19810131 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C84Nu277
