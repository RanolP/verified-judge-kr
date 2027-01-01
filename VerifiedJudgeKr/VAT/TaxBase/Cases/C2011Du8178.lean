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

이 판결이 스스로 세운 법리로 증명함: laterReduction
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "2005. 9. 15.부터 10. 30.까지의 연체 차임 13,350,000원(= 8,900,000원 × 1.5)을 면제하기로" -/
  f1 : w.item = .reducedByLaterEvent
  /-- [s17] 원문: "연체 차임 13,350,000원(= 8,900,000원 × 1.5)을 면제하기로" -/
  f2 : w.directlyDeducted = some true
  /-- [s17] 원문: "2005. 11. 30. 소외 3과" -/
  f3 : w.reasonPeriod = 20052
  /-- [s19] 원문: "2005년 제2기분" -/
  f4 : w.taxPeriod = 20052
  /-- [s17] 원문: "유치권 행사로 영업에 지장이 있었던 사정을 고려하여" -/
  f5 : w.settlementDiscount = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "부동산 임대용역을 제대로 공급하지 못하였음을 이유로 그 공급 후에 면제된 것" -/
  a1 : w.tiedToSupplyTerms = some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : w.periodSpecial ≠ some true → ¬ Included w := by
  intro hs
  simp only [Included, hf.f1, ReducedLater]
  rintro (⟨h, _⟩ | ⟨_, _, h⟩)
  · exact hs h
  · exact h ⟨⟨hf.f2, ha.a1, Or.inl hf.f5⟩, by rw [hf.f3, hf.f4]⟩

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

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두8178-2 — 보정용

법원의 결론: 그 금액은 과세표준에 포함된다
[s21] 원문: "아로마에 대한 면제 차임 195,100,000원은 그 면제합의일인 2006. 12. 20.이 속하는 과세기간인 2006년 제2기의 총공급가액에서"

이 판결이 스스로 세운 법리로 증명함: laterReduction
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "연체 차임 175,000,000원(= 70,000,000원 × 2.5)을 면제하기로 합의하였다" -/
  f1 : w.item = .reducedByLaterEvent
  /-- [s17] 원문: "아로마와는 2006. 12. 20." -/
  f2 : w.reasonPeriod = 20062
  /-- [s19] 원문: "2005년 제2기분" -/
  f3 : w.taxPeriod = 20052
  /-- [s17] 원문: "2005. 9. 1.부터 11. 15.까지의 연체 차임" -/
  f4 : w.supplyPeriod = 20052

theorem holding (w : World) (hf : Findings w) : w.periodSpecial ≠ some true → Included w := by
  intro hs
  simp only [Included, hf.f1, ReducedLater]
  exact Or.inr ⟨hs, by rw [hf.f4, hf.f3], fun h => absurd h.2 (by rw [hf.f2, hf.f3]; decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .reducedByLaterEvent
    reasonPeriod := 20062
    taxPeriod := 20052
    supplyPeriod := 20052 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2011두8178-3 — 보정용

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s29] 원문: "이와 같은 원심의 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: inLieuPayment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "원고 등이 임대차목적물에 대한 원상복구비로 사용하고, 원상복구비가 이 사건 잔액을 초과하더라도 추가로 비용을 청구하지 않기로 한다" -/
  f1 : w.item = .inLieuOfObligation
  /-- [s27] 원문: "원고 등이 아로마에 철거용역을 제공한 바도 없으므로" -/
  f2 : w.renderedForIt = some false

theorem holding (w : World) (hf : Findings w) : ¬ Included w := by
  simp [Included, hf.f1, hf.f2]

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
