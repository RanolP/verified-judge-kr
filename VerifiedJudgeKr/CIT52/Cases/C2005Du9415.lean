import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2007-09-20 선고 2005두9415 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-09-20_2005두9415.md` (sha256 `9cbdcc7861c0cdb7…`).
원심: 서울고등법원 2005-06-10 선고 2003누13986, precedent-kr `세무/하급심/서울고등법원_2005-06-10_2003누13986.md` (sha256 `1e70ccd492f6719d…`).
제1심: 서울행정법원 2003-07-03 선고 2002구합40514, precedent-kr `세무/하급심/서울행정법원_2003-07-03_2002구합40514.md` (sha256 `ab92a3de3a260fa0…`).
문장 대장: `docs/cit52/ledger/2005두9415.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2005Du9415

namespace I2

/-!
## 쟁점 2005두9415-2 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s20] 원문: "당좌대월이자율보다 높은 수익률(할인율)로 이 사건 후순위사채 등을 매입한 원고의 거래행위는 구 법 시행령 제47조 제2항 단서 소정의 금전을 대여한 경우로서 상환기한을 정하여 당좌대월이자율로 이자를 수수하기로 약정한 때에 해당한다고 봄이 상당하다"

이 판결이 스스로 세운 법리로 증명함: loan_proviso, overdraft_agreed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제47조 제2항" -/
  f2 : w.decreeBefore = some 15970
  /-- [s10] 원문: "삼성증권 주식회사(이하 ‘삼성증권’이라 한다)" -/
  f4 : w.toBusiness = true
  /-- [s19] 원문: "상환기한 1년 6월인 후순위사채 400억 원" -/
  f5 : w.fixedTerm = true
  /-- [s19] 원문: "후순위사채 400억 원을 17.26%의 수익률로 매입" -/
  f6 : w.price = 1726
  /-- [s19] 원문: "당좌대월이자율은 1996. 1. 1. 이후 연 12%" -/
  f7 : w.overdraftRate = 1200
  /-- [원심 서울고등법원 2005-06-10 선고 2003누13986 · a11] 원문: "원고는 1997. 12. 30. 장기신용은행에 특정금전신탁 400억 원을 예탁하고, 당일 장기신용은행에 지시하여 특수관계자인 삼성증권 주식회사가 발행한 후순위사채(만기 1년6월, 이하 ‘이 사건 후순위사채’라 한다) 400억 원을 17.26%의 수익률로 매입하였고"
  상급심이 수긍함: [s19] "원고가 1997. 12. 30. 장기신용은행에 특정금전신탁 400억 원을 예탁하고 장기신용은행에게 지시하여 특수관계자인 삼성증권이 발행한 상환기한 1년 6월인 후순위사채 400억 원을 17.26%의 수익률로 매입하였고" -/
  f8 : w.loanDate = 19971230
  /-- [원심 서울고등법원 2005-06-10 선고 2003누13986 · a11] 원문: "원고는 1997. 12. 30. 장기신용은행에 특정금전신탁 400억 원을 예탁하고, 당일 장기신용은행에 지시하여 특수관계자인 삼성증권 주식회사가 발행한 후순위사채(만기 1년6월, 이하 ‘이 사건 후순위사채’라 한다) 400억 원을 17.26%의 수익률로 매입하였고"
  상급심이 수긍함: [s19] "원고가 1997. 12. 30. 장기신용은행에 특정금전신탁 400억 원을 예탁하고 장기신용은행에게 지시하여 특수관계자인 삼성증권이 발행한 상환기한 1년 6월인 후순위사채 400억 원을 17.26%의 수익률로 매입하였고" -/
  f9 : w.actDate = 19971230
  /-- [s19] 원문: "원고는 1997. 12. 23. 3년 만기 회사채를 25%의 수익률로 발행한 사실" -/
  f10 : w.higherBorrowingRate = some 2500

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "재무구조를 개선하고 시장의 지위를 강화하기 위한 자금의 대여로서 업무와 관련 없이 가지급금을 지급한 것에 해당한다고 판단한 것은 정당한 것으로 수긍이 가고" -/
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
    price := 1726
    overdraftRate := 1200
    loanDate := 19971230
    actDate := 19971230
    higherBorrowingRate := some 2500
    moneyLoan := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨?_, ?_⟩ <;> constructor <;> first | rfl | trivial | decide | (simp [model, World.base]; done) | exact Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩ | (simp [model, World.base, Benefit, ComparableOk]; done)

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2005Du9415
