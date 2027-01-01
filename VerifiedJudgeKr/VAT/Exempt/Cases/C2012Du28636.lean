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

이 판결이 스스로 세운 법리로 증명함: separateFoodShop
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "1층에서는 쇠고기와 부산물들을 판매하는 정육매장을, 2층에서는 고객들이 구입하여 온 쇠고기를 조리하여 먹을 수 있는 접객시설을 갖춘 식당을 운영한 사실" -/
  f1 : w.activity = .foodSaleWithDining
  /-- [s13] 원문: "1층에서는 쇠고기와 부산물들을 판매하는 정육매장" -/
  f2 : w.processing = some .butchering
  /-- [s13] 원문: "쇠고기와 부산물들을 판매하는" -/
  f3 : w.edible = some true
  /-- [s14] 원문: "원고가 2층 식당에서 고객들에게 쇠고기 자체를 조리하여 제공하지도 않았으므로" -/
  f5 : w.cookedBySupplier = some false
  /-- [s13] 원문: "원고의 1층 정육매장에서 이루어진 쇠고기 매출" -/
  f4 : w.isBeef = true
  /-- [s13] 원문: "1층 정육매장과 2층 식당은 출입문이 별도로 구분되어 있고, 각 층마다 별도의 계산대를 설치하여 계산이 이루어지고 있으며" -/
  f6 : w.soldAtSeparateShop = some true

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  have h : FoodExempt w := by
    simp [FoodExempt, FoodGoodsSupply, ListedFood, PrimaryOnly, hf.f1, hf.f2, hf.f3, hf.f4, hf.f5, hf.f6]
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .foodSaleWithDining
    processing := some .butchering
    edible := some true
    isBeef := true
    cookedBySupplier := some false
    soldAtSeparateShop := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2012Du28636
