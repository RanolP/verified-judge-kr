import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2022-05-26 선고 2022두32825 (법인세및부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-05-26_2022두32825.md` (sha256 `fcdc01a1fca60fd5…`).
문장 대장: `docs/nts26/ledger/2022두32825.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2022Du32825

namespace I1

/-!
## 쟁점 2022두32825-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s23] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): 2006 사업연도 법인세의 신고기한(사업연도 종료일, 기산일의 재료)을 날짜로 말하는 구절이 없고, 법원도 기산일을 밝히지 않았다. 또 법원은 부정행위에 해당한다는 판단(w.fraudAct)만 했고, 그 부정행위로 법인세를 포탈했다(w.evaded)고 말하는 구절은 따로 없다('법인세를 허위로 신고한 사실'만 있다). 그래서 StartsOn과 Period.fraud를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2017. 1. 2. 2006 사업연도 법인세(가산세 포함, 이하 같다)와" -/
  f1 : w.tax = .corporate
  /-- [s10] 원문: "2017. 1. 2. 2006 사업연도 법인세(가산세 포함, 이하 같다)와" -/
  f2 : w.levy = .principal
  /-- [s10] 원문: "원고에 대하여" -/
  f3 : w.liable = .taxpayer
  /-- [s10] 원문: "2017. 1. 2. 2006 사업연도 법인세(가산세 포함, 이하 같다)와" -/
  f4 : w.assessed = 20170102
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.disposedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "원고의 위와 같은 행위는 구 국세기본법 제26조의2 제1항 제1호의 ‘사기 기타 부정한 행위’에 해당한다고 보아야 한다" -/
  a1 : w.fraudAct

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .corporate
    assessed := 20170102
    fraudAct := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022두32825-2 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s23] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): 2007 사업연도 법인세의 신고기한(사업연도 종료일, 기산일의 재료)을 날짜로 말하는 구절이 없고, 법원도 기산일을 밝히지 않았다. 또 법원은 부정행위에 해당한다는 판단(w.fraudAct)만 했고, 그 부정행위로 법인세를 포탈했다(w.evaded)고 말하는 구절은 따로 없다('법인세를 허위로 신고한 사실'만 있다). 그래서 StartsOn과 Period.fraud를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2018. 2. 12. 2007 사업연도 법인세를 경정·고지하였다" -/
  f1 : w.tax = .corporate
  /-- [s10] 원문: "2018. 2. 12. 2007 사업연도 법인세를 경정·고지하였다" -/
  f2 : w.levy = .principal
  /-- [s10] 원문: "원고에 대하여" -/
  f3 : w.liable = .taxpayer
  /-- [s10] 원문: "2018. 2. 12. 2007 사업연도 법인세를 경정·고지하였다" -/
  f4 : w.assessed = 20180212
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.disposedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "원고의 위와 같은 행위는 구 국세기본법 제26조의2 제1항 제1호의 ‘사기 기타 부정한 행위’에 해당한다고 보아야 한다" -/
  a1 : w.fraudAct

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .corporate
    assessed := 20180212
    fraudAct := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2022두32825-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s29] 원문: "국세 부과제척기간 적용에 대한 법리를 오해하여 필요한 심리를 다하지 않음으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 법원은 세금계산서 발급자(가드피아)가 부가가치세 납부의무를 면탈했는지, 원고에게 그에 대한 인식이 있었는지(w.awareRevenueLoss)를 원심이 심리하지 않았다는 이유로 파기환송했다. 10년 기간이 적용되는지, 처분이 기간 안인지를 정하지 않았다. 신고기한 날짜도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2017. 1. 2. 2006 사업연도 법인세(가산세 포함, 이하 같다)와 2006년 제2기분 부가가치세를" -/
  f1 : w.tax = .vat
  /-- [s10] 원문: "2017. 1. 2. 2006 사업연도 법인세(가산세 포함, 이하 같다)와 2006년 제2기분 부가가치세를" -/
  f2 : w.levy = .principal
  /-- [s10] 원문: "원고에 대하여" -/
  f3 : w.liable = .taxpayer
  /-- [s10] 원문: "2017. 1. 2. 2006 사업연도 법인세(가산세 포함, 이하 같다)와 2006년 제2기분 부가가치세를" -/
  f4 : w.assessed = 20170102
  /-- [s27] 원문: "원고가 가드피아로부터 사실과 다른 세금계산서를 교부받아 매입세액을 공제 또는 환급받았더라도" -/
  f5 : w.falseInvoiceCredit = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.disposedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.startShift = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .vat
    assessed := 20170102
    falseInvoiceCredit := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Limitation.Cases.C2022Du32825
