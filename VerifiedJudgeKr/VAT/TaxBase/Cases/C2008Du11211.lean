import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2008-09-25 선고 2008두11211 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-09-25_2008두11211.md` (sha256 `447a7b8eb99622be…`).
문장 대장: `docs/vat29/ledger/2008두11211.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2008Du11211

namespace I1

/-!
## 쟁점 2008두11211-1 — 보정용

법원의 결론: 그 금액은 과세표준에 포함된다
[s14] 원문: "상품권의 액면가액 또는 그 취득가액을 공제할 수는 없다고 봄이 타당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "게임기 이용자들이 게임기에 투입한 총금액" -/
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

end VJK.VAT.TaxBase.Cases.C2008Du11211
