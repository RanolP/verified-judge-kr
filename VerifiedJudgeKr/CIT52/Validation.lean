import VerifiedJudgeKr.CIT52.Statute

/-!
# 검증용 판례 (2015년 이후 선고)

보정을 마친 `calibrated` 규칙을 고치지 않고 적용한다. 이 판례들은 보정에 쓰지 않았다.
규칙이 판례 결론을 재현하면 `_pass`, 재현하지 못하면 그 불일치를 `_fail` theorem으로 남긴다.
-/

namespace VJK.CIT52
namespace Validation

open Verdict

/-- 2013두6206-1 (선고 20150910). 신주 고가인수는 제1호·제9호로 부인할 수 없음(2012두23488 법리 반복). -/
def «2013두6206-1» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 19328 },
    fyStart := some 20000101, actDate := some 19990812,
    kind := .newShareOverpriced, price := .deviates, benefitToRelated := false }

/-- 2013두6206-2 (선고 20150910). 신주 인수대금으로 채무를 갚게 해 보증인의 보증채무를 해소한 일련의 행위는 제9호 이익분여. -/
def «2013두6206-2» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 19328 },
    fyStart := some 20000101, actDate := some 19990812,
    kind := .otherBenefit }

/-- 2014두335-2 (선고 20151126). 콜옵션 포기(제7호의2). 모델에 파생상품 유형이 없어 제9호로 적음. 국제거래여도 부인 대상. -/
def «2014두335-2» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 20720 },
    fyStart := some 20070101, actDate := some 20070914,
    kind := .otherBenefit }

/-- 2014두14228-1 (선고 20170203). 분여이익 산정 시가(순손익가치 평가) 증명 실패. -/
def «2014두14228-1» : Facts :=
  { citation := { lawBefore := some 7908, decreeBefore := some 18174 },
    fyStart := some 20030101, actDate := some 20030703,
    kind := .capitalTxn, price := .notProven }

/-- 2014두43301-1 (선고 20170829). 사택 무상 제공을 금전 대여(인정이자)로 볼 수 없음. 금전 무상대여 사실 증명 없음으로 적음. -/
def «2014두43301-1» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 22577 },
    fyStart := some 20060101, actDate := some 20051026,
    kind := .underpricedLending, price := .notProven }

/-- 2017두56827-1 (선고 20171228). 2014두43301과 같은 원고·같은 쟁점(사업연도만 다름). -/
def «2017두56827-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 25194 },
    fyStart := some 20110101, actDate := some 20051026,
    kind := .underpricedLending, price := .notProven }

/-- 2017두63887-1 (선고 20180315). 지자체 기부를 우회 자금지원으로 묶어 볼 수 없음. -/
def «2017두63887-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 20120101, actDate := some 20120814,
    kind := .otherBenefit, rationality := .present "공익 목적 법정기부금" }

/-- 2015두39842-1 (선고 20180720). 연 16% 약정이 비정상이라 보기 어렵고 13.41% 시가 증명 부족. -/
def «2015두39842-1» : Facts :=
  { citation := { lawBefore := some 11128, decreeBefore := some 26981 },
    fyStart := some 20090101, actDate := some 20050520,
    kind := .overpricedBorrowing, price := .notProven, rationality := .present "민간투자사업 후순위차입 이율의 상관행" }

/-- 2015두45298-1 (선고 20180720). 연 13.9%가 비정상 아님, 11.27% 시가 전제 위법. -/
def «2015두45298-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := some 20040115,
    kind := .overpricedBorrowing, price := .notProven, rationality := .present "후순위차입 이율의 상관행" }

/-- 2016두32848-1 (선고 20180724). 연 20%가 비정상 아님, 13.15% 시가 전제 위법. -/
def «2016두32848-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := none,
    kind := .overpricedBorrowing, price := .notProven, rationality := .present "후순위차입 이율의 상관행" }

/-- 2016두40375-1 (선고 20180726). 연 20%가 비정상 아님, 13.21% 시가 증명 부족. -/
def «2016두40375-1» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 22951 },
    fyStart := some 20080101, actDate := some 20081128,
    kind := .overpricedBorrowing, price := .notProven, rationality := .present "후순위차입 이율의 상관행" }

/-- 2015두56458-1 (선고 20180830). 연 20%가 비정상 아님, 11.35% 시가 전제 위법. -/
def «2015두56458-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := none,
    kind := .overpricedBorrowing, price := .notProven, rationality := .present "후순위차입 이율의 상관행" }

/-- 2016두39573-1 (선고 20181025). 장기 차입은 이자 지급 당시 기준. 2009~2012년 13.06%가 시가 당좌대출이자율 8.5%보다 높음(금액은 bp). -/
def «2016두39573-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 20090101, actDate := none,
    kind := .overpricedBorrowing, price := .amounts 850 1306 }

/-- 2017두47519-1 (선고 20181228). 주식양수도가 경제적 합리성 없는 비정상 거래라 보기 어려움. -/
def «2017두47519-1» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 22035 },
    fyStart := some 20090101, actDate := some 20090603,
    kind := .underpricedTransfer, price := .deviates, rationality := .present "주식양수도계약의 경제적 합리성" }

/-- 2016두54213-1 (선고 20190530). 주식·경영권 일괄 매도 대금을 주식 수로 나눠 경영권 프리미엄을 특수관계 이사들에게 분여. -/
def «2016두54213-1» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 22184 },
    fyStart := none, actDate := none,
    kind := .otherBenefit }

/-- 2017두44084-1 (선고 20200820). 경제적 합리성 없는 수익 없는 자산 매입(부인 금액 산정 방식은 별도 쟁점). -/
def «2017두44084-1» : Facts :=
  { citation := { lawBefore := some 11128, decreeBefore := some 23589 },
    fyStart := none, actDate := some 20050719,
    kind := .unprofitableAsset }

/-- 2017두35165-1 (선고 20201210). 대표이사 대신 주식 매수가 비정상 거래라 보기 어려움. -/
def «2017두35165-1» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 22951 },
    fyStart := some 20130101, actDate := some 20101123,
    kind := .otherBenefit, rationality := .present "거래 당시 회사의 미래가치" }

/-- 2017두66244-2 (선고 20210930). 합병신주 과소배정 이익은 부인 대상(주주의 법인 자산 지분은 주주 소유 아님). -/
def «2017두66244-2» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 22184 },
    fyStart := some 20100101, actDate := some 20100427,
    kind := .capitalTxn }

/-- 2017두66244-3 (선고 20210930). 불공정 합병비율로 특수관계 주주에 이익 분여(제8호 가목). -/
def «2017두66244-3» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 22184 },
    fyStart := some 20100101, actDate := some 20100427,
    kind := .capitalTxn }

/-- 2017두36045-1 (선고 20220127). 원고가 건설비 채권을 보유하지 않아 인정이자 불가. -/
def «2017두36045-1» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 20619 },
    fyStart := some 20070101, actDate := some 20011030,
    kind := .delayedCollection, price := .deviates, claimHeld := false }

/-- 2018두59182-1 (선고 20221229). 분여한 손실과 분여받은 이익을 통산해 실질 분여이익을 가린 뒤 한쪽만 적용해야 함. 심리미진 파기환송. -/
def «2018두59182-1» : Facts :=
  { citation := { lawBefore := some 16008, decreeBefore := some 29529 },
    fyStart := some 20130101, actDate := some 20131128,
    kind := .capitalTxn }

/-- 2018두33005-1 (선고 20230518). 상표권 사용료 미수취. 감정가 15억여 원을 시가로 봄. -/
def «2018두33005-1» : Facts :=
  { citation := { lawBefore := some 11128, decreeBefore := some 23589 },
    fyStart := some 20070101, actDate := none,
    kind := .underpricedLending, price := .amounts 1583739000 0, actBefore := some 20090101 }

/-- 2022두31570-4 (선고 20230518). 상표권 사용료 미수취. 72억여 원이 시가. -/
def «2022두31570-4» : Facts :=
  { citation := { lawBefore := some 16008, decreeBefore := some 26981 },
    fyStart := some 20100101, actDate := none,
    kind := .underpricedLending, price := .amounts 7247131508 0, actBefore := some 20120101 }

/-- 2019두38472-1 (선고 20230601). 장외거래라 상증법 평가액이 시가. 저가양도. -/
def «2019두38472-1» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 22577 },
    fyStart := some 20100101, actDate := some 20101026,
    kind := .underpricedTransfer, price := .amounts 37285 33531 1500000 }

/-- 2019두38472-2 (선고 20230601). 특수관계자에 시가보다 낮게 양도한 것은 경제적 합리성 결여. -/
def «2019두38472-2» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 22577 },
    fyStart := some 20100101, actDate := some 20101026,
    kind := .underpricedTransfer, price := .amounts 37285 33531 1500000 }

/-- 2021두30679-1 (선고 20230601). 제1상표 사용료 미수취는 비정상 거래 아님. -/
def «2021두30679-1» : Facts :=
  { citation := { lawBefore := some 16008, decreeBefore := some 24357 },
    fyStart := some 20080101, actDate := none,
    kind := .underpricedLending, price := .deviates, rationality := .present "상표 사용료 미수취의 경제적 합리성" }

/-- 2021두30679-2 (선고 20230601). 경영관리수수료에 상표 사용료가 포함됨. -/
def «2021두30679-2» : Facts :=
  { citation := { lawBefore := some 16008, decreeBefore := some 24357 },
    fyStart := some 20080101, actDate := none,
    kind := .underpricedLending, price := .withinMarket }

/-- 판례 결론(대법원이 내린 부당행위계산 부인 여부). -/
def expected : List (String × Facts × Verdict) := [
  ("2013두6206-1", «2013두6206-1», noDeny),
  ("2013두6206-2", «2013두6206-2», deny),
  ("2014두335-2", «2014두335-2», deny),
  ("2014두14228-1", «2014두14228-1», noDeny),
  ("2014두43301-1", «2014두43301-1», noDeny),
  ("2017두56827-1", «2017두56827-1», noDeny),
  ("2017두63887-1", «2017두63887-1», noDeny),
  ("2015두39842-1", «2015두39842-1», noDeny),
  ("2015두45298-1", «2015두45298-1», noDeny),
  ("2016두32848-1", «2016두32848-1», noDeny),
  ("2016두40375-1", «2016두40375-1», noDeny),
  ("2015두56458-1", «2015두56458-1», noDeny),
  ("2016두39573-1", «2016두39573-1», deny),
  ("2017두47519-1", «2017두47519-1», noDeny),
  ("2016두54213-1", «2016두54213-1», deny),
  ("2017두44084-1", «2017두44084-1», deny),
  ("2017두35165-1", «2017두35165-1», noDeny),
  ("2017두66244-2", «2017두66244-2», deny),
  ("2017두66244-3", «2017두66244-3», deny),
  ("2017두36045-1", «2017두36045-1», noDeny),
  ("2018두59182-1", «2018두59182-1», undetermined),
  ("2018두33005-1", «2018두33005-1», deny),
  ("2022두31570-4", «2022두31570-4», deny),
  ("2019두38472-1", «2019두38472-1», deny),
  ("2019두38472-2", «2019두38472-2», deny),
  ("2021두30679-1", «2021두30679-1», noDeny),
  ("2021두30679-2", «2021두30679-2», noDeny)
]

theorem «2013두6206-1_pass» : calibrated «2013두6206-1» = noDeny := by decide
theorem «2013두6206-2_pass» : calibrated «2013두6206-2» = deny := by decide
theorem «2014두335-2_pass» : calibrated «2014두335-2» = deny := by decide
theorem «2014두14228-1_pass» : calibrated «2014두14228-1» = noDeny := by decide
theorem «2014두43301-1_pass» : calibrated «2014두43301-1» = noDeny := by decide
theorem «2017두56827-1_pass» : calibrated «2017두56827-1» = noDeny := by decide
theorem «2017두63887-1_pass» : calibrated «2017두63887-1» = noDeny := by decide
theorem «2015두39842-1_pass» : calibrated «2015두39842-1» = noDeny := by decide
theorem «2015두45298-1_pass» : calibrated «2015두45298-1» = noDeny := by decide
theorem «2016두32848-1_pass» : calibrated «2016두32848-1» = noDeny := by decide
theorem «2016두40375-1_pass» : calibrated «2016두40375-1» = noDeny := by decide
theorem «2015두56458-1_pass» : calibrated «2015두56458-1» = noDeny := by decide
theorem «2016두39573-1_pass» : calibrated «2016두39573-1» = deny := by decide
theorem «2017두47519-1_pass» : calibrated «2017두47519-1» = noDeny := by decide
theorem «2016두54213-1_pass» : calibrated «2016두54213-1» = deny := by decide
theorem «2017두44084-1_pass» : calibrated «2017두44084-1» = deny := by decide
theorem «2017두35165-1_pass» : calibrated «2017두35165-1» = noDeny := by decide
theorem «2017두66244-2_pass» : calibrated «2017두66244-2» = deny := by decide
theorem «2017두66244-3_pass» : calibrated «2017두66244-3» = deny := by decide
theorem «2017두36045-1_pass» : calibrated «2017두36045-1» = noDeny := by decide
theorem «2018두59182-1_fail» : calibrated «2018두59182-1» ≠ undetermined := by decide
theorem «2018두33005-1_pass» : calibrated «2018두33005-1» = deny := by decide
theorem «2022두31570-4_pass» : calibrated «2022두31570-4» = deny := by decide
theorem «2019두38472-1_pass» : calibrated «2019두38472-1» = deny := by decide
theorem «2019두38472-2_pass» : calibrated «2019두38472-2» = deny := by decide
theorem «2021두30679-1_pass» : calibrated «2021두30679-1» = noDeny := by decide
theorem «2021두30679-2_pass» : calibrated «2021두30679-2» = noDeny := by decide

end Validation
end VJK.CIT52
