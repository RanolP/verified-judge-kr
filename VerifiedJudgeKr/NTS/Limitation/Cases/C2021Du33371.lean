import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2021-12-30 선고 2021두33371 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-12-30_2021두33371.md` (sha256 `64719a0857d7c1a3…`).
문장 대장: `docs/nts26/ledger/2021두33371.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2021Du33371

namespace I1

/-!
## 쟁점 2021두33371-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s19] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): 2008년 제1기 부가가치세의 확정신고기한(기산일의 재료)을 날짜로 말하는 구절이 없고, 법원도 기산일을 밝히지 않았다. 원고가 법정신고기한까지 신고서를 냈다는 구절도 없다. 그래서 StartsOn과 5년 기간(Period.base의 무신고 아님)을 끌어낼 수 없다. 부정행위 장기 기간의 요건이 없다는 점(¬ Long w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2018. 7. 16. 2008년 제1기 부가가치세(가산세 포함, 이하 같다)를" -/
  f1 : w.tax = .vat
  /-- [s10] 원문: "2018. 7. 16. 2008년 제1기 부가가치세(가산세 포함, 이하 같다)를" -/
  f2 : w.levy = .principal
  /-- [s10] 원문: "원고에게 2018. 7. 16." -/
  f3 : w.liable = .taxpayer
  /-- [s10] 원문: "2018. 7. 16. 2008년 제1기 부가가치세(가산세 포함, 이하 같다)를" -/
  f4 : w.assessed = 20180716
  /-- [s18] 원문: "원고가 거래회사들로부터 수취한 매입세금계산서에 따라 매입세액의 공제 등을 받으면서" -/
  f5 : w.falseInvoiceCredit = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.disposedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "그것이 국가의 조세수입 감소를 가져오게 될 것이라는 점을 인식하였다고 보기는 어렵다고 보고" -/
  a1 : ¬ w.awareRevenueLoss

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Long w := by
  exact fun h => h.elim (not_fraudEvasion_of_unaware w hf.f1 hf.f5 ha.a1) (not_disposedLong_of_none w hf.f6)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .vat
    assessed := 20180716
    falseInvoiceCredit := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021두33371-2 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s19] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): 2008년 제2기 내지 2013년 제1기 부가가치세의 확정신고기한(기산일의 재료)을 날짜로 말하는 구절이 없고, 법원도 기산일을 밝히지 않았다. 원고가 법정신고기한까지 신고서를 냈다는 구절도 없다. 그래서 StartsOn과 5년 기간(Period.base의 무신고 아님)을 끌어낼 수 없다. 부정행위 장기 기간의 요건이 없다는 점(¬ Long w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2018. 10. 1. 2008년 제2기 내지 2013년 제1기 각 부가가치세" -/
  f1 : w.tax = .vat
  /-- [s10] 원문: "2018. 10. 1. 2008년 제2기 내지 2013년 제1기 각 부가가치세" -/
  f2 : w.levy = .principal
  /-- [s10] 원문: "원고에게 2018. 7. 16." -/
  f3 : w.liable = .taxpayer
  /-- [s10] 원문: "2018. 10. 1. 2008년 제2기 내지 2013년 제1기 각 부가가치세" -/
  f4 : w.assessed = 20181001
  /-- [s18] 원문: "원고가 거래회사들로부터 수취한 매입세금계산서에 따라 매입세액의 공제 등을 받으면서" -/
  f5 : w.falseInvoiceCredit = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.disposedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "그것이 국가의 조세수입 감소를 가져오게 될 것이라는 점을 인식하였다고 보기는 어렵다고 보고" -/
  a1 : ¬ w.awareRevenueLoss

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Long w := by
  exact fun h => h.elim (not_fraudEvasion_of_unaware w hf.f1 hf.f5 ha.a1) (not_disposedLong_of_none w hf.f6)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .vat
    assessed := 20181001
    falseInvoiceCredit := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2021두33371-3 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s29] 원문: "2009 사업연도 내지 2012 사업연도 각 법인세 부과처분도 부과제척기간 내에 이루어진 것으로서 적법하다고 봄이 타당하다"

**미증명** (no_facts): 2009 사업연도 법인세의 신고기한(사업연도 종료일, 기산일의 재료)을 날짜로 말하는 구절이 없고, 법원도 기산일을 밝히지 않았다. 또 법원은 부정행위에 해당한다는 판단(w.fraudAct)에서 곧바로 10년 기간을 적용했고, 그 부정행위로 법인세를 포탈했다(w.evaded)고 말하는 구절은 따로 없다('법인세를 허위로 신고한 사실'만 있다). 그래서 StartsOn과 Period.fraud를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2009 사업연도 내지 2013 사업연도 각 법인세를 부과하였다" -/
  f1 : w.tax = .corporate
  /-- [s10] 원문: "2009 사업연도 내지 2013 사업연도 각 법인세를 부과하였다" -/
  f2 : w.levy = .principal
  /-- [s10] 원문: "원고에게 2018. 7. 16." -/
  f3 : w.liable = .taxpayer
  /-- [s10] 원문: "2018. 10. 1. 2008년 제2기 내지 2013년 제1기 각 부가가치세 및 2009 사업연도 내지 2013 사업연도 각 법인세를 부과하였다" -/
  f4 : w.assessed = 20181001
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.disposedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "원고의 위와 같은 행위는 구 국세기본법 제26조의2 제1항 제1호의 ‘사기나 그 밖의 부정한 행위’에 해당한다고 보아야 한다" -/
  a1 : w.fraudAct

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .corporate
    assessed := 20181001
    fraudAct := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2021두33371-4 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s29] 원문: "2009 사업연도 내지 2012 사업연도 각 법인세 부과처분도 부과제척기간 내에 이루어진 것으로서 적법하다고 봄이 타당하다"

**미증명** (no_facts): 2012 사업연도 법인세의 신고기한(사업연도 종료일, 기산일의 재료)을 날짜로 말하는 구절이 없고, 법원도 기산일을 밝히지 않았다. 또 법원은 부정행위에 해당한다는 판단(w.fraudAct)에서 곧바로 10년 기간을 적용했고, 그 부정행위로 법인세를 포탈했다(w.evaded)고 말하는 구절은 따로 없다('법인세를 허위로 신고한 사실'만 있다). 그래서 StartsOn과 Period.fraud를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2009 사업연도 내지 2013 사업연도 각 법인세를 부과하였다" -/
  f1 : w.tax = .corporate
  /-- [s10] 원문: "2009 사업연도 내지 2013 사업연도 각 법인세를 부과하였다" -/
  f2 : w.levy = .principal
  /-- [s10] 원문: "원고에게 2018. 7. 16." -/
  f3 : w.liable = .taxpayer
  /-- [s10] 원문: "2018. 10. 1. 2008년 제2기 내지 2013년 제1기 각 부가가치세 및 2009 사업연도 내지 2013 사업연도 각 법인세를 부과하였다" -/
  f4 : w.assessed = 20181001
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.disposedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "원고의 위와 같은 행위는 구 국세기본법 제26조의2 제1항 제1호의 ‘사기나 그 밖의 부정한 행위’에 해당한다고 보아야 한다" -/
  a1 : w.fraudAct

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .corporate
    assessed := 20181001
    fraudAct := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2021두33371-5 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s13] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): 2013 사업연도 법인세의 신고기한(사업연도 종료일, 기산일의 재료)을 날짜로 말하는 구절이 없고, 법원도 기산일을 밝히지 않았다. 원심이 '부과제척기간 내에 이루어진' 처분이라고 한 것(s12)은 결론 자체여서 전제로 받을 수 없다. 그래서 StartsOn을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2009 사업연도 내지 2013 사업연도 각 법인세를 부과하였다" -/
  f1 : w.tax = .corporate
  /-- [s10] 원문: "2009 사업연도 내지 2013 사업연도 각 법인세를 부과하였다" -/
  f2 : w.levy = .principal
  /-- [s10] 원문: "원고에게 2018. 7. 16." -/
  f3 : w.liable = .taxpayer
  /-- [s10] 원문: "2018. 10. 1. 2008년 제2기 내지 2013년 제1기 각 부가가치세 및 2009 사업연도 내지 2013 사업연도 각 법인세를 부과하였다" -/
  f4 : w.assessed = 20181001
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.disposedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "원고의 위와 같은 행위는 구 국세기본법 제26조의2 제1항 제1호의 ‘사기나 그 밖의 부정한 행위’에 해당한다고 보아야 한다" -/
  a1 : w.fraudAct

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .corporate
    assessed := 20181001
    fraudAct := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

end VJK.NTS.Limitation.Cases.C2021Du33371
