import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2003-01-10 선고 2001두3105 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-01-10_2001두3105.md` (sha256 `74a1e71f8a0e6ce8…`).
문장 대장: `docs/vat29/ledger/2001두3105.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2001Du3105

namespace I2

/-!
## 쟁점 2001두3105-2 — 보정용

법원의 결론: 그 금액은 과세표준에 포함된다
[s12] 원문: "원심의 위와 같은 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "수질개선부담금 상당액을 판매대금에 덧붙여 지급받은 것" -/
  f1 : w.item = .levyAddedToPrice
  /-- [s11] 원문: "수질개선부담금은 먹는샘물 제조업자 등이 부담하여야 하고 그와 거래관계에 있는 도·소매상들이 부담할 것은 아니므로" -/
  f2 : w.levyOwedBySupplier = some true

theorem holding (w : World) (hf : Findings w) : Included w := by
  simp only [Included, hf.f1]
  exact Or.inl hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .levyAddedToPrice
    levyOwedBySupplier := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.TaxBase.Cases.C2001Du3105
