import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1987-05-12 선고 86누874 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-05-12_86누874.md` (sha256 `f915504cbbd8d0fa…`).
문장 대장: `docs/vat29/ledger/86누874.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C86Nu874

namespace I1

/-!
## 쟁점 86누874-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s14] 원문: "위 수금수수료도 원고의 부가가치세과세표준에 포함된다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "출고가격과 대리점 이익을 합한 소비자 가격에 수금수수료를 가산한 금액으로 판매하고" -/
  f1 : w.item = .agreedPrice

theorem holding (w : World) (hf : Findings w) : Included w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .agreedPrice }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C86Nu874
