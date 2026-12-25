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

법원의 결론: 부인하지 않는다
[s20] 원문: "당좌대월이자율보다 높은 수익률(할인율)로 이 사건 후순위사채 등을 매입한 원고의 거래행위는 구 법 시행령 제47조 제2항 단서 소정의 금전을 대여한 경우로서 상환기한을 정하여 당좌대월이자율로 이자를 수수하기로 약정한 때에 해당한다고 봄이 상당하다"

**미증명** (rule_gap): 법원은 상환기한을 정해 당좌대월이자율(12%)보다 높은 수익률(17.26%)로 약정했으므로 구 시행령 제47조 제2항 단서에 든다고 했다. 인정사실로 OverdraftAgreed와 '제47조(현행 제89조 제3항)의 시가 이자율은 어느 것도 약정 이자율을 넘지 않는다'까지는 증명된다. 그러나 규칙의 Market은 금전 대여에도 비교가격·감정가액·보충적 평가액 생성자를 열어 두고 있어, 그런 자료가 없다는 사실(판결문에 구절 없음)이 없으면 ¬ Below w, 따라서 ¬ Denied w를 끌어낼 수 없다. 경제적 합리성이 있다고 말하는 구절도 없다(원심의 '경제적 합리성을 결한' 판단은 파기된 부분이라 받지 않았다). [하급심 보강] 원심·제1심에도 원고와 삼성증권 사이 특수관계의 근거 사실(출자비율, 계열회사 등)은 없고 '특수관계자인'이라는 표현뿐이어서(a11, b9) Related w는 판단 전제로 남는다. 원심의 정상 수익률·할인율 인정(a33~a35)은 대법원이 파기한 '경제적 합리성 결여·단서 배제' 판단의 근거이고 대법원은 제47조 제2항 단서로 시가 이자율을 달리 보았으므로 비교가격으로 옮기지 않았다. 사업연도 개시일도 없다. 매입일(대여일)이 예탁일과 같은 날이라는 점만 원심 a11('당일')로 출처를 분명히 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제47조 제2항" -/
  f2 : w.decreeBefore = some 15970
  /-- [s20] 원문: "원고의 거래행위는 구 법 시행령 제47조 제2항 단서 소정의 금전을 대여한 경우" -/
  f3 : w.form = .lending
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
  /-- [s13] 원문: "원고와 삼성증권, 삼성종합화학, 삼성에버랜드와 사이에 구 법 시행령 제46조 제1항 소정의 특수관계가 있다고 보고 부당행위계산부인의 대상 여부를 판단한 것은 정당한 것으로 수긍이 가고" -/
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
    price := 1726
    overdraftRate := 1200
    loanDate := 19971230
    actDate := 19971230
    higherBorrowingRate := some 2500
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2005Du9415
