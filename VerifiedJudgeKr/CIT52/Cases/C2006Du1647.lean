import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2007-09-20 선고 2006두1647 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-09-20_2006두1647.md` (sha256 `a62b01102b3c494f…`).
문장 대장: `docs/cit52/ledger/2006두1647.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2006Du1647

namespace I2

/-!
## 쟁점 2006두1647-2 — 보정용

법원의 결론: 부인하지 않는다
[s35] 원문: "위 후순위사채 매입으로 인한 인정이자를 계산하여 익금으로 산입하여서는 아니될 것이다"

**미증명** (rule_gap): 법원은 대여 당시 당좌대월이자율(12%) 이상(13%)으로 상환기한을 정해 약정했으므로 구 시행령 제47조 제2항 단서에 들어 인정이자를 계산할 수 없다고 했다. 인정사실로 OverdraftAgreed와 '제3항(구 제47조 제2항)의 시가 이자율은 어느 것도 약정 이자율을 넘지 않는다'까지는 증명된다. 그러나 규칙의 Market은 금전 대여에도 비교가격·감정가액·보충적 평가액 생성자를 열어 두고 있어, 그런 자료가 없다는 사실(판결문에 구절 없음)이 없으면 ¬ Below w, 따라서 ¬ Denied w를 끌어낼 수 없다. 경제적 합리성을 직접 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m15] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m17] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제47조 제2항" -/
  f2 : w.decreeBefore = some 15970
  /-- [s25] 원문: "실질적으로 원고가 엘지종금에 자금을 대여한 것" -/
  f3 : w.form = .lending
  /-- [s25] 원문: "엘지종합금융 주식회사" -/
  f4 : w.toBusiness = true
  /-- [s33] 원문: "상환기한(만기)과 이자율이 정해져 있고" -/
  f5 : w.fixedTerm = true
  /-- [s33] 원문: "그 이자율은 연 13%로써" -/
  f6 : w.price = 1300
  /-- [s33] 원문: "당시 적용되던 당좌대월이자율 12%" -/
  f7 : w.overdraftRate = 1200
  /-- [s28] 원문: "원고가 1997. 11. 29. 특수관계자인 엘지종금이 발행한 이 사건 후순위사채 100억 원 상당을 매입한 것" -/
  f8 : w.loanDate = 19971129
  /-- [s28] 원문: "원고가 1997. 11. 29. 특수관계자인 엘지종금이 발행한 이 사건 후순위사채 100억 원 상당을 매입한 것" -/
  f9 : w.actDate = 19971129
  /-- [s28] 원문: "원고의 차입금 이자율(33.5%)" -/
  f10 : w.higherBorrowingRate = some 3350

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "특수관계자인 엘지종금" -/
  a1 : Related w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : OverdraftAgreed w ∧ ∀ r, MarketRate w r → r ≤ w.price := by
  have _ := ha
  have hoa : OverdraftAgreed w := by simp [OverdraftAgreed, decreeHas, hf.f2, hf.f8, hf.f4, hf.f5, hf.f6, hf.f7]
  have h11 : ¬ Rate2011On w := by simp [Rate2011On, decreeHas, hf.f2]
  have h09 : ¬ Rate2009On w := by simp [Rate2009On, decreeHas, hf.f2]
  have h07 : ¬ Rate2007On w := by simp [Rate2007On, decreeHas, hf.f2]
  refine ⟨hoa, ?_⟩
  intro r hr
  cases hr <;> first | contradiction | simp [hf.f6, hf.f7]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .lending
    toBusiness := true
    fixedTerm := true
    price := 1300
    overdraftRate := 1200
    loanDate := 19971129
    actDate := 19971129
    higherBorrowingRate := some 3350
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2006Du1647
