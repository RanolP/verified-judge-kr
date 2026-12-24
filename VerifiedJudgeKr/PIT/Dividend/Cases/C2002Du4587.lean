import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2003-11-28 선고 2002두4587 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-11-28_2002두4587.md` (sha256 `9c4bc95349861171…`).
문장 대장: `docs/pit17/ledger/2002두4587.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2002Du4587

namespace I1

/-!
## 쟁점 2002두4587-1 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s8] 원문: "같은 취지의 원심판결은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고와 그 처인 소외인이 합병법인으로부터 교부받은 신주" -/
  f1 : w.event = some .merger
  /-- [s10] 원문: "합병법인으로부터 교부받은 신주" -/
  f2 : w.stockReceived = true
  /-- [s10] 원문: "1998년도 종합소득금액" -/
  f3 : w.incomeYear = some 1998

theorem holding (w : World) (hf : Findings w) : ParValued w := by
  exact ⟨hf.f1, hf.f2, Or.inl ⟨Or.inr ⟨1998, hf.f3, by decide⟩, Or.inr ⟨1998, hf.f3, by decide⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := some .merger
    stockReceived := true
    incomeYear := some 1998 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Dividend.Cases.C2002Du4587
