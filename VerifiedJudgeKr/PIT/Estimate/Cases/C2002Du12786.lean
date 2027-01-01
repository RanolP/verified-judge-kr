import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2003-12-12 선고 2002두12786 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-12-12_2002두12786.md` (sha256 `001a416c06cc3ddb…`).
문장 대장: `docs/pit80/ledger/2002두12786.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C2002Du12786

namespace I1

/-!
## 쟁점 2002두12786-1 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s12] 원문: "객관성이 있는 방법으로서 적법한 실지조사방법에 속한다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: account_audit, omitted_expense
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이를 토대로 원고의 1998. 1기분 매출액은 209,082,181원" -/
  f1 : w.revenueFromAccounts = true
  /-- [s12] 원문: "원고도 예금계좌에 의하여 확인된 입금액은 모두 인정하고 있다" -/
  f2 : w.depositsAdmitted = true
  /-- [s12] 원문: "위 각 매출액을 합한 363,359,382원을 1998년도 총수입금액으로 결정" -/
  f3 : w.revenueByAudit = true
  /-- [s21] 원문: "원고가 매출누락액에 상응하는 필요경비를 별도로 지출하였다는 점을 구체적으로 주장·입증하고 있지 아니함" -/
  f4 : w.extraExpenseUnproven = true

theorem holding (w : World) (hf : Findings w) : AccountAuditNoEstimate w := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, hf.f3, Or.inr hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    revenueFromAccounts := true
    depositsAdmitted := true
    revenueByAudit := true
    extraExpenseUnproven := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C2002Du12786
