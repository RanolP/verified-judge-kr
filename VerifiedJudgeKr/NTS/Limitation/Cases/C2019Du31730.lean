import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2019-09-09 선고 2019두31730 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-09-09_2019두31730.md` (sha256 `88f6cdb10222224d…`).
문장 대장: `docs/nts26/ledger/2019두31730.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2019Du31730

namespace I1

/-!
## 쟁점 2019두31730-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s37] 원문: "이 사건 처분 중 매입거래에 관한 2009년 제1기 내지 2010년 제2기 부가가치세 부과처분(가산세 포함)은 구 국세기본법 제26조의2 제1항 제3호에 따른 5년의 부과제척기간이 도과하였고"

**미증명** (no_facts): 2009년 제1기 부가가치세의 확정신고기한(기산일의 재료)을 날짜로 말하는 구절이 없고, 법원도 기산일을 날짜로 밝히지 않았다. 원고가 그 과세기간의 신고서를 법정신고기한까지 냈다는 구절도 없다(매출 신고 누락, '부가가치세 신고 당시'라는 표현만 있다). 그래서 StartsOn과 5년 기간(Period.base의 무신고 아님)을 끌어낼 수 없다. 부정행위 장기 기간의 요건이 없다는 점(¬ Long w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "2009년 제1기부터 2014년 제2기까지 부가가치세 합계 2,375,696,870원(가산세 포함)을 경정·고지하였다" -/
  f1 : w.tax = .vat
  /-- [s37] 원문: "매입거래에 관한 2009년 제1기 내지 2010년 제2기 부가가치세 부과처분(가산세 포함)" -/
  f2 : w.levy = .principal
  /-- [s18] 원문: "원고에게 2009년 제1기부터 2014년 제2기까지 부가가치세" -/
  f3 : w.liable = .taxpayer
  /-- [s18] 원문: "피고는 2016. 5. 9. 원고에게" -/
  f4 : w.assessed = 20160509
  /-- [s36] 원문: "사실과 다른 이 사건 세금계산서에 의하여 매입세액을 공제받은 행위" -/
  f5 : w.falseInvoiceCredit = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.disposedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "원고에게 사실과 다른 이 사건 세금계산서로 매입세액을 공제받는 것이 결과적으로 국가의 조세수입 감소를 가져오게 될 것이라는 점에 대한 인식이 있었다고 보기는 어렵다" -/
  a1 : ¬ w.awareRevenueLoss
  /-- [s36] 원문: "‘사기나 그 밖의 부정한 행위’ 또는 ‘부정행위’로 볼 수 없다" -/
  a2 : ¬ w.fraudAct

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Long w := by
  exact fun h => h.elim (not_fraudEvasion_of_unaware w hf.f1 hf.f5 ha.a1) (not_disposedLong_of_none w hf.f6)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .vat
    assessed := 20160509
    falseInvoiceCredit := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2019두31730-2 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s37] 원문: "이 사건 처분 중 매입거래에 관한 2009년 제1기 내지 2010년 제2기 부가가치세 부과처분(가산세 포함)은 구 국세기본법 제26조의2 제1항 제3호에 따른 5년의 부과제척기간이 도과하였고"

**미증명** (no_facts): 2010년 제2기 부가가치세의 확정신고기한(기산일의 재료)을 날짜로 말하는 구절이 없고, 법원도 기산일을 날짜로 밝히지 않았다. 원고가 그 과세기간의 신고서를 법정신고기한까지 냈다는 구절도 없다(매출 신고 누락, '부가가치세 신고 당시'라는 표현만 있다). 그래서 StartsOn과 5년 기간(Period.base의 무신고 아님)을 끌어낼 수 없다. 부정행위 장기 기간의 요건이 없다는 점(¬ Long w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "2009년 제1기부터 2014년 제2기까지 부가가치세 합계 2,375,696,870원(가산세 포함)을 경정·고지하였다" -/
  f1 : w.tax = .vat
  /-- [s37] 원문: "매입거래에 관한 2009년 제1기 내지 2010년 제2기 부가가치세 부과처분(가산세 포함)" -/
  f2 : w.levy = .principal
  /-- [s18] 원문: "원고에게 2009년 제1기부터 2014년 제2기까지 부가가치세" -/
  f3 : w.liable = .taxpayer
  /-- [s18] 원문: "피고는 2016. 5. 9. 원고에게" -/
  f4 : w.assessed = 20160509
  /-- [s36] 원문: "사실과 다른 이 사건 세금계산서에 의하여 매입세액을 공제받은 행위" -/
  f5 : w.falseInvoiceCredit = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.disposedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "원고에게 사실과 다른 이 사건 세금계산서로 매입세액을 공제받는 것이 결과적으로 국가의 조세수입 감소를 가져오게 될 것이라는 점에 대한 인식이 있었다고 보기는 어렵다" -/
  a1 : ¬ w.awareRevenueLoss
  /-- [s36] 원문: "‘사기나 그 밖의 부정한 행위’ 또는 ‘부정행위’로 볼 수 없다" -/
  a2 : ¬ w.fraudAct

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Long w := by
  exact fun h => h.elim (not_fraudEvasion_of_unaware w hf.f1 hf.f5 ha.a1) (not_disposedLong_of_none w hf.f6)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .vat
    assessed := 20160509
    falseInvoiceCredit := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2019두31730-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s48] 원문: "필요한 심리를 다하지 아니하거나 판단을 누락하여 판결 결과에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 법원은 배우자 명의 계좌를 이용한 매출 신고 누락행위가 부정행위에 해당하는지(다른 은닉행위, 적극적 은닉의도)를 원심이 심리·판단하지 않았다는 이유로 파기환송했다. 부정행위 여부(w.fraudAct)와 그에 따른 기간(5년 또는 10년), 기간 도과 여부를 정하지 않았다. 신고기한 날짜도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "2009년 제1기부터 2014년 제2기까지 부가가치세 합계 2,375,696,870원(가산세 포함)을 경정·고지하였다" -/
  f1 : w.tax = .vat
  /-- [s47] 원문: "매출 신고 누락액에 관한 2009년 제1기 내지 2010년 제2기 부가가치세 부과처분" -/
  f2 : w.levy = .principal
  /-- [s18] 원문: "원고에게 2009년 제1기부터 2014년 제2기까지 부가가치세" -/
  f3 : w.liable = .taxpayer
  /-- [s18] 원문: "피고는 2016. 5. 9. 원고에게" -/
  f4 : w.assessed = 20160509
  /-- [s47] 원문: "매출 신고 누락액에 관한 2009년 제1기 내지 2010년 제2기 부가가치세 부과처분" -/
  f5 : w.falseInvoiceCredit = false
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
    assessed := 20160509 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Limitation.Cases.C2019Du31730
