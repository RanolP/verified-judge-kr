import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2007-10-26 선고 2006두16137 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-10-26_2006두16137.md` (sha256 `390f524d4ddc6d12…`).
문장 대장: `docs/pit80/ledger/2006두16137.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C2006Du16137

namespace I3

/-!
## 쟁점 2006두16137-3 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s28] 원문: "필요경비를 공제하여야 한다는 원고의 주장을 배척한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: own_expense_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "원고의 수사기관에서의 진술 및 제출된 어음할인내역 등의 과세자료를 근거로 하여 이 사건 처분의 과세표준과 세액을 결정" -/
  f1 : w.revenueByAudit = true
  /-- [s28] 원문: "필요경비에 관하여 원고의 주장ㆍ입증이 없는 이상" -/
  f2 : w.extraExpenseUnproven = true

theorem holding (w : World) (hf : Findings w) : NoExpenseEstimate w := by
  exact ⟨hf.f1, Or.inr hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    revenueByAudit := true
    extraExpenseUnproven := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Estimate.Cases.C2006Du16137
