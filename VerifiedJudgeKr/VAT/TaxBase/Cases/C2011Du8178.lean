import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2013-04-11 선고 2011두8178 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-04-11_2011두8178.md` (sha256 `8375ff3b8c695b25…`).
문장 대장: `docs/vat29/ledger/2011두8178.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2011Du8178

namespace I1

/-!
## 쟁점 2011두8178-1 — 보정용

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s21] 원문: "소외 3, 소외 4에 대한 면제 차임 합계 20,100,000원"

이 판결이 스스로 세운 법리로 증명함: discountAnyTime
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "㉮ 2005. 11. 30. 소외 3과 2005. 9. 15.부터 10. 30.까지의 연체 차임 13,350,000원" -/
  f1 : w.item = .reducedByLaterEvent
  /-- [s18] 원문: "부동산임대차계약에서 정한 차임에서 이 사건 임차인들이 연체한 이 사건 차임 상당액 등을 차감" -/
  f2 : w.directlyDeducted = some true
  /-- [s17] 원문: "유치권 행사로 영업에 지장이 있었던 사정을 고려하여" -/
  f3 : w.tiedToSupplyTerms = some true
  /-- [s17] 원문: "2005. 11. 30." -/
  f4 : w.reasonPeriod = 20052
  /-- [s19] 원문: "2005년 제2기분" -/
  f5 : w.taxPeriod = 20052
  /-- [s17] 원문: "유치권 행사로 영업에 지장이 있었던 사정을 고려하여" -/
  f6 : w.settlementDiscount = some false

theorem holding (w : World) (hf : Findings w) : ¬ Included w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2, hf.f3, hf.f4, hf.f5, hf.f6] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .reducedByLaterEvent
    directlyDeducted := some true
    tiedToSupplyTerms := some true
    reasonPeriod := 20052
    taxPeriod := 20052
    settlementDiscount := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두8178-2 — 보정용

법원의 결론: 그 금액은 과세표준에 포함된다
[s21] 원문: "아로마에 대한 면제 차임 195,100,000원은 그 면제합의일인 2006. 12. 20.이 속하는 과세기간인 2006년 제2기의 총공급가액에서"

이 판결이 스스로 세운 법리로 증명함: discountAnyTime
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "아로마와는 2006. 12. 20." -/
  f1 : w.item = .reducedByLaterEvent
  /-- [s17] 원문: "2006. 12. 20." -/
  f2 : w.reasonPeriod = 20062
  /-- [s19] 원문: "2005년 제2기분" -/
  f3 : w.taxPeriod = 20052

theorem holding (w : World) (hf : Findings w) : Included w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2, hf.f3] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .reducedByLaterEvent
    reasonPeriod := 20062
    taxPeriod := 20052 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2011두8178-3 — 보정용

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s29] 원문: "이와 같은 원심의 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "아로마의 임대차목적물 원상회복의무의 이행에 갈음하여 손해배상금 명목으로 받은 것" -/
  f1 : w.item = .inLieuOfObligation
  /-- [s27] 원문: "원고 등이 아로마에 철거용역을 제공한 바도 없으므로" -/
  f2 : w.renderedForIt = some false

theorem holding (w : World) (hf : Findings w) : ¬ Included w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .inLieuOfObligation
    renderedForIt := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.TaxBase.Cases.C2011Du8178
