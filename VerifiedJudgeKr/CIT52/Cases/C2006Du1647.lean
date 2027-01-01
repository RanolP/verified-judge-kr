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

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s35] 원문: "위 후순위사채 매입으로 인한 인정이자를 계산하여 익금으로 산입하여서는 아니될 것이다"

이 판결이 스스로 세운 법리로 증명함: loan_proviso, overdraft_agreed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m15] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m17] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제47조 제2항" -/
  f2 : w.decreeBefore = some 15970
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
  /-- [s25] 원문: "실질적으로 원고가 엘지종금에 자금을 대여한 것" -/
  a1 : w.form = .lending ∧ w.moneyLoan = some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  intro ⟨_, ht, _⟩
  have hd := hf.f2
  have ho : OverdraftAgreed w := by
    simp [OverdraftAgreed, decreeHas, hf.f2, hf.f8, hf.f4, hf.f5, hf.f6, hf.f7]
  simp only [TypeMet, ha.a1.1] at ht
  rcases ht with ⟨r, hr, hlt, _⟩ | h0 | ⟨hm, _⟩
  · rw [hf.f6] at hlt
    cases hr with
    | electedOverdraft h1 _ => simp [Rate2011On, decreeHas, hd] at h1
    | over5y h1 _ _ => simp [Rate2011On, decreeHas, hd] at h1
    | weighted2011 r h1 _ _ _ => simp [Rate2011On, decreeHas, hd] at h1
    | fallback2011 h1 _ => simp [Rate2011On, decreeHas, hd] at h1
    | weighted2009 r _ h2 _ _ => simp [Rate2009On, decreeHas, hd] at h2
    | overdraft2009 _ h2 _ => simp [Rate2009On, decreeHas, hd] at h2
    | weighted2007 r _ _ h3 _ => simp [Rate2007On, decreeHas, hd] at h3
    | fallback2007 _ _ h3 _ => simp [Rate2007On, decreeHas, hd] at h3
    | higher _ _ _ _ _ _ hn _ => exact hn ho
    | overdraft _ _ _ _ => rw [hf.f7] at hlt; omega
  · rw [hf.f6] at h0; omega
  · exact hm ha.a1.2

#assert_no_extra_axioms holding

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
    moneyLoan := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨?_, ?_⟩ <;> constructor <;> first | rfl | trivial | decide | (simp [model, World.base]; done) | exact Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩ | (simp [model, World.base, Benefit, ComparableOk]; done)

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2006Du1647
