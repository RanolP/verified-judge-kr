import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2012-11-29 선고 2010두19294 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-11-29_2010두19294.md` (sha256 `e0721502e04a8c41…`).
원심: 대구고등법원 2010-08-13 선고 2009누2291, precedent-kr `세무/하급심/대구고등법원_2010-08-13_2009누2291.md` (sha256 `237174e820443014…`).
문장 대장: `docs/cit52/ledger/2010두19294.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2010Du19294

namespace I1__2_

/-!
## 쟁점 2010두19294-1-(2) — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s19] 원문: "부당행위계산 부인대상에 해당한다고 단정하기는 어렵다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것) 제28조 제1항 제4호 (나)목, 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [m1] 원문: "구 법인세법 시행령(2006. 2. 9. 대통령령 19328호로 개정되기 전의 것) 제53조 제1항, 제88조 제1항" -/
  f2 : w.decreeBefore = some 19328
  /-- [s10] 원문: "대성산업에 자금을 대여한 것" -/
  f3 : w.form = .lending
  /-- [s9] 원문: "대성산업은 2001. 6. 7. 그가 소유하고 있는 상장주식인 원고의 주식 180만 주와 교환할 수 있는 권리가 부여된 액면가액 540억 원, 이자율 연 8%, 교환가액 1주당 30,000원, 만기일 2004. 6. 7.로 된 이 사건 교환사채를 발행하였고, 원고가 같은 날 이를 전부 인수한 사실" -/
  f4 : w.actDate = 20010607
  /-- [s9] 원문: "대성산업은 2001. 6. 7. 그가 소유하고 있는 상장주식인 원고의 주식 180만 주와 교환할 수 있는 권리가 부여된 액면가액 540억 원, 이자율 연 8%, 교환가액 1주당 30,000원, 만기일 2004. 6. 7.로 된 이 사건 교환사채를 발행하였고, 원고가 같은 날 이를 전부 인수한 사실" -/
  f5 : w.loanDate = 20010607
  /-- [s9] 원문: "이자율 연 8%" -/
  f6 : w.price = 800
  /-- [원심 대구고등법원 2010-08-13 선고 2009누2291 · a48] 원문: "원고의 보통주 180만주(전체발행주식수의 62.9%)"
  상급심에서 파기·배척되지 않음: 원심 인정사실 (2). 대법원도 s9에서 원심이 인정한 사실로 "그가 소유하고 있는 상장주식인 원고의 주식 180만 주"를 그대로 적었고, 상고이유는 업무무관 가지급금 해당 여부·경제적 합리성·재조사만 다투었으며 대성산업의 주식 보유와 특수관계는 다투어지지 않았다(s14는 특수관계 있는 대성산업에 대한 대여라는 원심 판단을 수긍). 파기 사유는 경제적 합리성 판단(s19, s20)과 재조사(s29, s30)다. -/
  f7 : w.tiesFromTaxpayer = [.shareholder { permille := some 629, listed := true }]
  /-- [s10] 원문: "국세청장이 고시한 당좌대출이자율(2001년 11%, 2002년 이후에는 9%)" -/
  f8 : w.overdraftRate = 1100

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성을 결여한 비정상적인 자금의 저율대여로서 부당행위계산 부인대상에 해당한다고 단정하기는 어렵다" -/
  a1 : w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  have _ := hf.f3
  exact not_denied_of_rational w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 19328
    form := .lending
    actDate := 20010607
    loanDate := 20010607
    price := 800
    tiesFromTaxpayer := [.shareholder { permille := some 629, listed := true }]
    overdraftRate := 1100
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1__2_

end VJK.CIT52.Cases.C2010Du19294
