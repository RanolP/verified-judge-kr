import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2010-11-11 선고 2008두8994 (법인세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_2010-11-11_2008두8994.md` (sha256 `a2716df0035536bc…`).
원심: 서울고등법원 2008-05-14 선고 2007누27280, precedent-kr `세무/하급심/서울고등법원_2008-05-14_2007누27280.md` (sha256 `5d0d0fddf001c53c…`).
제1심: 서울행정법원 2007-09-19 선고 2007구합13418, precedent-kr `세무/하급심/서울행정법원_2007-09-19_2007구합13418.md` (sha256 `376c06d26ae65cde…`).
문장 대장: `docs/cit52/ledger/2008두8994.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2008Du8994

namespace I1

/-!
## 쟁점 2008두8994-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s12] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: comparable_fit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울행정법원 2007-09-19 선고 2007구합13418 · b11] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전면 개정되기 전의 것) 제20조"
  상급심에서 파기·배척되지 않음: 신주 인수(1997. 6. 30.)에 적용된 법률 표기이고 다투어지지 않았다. 원심(a15)이 제1심 이유를 인용했고 대법원은 상고를 기각했다. -/
  f1 : w.lawBefore = some 5581
  /-- [제1심 서울행정법원 2007-09-19 선고 2007구합13418 · b25] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전면 개정되기 전의 것) 제46조 제2항 제4호"
  상급심에서 파기·배척되지 않음: 1997. 6. 30. 신주 인수에 적용된 시행령 표기이고 다투어지지 않았다. -/
  f2 : w.decreeBefore = some 15970
  /-- [s10] 원문: "원고가 소외 1 주식회사의 신주를 액면가인 1주당 5,000원에 인수" -/
  f3 : w.form = .newShare
  /-- [s10] 원문: "액면가인 1주당 5,000원에 인수" -/
  f4 : w.price = 5000
  /-- [제1심 서울행정법원 2007-09-19 선고 2007구합13418 · b26] 원문: "부당행위계산 부인하여 원고의 1997. 4. 1. ~ 1998. 3. 31. 사업연도의 소득금액을 조정"
  상급심에서 파기·배척되지 않음: 원심(a15)이 제1심 이유 1.항·2.항을 그대로 인용했고, 이 부분은 제1심의 다툼 없는 사실·처분 경위다. 원고의 상고이유는 시가와 경제적 합리성의 법리만 다투었고(s12) 대법원은 상고를 기각했다. -/
  f5 : w.fyStart = 19970401
  /-- [제1심 서울행정법원 2007-09-19 선고 2007구합13418 · b83] 원문: "1997. 6. 30. 취득한 이 사건 1주식"
  상급심에서 파기·배척되지 않음: 원심(a15)이 제1심 이유 1.항·2.항을 그대로 인용했다(b83은 2.항 판단 부분의 문장이고 원심이 고친 곳이 아니다). 인수일 1997. 6. 30.은 제1심 처분의 경위(b14~b15)에도 다툼 없는 사실로 적혀 있다. 원고의 상고이유는 시가와 경제적 합리성의 법리만 다투었고(s12) 대법원은 상고를 기각했다. -/
  f6 : w.actDate = 19970630
  /-- [제1심 서울행정법원 2007-09-19 선고 2007구합13418 · b15] 원문: "실권주 1,010,029주 중 700,000주(이하 이 사건 1주식이라 한다)를 1주당 액면가인 5,000원에 인수"
  상급심에서 파기·배척되지 않음: 원심(a15)이 제1심 이유 1.항·2.항을 그대로 인용했고, 이 부분은 제1심의 다툼 없는 사실·처분 경위다. 원고의 상고이유는 시가와 경제적 합리성의 법리만 다투었고(s12) 대법원은 상고를 기각했다. -/
  f7 : w.qty = 700000
  /-- [s10] 원문: "소외 1 주식회사의 구주가 협회중개시장에서 1주당 3,000원대에 거래되고 있었던 점" -/
  f8 : ∃ c, c ∈ w.comparables ∧ 3000 ≤ c.amount ∧ c.amount < 4000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "경제적 합리성을 결여한 행위라고 봄이 상당하고" -/
  a1 : ¬ w.rational
  /-- [제1심 서울행정법원 2007-09-19 선고 2007구합13418 · b11] 원문: "제20조 소정의 특수관계 있는 자(이하 특수관계자라 한다)의 지위에 있던"
  상급심에서 파기·배척되지 않음: 원심(a15)이 제1심 이유 1.항·2.항을 그대로 인용했고, 이 부분은 제1심의 다툼 없는 사실·처분 경위다. 원고의 상고이유는 시가와 경제적 합리성의 법리만 다투었고(s12) 대법원은 상고를 기각했다. -/
  a2 : Related w
  /-- [원심 서울고등법원 2008-05-14 선고 2007누27280 · a20] 원문: "협회등록시장에서의 거래가격을 이 사건 1주식의 인수의 경우에 있어서도 일반적이고 정상적인 거래에 의하여 형성된 객관적 교환가치인 시가라고 봄이 상당하고"
  상급심이 수긍함: [s12] "원심의 위와 같은 사실인정과 판단은 정당하고" -/
  a3 : ∀ c ∈ w.comparables, c.unrelated = true ∧ w.comparableFit c

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  obtain ⟨c, hc, _, hlt⟩ := hf.f8
  refine ⟨ha.a2, ?_, ha.a1⟩
  simp only [TypeMet, hf.f3]
  refine ⟨⟨c.amount, .comparable c ⟨hc, (ha.a3 c hc).1, (ha.a3 c hc).2⟩, by rw [hf.f4]; omega⟩, Or.inl ?_⟩
  simp [OldLaw, hf.f1, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .newShare
    price := 5000
    fyStart := 19970401
    actDate := 19970630
    qty := 700000
    tiesFromTaxpayer := [.officerOrEmployee]
    asset := .listedShare
    listedClose := some 3000
    comparables := [{ amount := 3000 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨?_, ?_⟩ <;> constructor <;> first | rfl | trivial | decide | (simp [model, World.base]; done) | exact Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩ | (simp [model, World.base, Benefit, ComparableOk]; done)

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008두8994-2 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s17] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: forfeiter_benefit, negative_value_rise, new_share
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 법인세법 시행령(2006. 2. 9. 대통령령 제19328호로 개정되기 전의 것) 제88조 제1항 제8호 (나)목" -/
  f2 : w.decreeBefore = some 19328
  /-- [s16] 원문: "유상증자 시 발생한 실권주 876,878주를 1주당 5,000원에 인수" -/
  f3 : w.form = .newShare
  /-- [s16] 원문: "원고는 1999. 12. 1." -/
  f4 : w.actDate = 19991201
  /-- [s16] 원문: "1주당 5,000원에 인수" -/
  f5 : w.price = 5000
  /-- [s16] 원문: "실권주 876,878주" -/
  f6 : w.qty = 876878
  /-- [제1심 서울행정법원 2007-09-19 선고 2007구합13418 · b29] 원문: "2003. 4. 1. ~ 2004. 3. 31. 사업연도 법인세 중 1,108,145,350원을 감액하여 달라는 경정청구"
  상급심에서 파기·배척되지 않음: 원심(a15)이 제1심 이유 1.항·2.항을 그대로 인용했고, 이 부분은 제1심의 다툼 없는 사실·처분 경위다(원심 청구취지 a9도 같은 사업연도를 적었다). 피고의 상고이유는 이익 분여 요건의 법리만 다투었고(s17) 대법원은 상고를 기각했다. -/
  f7 : w.fyStart = 20030401
  /-- [s16] 원문: "그 주식의 1주당 평가액이 유상증자 전에는 (-) 14,128원, 유상증자 후에는 (-) 12,813원이었던 사실" -/
  f8 : w.unitValueBefore = some (-14128) ∧ w.unitValueAfter = some (-12813)

theorem holding (w : World) (hf : Findings w) : ¬ Denied w := by
  apply not_denied_of_not_type
  intro ht
  simp only [TypeMet, hf.f3] at ht
  rcases ht.2 with ho | ⟨_, _, hn⟩
  · simp [OldLaw, hf.f1, hf.f7] at ho
  · exact hn ⟨_, _, hf.f8.1, hf.f8.2, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 19328
    form := .newShare
    actDate := 19991201
    price := 5000
    qty := 876878
    fyStart := 20030401
    unitValueBefore := some (-14128)
    unitValueAfter := some (-12813) }

theorem consistent : Findings model := by
  constructor <;> first | rfl | trivial | decide | (simp [model, World.base]; done) | exact Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩ | (simp [model, World.base, Benefit, ComparableOk]; done)

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2008Du8994
