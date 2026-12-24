import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2015-01-29 선고 2012두28636 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-01-29_2012두28636.md` (sha256 `8aaaceb364a36b9e…`).
문장 대장: `docs/vat26/ledger/2012두28636.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2012Du28636

namespace I1

/-!
## 쟁점 2012두28636-1 — 검증용(사후 검증)

법원의 결론: 면세 대상이다
[s15] 원문: "원심의 이러한 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "1층에서는 쇠고기와 부산물들을 판매하는 정육매장" -/
  f1 : w.activity = .butcherSaleWithRestaurant
  /-- [s13] 원문: "1층에서는 쇠고기와 부산물들을 판매하는 정육매장" -/
  f2 : w.processing = some .butchering
  /-- [s13] 원문: "쇠고기와 부산물들을 판매하는" -/
  f3 : w.edible = some true
  /-- [s13] 원문: "쇠고기와 부산물들을 판매하는" -/
  f4 : w.listedFood = some true
  /-- [s14] 원문: "원고가 2층 식당에서 고객들에게 쇠고기 자체를 조리하여 제공하지도 않았으므로" -/
  f5 : w.cookedBySupplier = some false

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  have h : FoodExempt w := by
    simp [FoodExempt, PrimaryOnly, hf.f1, hf.f2, hf.f3, hf.f4, hf.f5]
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .butcherSaleWithRestaurant
    processing := some .butchering
    edible := some true
    listedFood := some true
    cookedBySupplier := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2012Du28636
