import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1987-10-28 선고 86누510 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-10-28_86누510.md` (sha256 `f9dcf6fca2541761…`).
문장 대장: `docs/vat29/ledger/86누510.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C86Nu510

namespace I2

/-!
## 쟁점 86누510-2 — hold-out(사후 검증)

법원의 결론: 그 산정 방법은 위법하다
[s41] 원문: "이 사건 과세처분의 취소를 명한 것은 정당하므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "특수관계자와의 거래에 있어서 부당하게 낮은 대가를 받은 경우에 해당한다고 하여" -/
  f1 : w.setting = .relatedLease
  /-- [s38] 원문: "이 사건 토지위에 건축한 건물을 타에 임대함으로서 얻은 총임대료를 기준으로 삼고 있는 것" -/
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

end I2

end VJK.VAT.TaxBase.Cases.C86Nu510
