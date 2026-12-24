import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1983-12-13 선고 82누451 (부가가치세과세처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-12-13_82누451.md` (sha256 `7de695fa0a246fba…`).
문장 대장: `docs/vat29/ledger/82누451.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C82Nu451

namespace I1

/-!
## 쟁점 82누451-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s11] 원문: "과세표준인 공급가액은 원고들이 수령한 1상자당 판매가격 2,260원을 기초로 산출함이 마땅하며"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고들 모르게 수요자로부터 팁 또는 수수료라는 명목으로 위 판매대금에 웃돈을 붙여" -/
  f1 : w.item = .pocketedWithoutSupplier

theorem holding (w : World) (hf : Findings w) : ¬ Included w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .pocketedWithoutSupplier }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C82Nu451
