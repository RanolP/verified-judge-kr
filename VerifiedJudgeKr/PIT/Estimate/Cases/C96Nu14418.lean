import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1997-11-28 선고 96누14418 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-11-28_96누14418.md` (sha256 `2e3403c9aad79fc6…`).
문장 대장: `docs/pit80/ledger/96누14418.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C96Nu14418

namespace I2

/-!
## 쟁점 96누14418-2 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s17] 원문: "같은 취지의 원심 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: omitted_expense
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고가 실지조사에 의하여 원고의 1991년도 및 1992년도의 수입금액누락분을 밝혀낸 후" -/
  f1 : w.revenueByAudit = true
  /-- [s16] 원문: "그에 대응하는 필요경비를 실지조사에 의하여 인정하여" -/
  f2 : w.expensesByAudit = true

theorem holding (w : World) (hf : Findings w) : NoExpenseEstimate w := by
  exact ⟨hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    revenueByAudit := true
    expensesByAudit := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Estimate.Cases.C96Nu14418
