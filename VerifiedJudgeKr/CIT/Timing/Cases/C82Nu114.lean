import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1982-10-12 선고 82누114 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-10-12_82누114.md` (sha256 `f499dd29ce420a25…`).
문장 대장: `docs/cit40/ledger/82누114.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C82Nu114

namespace I3

/-!
## 쟁점 82누114-3 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (no_facts): 1978 사업년도의 개시일·종료일이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "방카시유 4,610,275원 상당의 매매계약" -/
  f1 : w.item = Item.goods
  /-- [s20] 원문: "1979.1.4부터 그해 1.8까지 사이에 나머지 대금 3,637,421원을 수령하고 그에 상당한 방카시유를 인도" -/
  f2 : ∃ d, w.delivered = some d ∧ 19790104 ≤ d ∧ d ≤ 19790108

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ d, Ref w d ∧ 19790104 ≤ d ∧ d ≤ 19790108 := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f2
  exact ⟨d, Ref.goods d hf.f1 hd, h1, h2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.goods
    delivered := some 19790104 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Timing.Cases.C82Nu114
