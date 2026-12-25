import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2023-06-01 선고 2019두38472 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-06-01_2019두38472.md` (sha256 `24879483ddece6f5…`).
문장 대장: `docs/cit52/ledger/2019두38472.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2019Du38472

namespace I1

/-!
## 쟁점 2019두38472-1 — 검증용(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s22] 원문: "평가한 가액을 이 사건 주식의 시가로 보아 이 사건 처분을 한 것은 적법하다고 판단하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것, 이하 같다) 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [s14] 원문: "구 법인세법 시행령(2010. 12. 30. 대통령령 제22577호로 개정되기 전의 것, 이하 같다) 제89조 제2항 제2호" -/
  f2 : w.decreeBefore = some 22577
  /-- [s11] 원문: "장외거래를 통해 이 사건 주식을 이 사건 거래가격에 양도하였다" -/
  f3 : w.form = .transfer
  /-- [s11] 원문: "장외거래를 통해" -/
  f4 : w.onExchange = false
  /-- [s11] 원문: "원고는 2010. 11. 22. 삼성에스디에스와 이 사건 주식 양도계약(이하 ‘이 사건 양도계약’이라 한다)을 체결하고, 장외거래를 통해 이 사건 주식을 이 사건 거래가격에 양도하였다" -/
  f5 : w.actDate = 20101122
  /-- [s10] 원문: "1주당 33,531원(이하 ‘이 사건 거래가격’이라 한다)에 양도하기로 하는" -/
  f6 : w.price = 33531
  /-- [s10] 원문: "발행주식 150만주" -/
  f7 : w.qty = 1500000
  /-- [s10] 원문: "코스닥시장상장법인으로서 원고가 최대주주인 주식회사 크레듀" -/
  f8 : w.asset = .listedShare
  /-- [s14] 원문: "2010 사업연도 법인세(가산세 포함)를 경정·고지하였다" -/
  f9 : 20040101 ≤ w.fyStart
  /-- [s15] 원문: "재평가한 1주당 37,285원" -/
  f10 : w.supplementary = some 37285

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "특수관계에 있는 삼성에스디에스 주식회사" -/
  a1 : Related w
  /-- [s22] 원문: "이 사건 거래가격을 이 사건 주식의 객관적인 교환가치를 적정하게 반영한 시가로 볼 수 없고, 이 사건 주식은 경영권 프리미엄 산정의 어려움으로 인하여 시가가 불분명한 경우에 해당하므로" -/
  a2 : ∀ c, ¬ ComparableOk w c
  /-- [s22] 원문: "피고가 구 법인세법 시행령 제89조 제2항 제2호에 따라 구 상증세법 제63조 제1항, 제3항을 준용하여 평가한 가액을 이 사건 주식의 시가로 보아 이 사건 처분을 한 것은 적법하다고 판단하였다" -/
  a3 : w.supplementaryLawful
  /-- [s25] 원문: "경제적 합리성을 결여한 비정상적인 거래에 해당한다고 판단하였다" -/
  a4 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a1, ?_, ha.a4⟩
  simp only [TypeMet, hf.f3]
  refine ⟨37285, .supplementary 37285 ha.a2 (Or.inr ?_) hf.f10 ha.a3, by simp [hf.f6], ?_⟩
  · simp [AppraisalAllowed, hf.f8, decreeLacks, hf.f2]
    exact hf.f9
  · refine Or.inr (Or.inr (Or.inr ?_))
    simp [hf.f6]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 22577
    form := .transfer
    onExchange := false
    actDate := 20101122
    price := 33531
    qty := 1500000
    asset := .listedShare
    fyStart := 20100101
    supplementary := some 37285
    supplementaryLawful := True
    tiesFromTaxpayer := [.investee (some 300)] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, by decide, rfl⟩, ⟨Or.inl ⟨.investee (some 300), by simp [model], by simp [TieQualifies, Investee30, decreeHas, model, World.base]⟩, ?_, trivial, by simp [model, World.base]⟩⟩
  intro c hc
  simp [ComparableOk, model, World.base] at hc

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2019두38472-2 — 검증용(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s25] 원문: "원고가 이 사건 주식을 시가보다 낮은 가격에 특수관계자인 삼성에스디에스에 양도한 것은 경제적 합리성을 결여한 비정상적인 거래에 해당한다고 판단하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것, 이하 같다) 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [s14] 원문: "구 법인세법 시행령(2010. 12. 30. 대통령령 제22577호로 개정되기 전의 것, 이하 같다) 제89조 제2항 제2호" -/
  f2 : w.decreeBefore = some 22577
  /-- [s11] 원문: "장외거래를 통해 이 사건 주식을 이 사건 거래가격에 양도하였다" -/
  f3 : w.form = .transfer
  /-- [s11] 원문: "장외거래를 통해" -/
  f4 : w.onExchange = false
  /-- [s11] 원문: "원고는 2010. 11. 22. 삼성에스디에스와 이 사건 주식 양도계약(이하 ‘이 사건 양도계약’이라 한다)을 체결하고, 장외거래를 통해 이 사건 주식을 이 사건 거래가격에 양도하였다" -/
  f5 : w.actDate = 20101122
  /-- [s10] 원문: "1주당 33,531원(이하 ‘이 사건 거래가격’이라 한다)에 양도하기로 하는" -/
  f6 : w.price = 33531
  /-- [s10] 원문: "발행주식 150만주" -/
  f7 : w.qty = 1500000
  /-- [s10] 원문: "코스닥시장상장법인으로서 원고가 최대주주인 주식회사 크레듀" -/
  f8 : w.asset = .listedShare
  /-- [s14] 원문: "2010 사업연도 법인세(가산세 포함)를 경정·고지하였다" -/
  f9 : 20040101 ≤ w.fyStart
  /-- [s15] 원문: "재평가한 1주당 37,285원" -/
  f10 : w.supplementary = some 37285

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "특수관계에 있는 삼성에스디에스 주식회사" -/
  a1 : Related w
  /-- [s22] 원문: "이 사건 거래가격을 이 사건 주식의 객관적인 교환가치를 적정하게 반영한 시가로 볼 수 없고, 이 사건 주식은 경영권 프리미엄 산정의 어려움으로 인하여 시가가 불분명한 경우에 해당하므로" -/
  a2 : ∀ c, ¬ ComparableOk w c
  /-- [s22] 원문: "피고가 구 법인세법 시행령 제89조 제2항 제2호에 따라 구 상증세법 제63조 제1항, 제3항을 준용하여 평가한 가액을 이 사건 주식의 시가로 보아 이 사건 처분을 한 것은 적법하다고 판단하였다" -/
  a3 : w.supplementaryLawful
  /-- [s25] 원문: "경제적 합리성을 결여한 비정상적인 거래에 해당한다고 판단하였다" -/
  a4 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a1, ?_, ha.a4⟩
  simp only [TypeMet, hf.f3]
  refine ⟨37285, .supplementary 37285 ha.a2 (Or.inr ?_) hf.f10 ha.a3, by simp [hf.f6], ?_⟩
  · simp [AppraisalAllowed, hf.f8, decreeLacks, hf.f2]
    exact hf.f9
  · refine Or.inr (Or.inr (Or.inr ?_))
    simp [hf.f6]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 22577
    form := .transfer
    onExchange := false
    actDate := 20101122
    price := 33531
    qty := 1500000
    asset := .listedShare
    fyStart := 20100101
    supplementary := some 37285
    supplementaryLawful := True
    tiesFromTaxpayer := [.investee (some 300)] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, by decide, rfl⟩, ⟨Or.inl ⟨.investee (some 300), by simp [model], by simp [TieQualifies, Investee30, decreeHas, model, World.base]⟩, ?_, trivial, by simp [model, World.base]⟩⟩
  intro c hc
  simp [ComparableOk, model, World.base] at hc

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2019Du38472
