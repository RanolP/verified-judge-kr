import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2024-12-26 선고 2022두49984 (부가가치세부과처분취소·부가가치세부과처분취소[이동통신서비스 의무사용약정을 체결하면서 단말기 구입 보조금을 지원받은 이용자가 의무사용약정을 중도 해지하면서 통신회사인 원고에게 지급한 위약금이 부가가치세 과세표준인 단말기 공급가액에 포함되는지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2024-12-26_2022두49984_49991.md` (sha256 `dea9be755d9f7121…`).
문장 대장: `docs/vat29/ledger/2022두49984.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2022Du49984

namespace I1

/-!
## 쟁점 2022두49984-1 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s32] 원문: "공급가액에 포함된다고 본 원심의 결론은 정당하다"

이 판결이 스스로 세운 법리로 증명함: shortcutPayment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 보조금 또는 할인금 범위 내에서 일정 금액의 위약금 또는 할인반환금을 원고가 직접 받기로" -/
  f1 : w.item = .discountClawback
  /-- [s14] 원문: "원고가 제조사로부터 단말기를 공급받아 대리점에 출고가격으로 판매하되" -/
  f2 : w.claimantSuppliedDiscounted = some true
  /-- [s14] 원문: "대리점은 보조금 지원 요건을 갖춘 이용자에게 출고가격에서 원고가 공시한 이 사건 보조금 상당액을 공제·차감한 가격으로 단말기를 일시불 또는 할부 방식으로 판매하였고" -/
  f3 : w.paidByBuyersCustomer = some true
  /-- [s14] 원문: "대리점이 이용자로부터 받는 대금 액수만을 원고에게 지급하거나 단말기 할부금 채권을 원고에게 양도하면 원고에 대한 단말기 대금은 모두 결제된 것으로 처리하였다" -/
  f4 : w.resellerPassedDiscount = some true

theorem holding (w : World) (hf : Findings w) : Included w := by
  simp only [Included, hf.f1, ClawbackInBase]
  exact ⟨hf.f2, Or.inr (Or.inl ⟨hf.f3, hf.f4⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .discountClawback
    claimantSuppliedDiscounted := some true
    paidByBuyersCustomer := some true
    resellerPassedDiscount := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022두49984-2 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s38] 원문: "공급가액에 포함된다고 볼 수 없다"

**미증명** (other): 원고가 3면 계약으로 단말기 할인판매의 공급자 지위를 넘겨받았는지가 다툼이다. 빠진 사실은 그 지위 이전 합의의 부존재인데, 법원은 "합의가 있었다고 인정하기 어렵다"고만 했고 증명 부족을 반대 사실로 바꾸지 않는다.
-/

end I2

end VJK.VAT.TaxBase.Cases.C2022Du49984
