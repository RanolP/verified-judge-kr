import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2022-11-17 선고 2022두33149 (부가가치세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-11-17_2022두33149.md` (sha256 `5e85cc450cfc6287…`).
문장 대장: `docs/vat29/ledger/2022두33149.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2022Du33149

namespace I1

/-!
## 쟁점 2022두33149-1 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s26] 원문: "단말기 공급가액에서 각각 직접 공제되는 에누리액에 해당한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 포인트로 결제하도록 한 후" -/
  f1 : w.item = .deductedUnderTerms
  /-- [s13] 원문: "나머지 대금만을 지급받았고" -/
  f2 : w.directlyDeducted = some true
  /-- [s12] 원문: "가입을 유지하면서 단말기만 변경하는 경우" -/
  f3 : w.tiedToSupplyTerms = some true

theorem holding (w : World) (hf : Findings w) : ¬ Included w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2, hf.f3] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .deductedUnderTerms
    directlyDeducted := some true
    tiedToSupplyTerms := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C2022Du33149
