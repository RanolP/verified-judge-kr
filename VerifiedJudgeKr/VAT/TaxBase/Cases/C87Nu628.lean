import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1987-12-22 선고 87누628 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-12-22_87누628.md` (sha256 `c1196333a5737ebc…`).
문장 대장: `docs/vat29/ledger/87누628.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C87Nu628

namespace I1

/-!
## 쟁점 87누628-1 — hold-out(사후 검증)

법원의 결론: 그 산정 방법은 위법하다
[s21] 원문: "정상적인 거래가격을 기준으로 한 것이 아니어서 위법하다는 취지로 판단하고 있는 바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "원고가 특수관계에 있는 소외 대명기업주식회사에게 원고소유인 이 사건 토지를 임대하고" -/
  f1 : w.setting = .relatedLease
  /-- [s21] 원문: "건물의 시가표준액과 토지의 시가표준액을 합한 금액에서 토지의 시가표준액이 차지하는 비율을 곱하는 방법" -/
  f2 : w.basis = .buildingRentFormula

theorem holding (w : World) (hf : Findings w) : ¬ MethodAllowed w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    setting := .relatedLease
    basis := .buildingRentFormula }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C87Nu628
