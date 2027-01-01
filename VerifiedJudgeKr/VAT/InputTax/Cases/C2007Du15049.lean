import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2008-01-18 선고 2007두15049 (부가가치세환급경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-01-18_2007두15049.md` (sha256 `26fb9b8264fbe1b8…`).
문장 대장: `docs/vat17/ledger/2007두15049.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2007Du15049

namespace I1

/-!
## 쟁점 2007두15049-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s9] 원문: "공사대금 잔금에 관한 매입세액을 매출세액에서 공제받을 수 없다 할 것이므로 같은 취지의 원심 판단은 정당한 것으로 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "공사완료 시점이나 그 공급시기가 속하는 과세기간 내에 소외 회사로부터 공사대금 잔금에 관한 세금계산서를 교부받지 아니하였음을" -/
  f1 : w.invoiceReceived = some false

theorem holding (w : World) (hf : Findings w) : Barred w := by
  have h : NoInvoice w := hf.f1
  simp [Barred, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    invoiceReceived := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2007Du15049
