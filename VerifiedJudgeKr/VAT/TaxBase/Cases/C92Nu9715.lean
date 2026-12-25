import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1993-07-27 선고 92누9715 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-07-27_92누9715.md` (sha256 `242a71a8207f3904…`).
문장 대장: `docs/vat29/ledger/92누9715.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C92Nu9715

namespace I3

/-!
## 쟁점 92누9715-3 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s36] 원문: "과세표준금액 상당액이 제외되어야 한다는 결론은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "국내법인이 보세공장에서 외국조달 부품과 국내조달 부품을 혼용하여 제작한 국내조달 기자재를 공급받아" -/
  f1 : w.item = .bondedImportBase
  /-- [s34] 원문: "소외회사가 외국조달 부품을 수입한 것이라면" -/
  f2 : w.recipientImports = some true
  /-- [s16] 원문: "1981.1.29" -/
  f3 : w.date = 19810129

theorem holding (w : World) (hf : Findings w) : ¬ Included w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2, hf.f3] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .bondedImportBase
    recipientImports := some true
    date := 19810129 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.TaxBase.Cases.C92Nu9715
