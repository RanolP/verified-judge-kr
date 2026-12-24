import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1984-05-29 선고 82누465 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-05-29_82누465.md` (sha256 `95b197464fc5477c…`).
문장 대장: `docs/vat29/ledger/82누465.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C82Nu465

namespace I1

/-!
## 쟁점 82누465-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s11] 원문: "자동차부속품의 공급가액에 포함된 것이 아니라"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "단가 타협과정에서 도색비용을 포함한 부속품의 견적가격이 과다하다는 이유로 도색비용 상당액의 양보를 구하면서 자동차부속품대금에서 삭감 처리하므로" -/
  f1 : w.item = .concededBeforePriceFixed

theorem holding (w : World) (hf : Findings w) : ¬ Included w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .concededBeforePriceFixed }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C82Nu465
