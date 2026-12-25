import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2009-04-23 선고 2007두3107 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-04-23_2007두3107.md` (sha256 `cdafe41ccf85462b…`).
문장 대장: `docs/pit80/ledger/2007두3107.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C2007Du3107

namespace I1

/-!
## 쟁점 2007두3107-1 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s11] 원문: "법리를 오해하여 판결에 영향을 미친 위법이 있고"

이 판결이 스스로 세운 법리로 증명함: purchase_cost
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 조항 소정의 ‘매입비용’의 범위" -/
  f1 : w.usedStandardExpense = true
  /-- [s11] 원문: "원고가 주택 부지를 매입하면서 지출한 취득세·등록세가 ‘매입비용’의 범위에 포함되지 않는다고 판단한" -/
  f2 : w.acquisitionTaxExcluded = true

theorem holding (w : World) (hf : Findings w) : IncidentalCostOmitted w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    usedStandardExpense := true
    acquisitionTaxExcluded := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C2007Du3107
