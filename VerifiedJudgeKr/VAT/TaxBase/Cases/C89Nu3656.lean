import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1990-03-27 선고 89누3656 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-27_89누3656.md` (sha256 `e93ca5bdbffd195c…`).
문장 대장: `docs/vat29/ledger/89누3656.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C89Nu3656

namespace I2

/-!
## 쟁점 89누3656-2 — hold-out(사후 검증)

법원의 결론: 그 산정 방법은 적법하다
[s17] 원문: "같은 취지의 원심판단은정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고는 위 건설용역제공의 대가로 금전을 받은 것이 아니라" -/
  f1 : w.setting = .nonMoneyConsideration
  /-- [s15] 원문: "공사비 총액" -/
  f2 : w.basis = .constructionCostOfSupplied

theorem holding (w : World) (hf : Findings w) : MethodAllowed w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    setting := .nonMoneyConsideration
    basis := .constructionCostOfSupplied }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.TaxBase.Cases.C89Nu3656
