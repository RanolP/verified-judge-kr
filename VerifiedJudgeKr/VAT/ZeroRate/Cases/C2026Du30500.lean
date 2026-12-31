import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 2026-08-12 선고 2026두30500 (경정거부처분취소의소)

원문: precedent-kr `세무/대법원/대법원_2026-08-12_2026두30500.md` (sha256 `91e2a632b0f8a93b…`).
문장 대장: `docs/vat21/ledger/2026두30500.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C2026Du30500

namespace I1

/-!
## 쟁점 2026두30500-1 — 검증용(사후 검증)

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s30] 원문: "원심의 이러한 판단에 상고이유 주장과 같이 부가가치세 납세의무자의 영세율 선택 가부"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "이 사건 용역이 국외공급 용역으로서" -/
  f1 : w.serviceAbroad = some true
  /-- [s27] 원문: "일반세율(10%)로 적용하여 원고에게 이 사건 당초 세금계산서를 발급한 것" -/
  f2 : w.invoiceRate = some .general
  /-- [s44] 원문: "일반세율을 적용하여 부가가치세 상당액을 지급하여 주기로 약정하고" -/
  f3 : w.agreedRate = some .general

theorem holding (w : World) (hf : Findings w) : WrongRateInvoice w := by
  exact wrongRate_of_any_agreement w _ hf.f3 (Or.inl hf.f1) hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    serviceAbroad := some true
    invoiceRate := some .general
    agreedRate := some .general }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.ZeroRate.Cases.C2026Du30500
