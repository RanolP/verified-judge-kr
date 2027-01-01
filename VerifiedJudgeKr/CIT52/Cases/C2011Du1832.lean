import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2013-12-26 선고 2011두1832 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-12-26_2011두1832.md` (sha256 `5814b2c55d91d3d5…`).
문장 대장: `docs/cit52/ledger/2011두1832.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2011Du1832

namespace I1

/-!
## 쟁점 2011두1832-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s11] 원문: "이와 다른 전제에서 한 피고의 이 사건 법인세 부과처분은 그 전부가 위법하다"

이 판결이 스스로 세운 법리로 증명함: taxpayer_basis
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2005. 12. 31. 법률 제7838호로 개정되기 전의 것) 제52조 제1항" -/
  f1 : w.lawBefore = some 7838
  /-- [m1] 원문: "구 법인세법 시행령(2001. 12. 31. 대통령령 제17457호로 개정되기 전의 것) 제87조 제1항 제2호" -/
  f2 : w.decreeBefore = some 17457
  /-- [s10] 원문: "유상증자에 단독으로 참여하여 신주 190만 주(1주당 금액 5,000원)를 95억 원에 인수하고" -/
  f3 : w.form = .newShare
  /-- [s10] 원문: "원고는 2001. 6. 21. 총발행주식의 100%를 보유하고 있던 자회사인 주식회사 한일정보통신(이하 ‘한일정보통신’이라 한다)의 유상증자에 단독으로 참여하여 신주 190만 주(1주당 금액 5,000원)를 95억 원에 인수하고" -/
  f4 : w.actDate = 20010621
  /-- [s10] 원문: "신주 190만 주(1주당 금액 5,000원)를 95억 원에 인수하고" -/
  f5 : w.price = 5000 ∧ w.qty = 1900000
  /-- [s10] 원문: "총발행주식의 100%를 보유하고 있던 자회사인 주식회사 한일정보통신" -/
  f6 : ∃ h : Holding, h.permille = some 1000 ∧ Tie.shareholder h ∈ w.tiesFromCounterparty
  /-- [s10] 원문: "총발행주식의 100%를 보유하고 있던 자회사인 주식회사 한일정보통신" -/
  f7 : ∃ d, Tie.investee (some 0) 1000 d ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "한일정보통신과 케이에프텍이 원고의 주주에 해당한다거나 다른 특수관계자에 해당한다는 점에 대한 증명이 없는 이상" -/
  a1 : ∀ t, t ∈ w.tiesFromTaxpayer → (∃ d, t = .investee (some 0) 1000 d) ∨ ¬ TieQualifies w t

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  apply not_denied_of_not_related
  rintro (⟨t, ht, hq⟩ | ⟨hb, _⟩)
  · rcases ha.a1 t ht with ⟨d, rfl⟩ | h
    · simp [TieQualifies, NewControl, Art2, InvesteeNoRatio, decreeHas, hf.f2] at hq
    · exact h hq
  · simp [Bidirectional, decreeHas, hf.f2] at hb

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7838
    decreeBefore := some 17457
    form := .newShare
    actDate := 20010621
    price := 5000
    qty := 1900000
    tiesFromCounterparty := [.shareholder { permille := some 1000 }]
    tiesFromTaxpayer := [.investee (some 0) 1000] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨{ permille := some 1000 }, rfl, by simp [model]⟩, ⟨false, by simp [model]⟩⟩, ⟨?_⟩⟩
  intro t ht
  simp [model] at ht
  exact Or.inl ⟨false, ht⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2011Du1832
