import VerifiedJudgeKr.CIT52.Full

/-!
# 제87조·제89조: 검증용 판례 (2015년 이후 선고)

`scripts/cit52_full_validation.tsv`와 `scripts/cit52_validation.tsv`에서 `scripts/cit52_full_cases.py`가 생성했다. 직접 고치지 않는다.

* `_rel_*`: 특수관계 판단(`RP.literal`, `RP.calibrated`)이 판례의 판단과 같은가.
* `_price_*`: 시가 사실인정(`MP.literal`, `MP.calibrated`)이 판례의 인정과 같은가.
* `_literal`, `_calibrated`: 제87조·제89조 판단을 제52조 규칙에 넣은 결론이 판례 결론과 같은가.
* 재현하지 못한 것은 `_fails`로 끝나고 `≠`를 증명한다.
-/

namespace VJK.CIT52.Full
namespace Validation

/-- 2013두6206-1 (선고 20150910). 원고가 신주 발행법인의 주주. 판결은 특수관계자로 전제(결론은 제8호 나목 법리로 불부인). -/
def «2013두6206-1» : Facts :=
  { base := { citation := { lawBefore := some 10423, decreeBefore := some 19328 }, fyStart := some 20000101, actDate := some 19990812, kind := .newShareOverpriced, price := .deviates, benefitToRelated := false },
    rp := some { citation := { lawBefore := some 10423, decreeBefore := some 19328 }, fyStart := some 20000101, actDate := some 19990812, fromCounterparty := [.shareholder {}] } }

/-- 2014두335-2 (선고 20151126). 상대방 PGC가 원고 주식 전부를 보유. -/
def «2014두335-2» : Facts :=
  { base := { citation := { lawBefore := some 10423, decreeBefore := some 20720 }, fyStart := some 20070101, actDate := some 20070914, kind := .otherBenefit },
    rp := some { citation := { lawBefore := some 10423, decreeBefore := some 20720 }, fyStart := some 20070101, actDate := some 20070914, fromTaxpayer := [.shareholder { permille := some 1000 }] } }

/-- 2017두36045-1 (선고 20220127). 국가가 원고에 100% 출자. -/
def «2017두36045-1» : Facts :=
  { base := { citation := { lawBefore := some 10423, decreeBefore := some 20619 }, fyStart := some 20070101, actDate := some 20011030, kind := .delayedCollection, price := .deviates, claimHeld := false },
    rp := some { citation := { lawBefore := some 10423, decreeBefore := some 20619 }, fyStart := some 20070101, actDate := some 20011030, fromTaxpayer := [.shareholder { permille := some 1000 }] } }

/-- 2018두33005-1 (선고 20230518). 상대방은 원고의 자회사. 상표권 사용료 시가가 불분명해 감정가액을 시가로 봄. -/
def «2018두33005-1» : Facts :=
  { base := { citation := { lawBefore := some 11128, decreeBefore := some 23589 }, fyStart := some 20070101, actDate := none, kind := .underpricedLending, price := .amounts 1583739000 0, actBefore := some 20090101 },
    rp := some { citation := { lawBefore := some 11128, decreeBefore := some 23589 }, fyStart := some 20070101, actDate := none, fromCounterparty := [.shareholder { tiedToController := true }] },
    mp := some { citation := { lawBefore := some 11128, decreeBefore := some 23589 }, fyStart := some 20070101, actDate := none, kind := .underpricedLending, price := some 0, basis := .goods { appraisals := [.amt 1583739000] } } }

/-- 2022두31570-4 (선고 20230518). 같은 그룹 계열사. 순매출액에 사용요율을 곱한 가액을 객관적·합리적 방법의 평가액으로 인정. -/
def «2022두31570-4» : Facts :=
  { base := { citation := { lawBefore := some 16008, decreeBefore := some 26981 }, fyStart := some 20100101, actDate := none, kind := .underpricedLending, price := .amounts 7247131508 0, actBefore := some 20120101 },
    rp := some { citation := { lawBefore := some 16008, decreeBefore := some 26981 }, fyStart := some 20100101, actDate := none, fromTaxpayer := [.groupAffiliate] },
    mp := some { citation := { lawBefore := some 16008, decreeBefore := some 26981 }, fyStart := some 20100101, actDate := none, kind := .underpricedLending, basis := .asserted } }

/-- 2021두30679-1 (선고 20230601). 계열회사. -/
def «2021두30679-1» : Facts :=
  { base := { citation := { lawBefore := some 16008, decreeBefore := some 24357 }, fyStart := some 20080101, actDate := none, kind := .underpricedLending, price := .deviates, rationality := .present "상표 사용료 미수취의 경제적 합리성" },
    rp := some { citation := { lawBefore := some 16008, decreeBefore := some 24357 }, fyStart := some 20080101, actDate := none, fromTaxpayer := [.groupAffiliate] } }

/-- 2021두30679-2 (선고 20230601). 계열회사. -/
def «2021두30679-2» : Facts :=
  { base := { citation := { lawBefore := some 16008, decreeBefore := some 24357 }, fyStart := some 20080101, actDate := none, kind := .underpricedLending, price := .withinMarket },
    rp := some { citation := { lawBefore := some 16008, decreeBefore := some 24357 }, fyStart := some 20080101, actDate := none, fromTaxpayer := [.groupAffiliate] } }

/-- 2017두35165-1 (선고 20201210). 대표이사. -/
def «2017두35165-1» : Facts :=
  { base := { citation := { lawBefore := some 10423, decreeBefore := some 22951 }, fyStart := some 20130101, actDate := some 20101123, kind := .otherBenefit, rationality := .present "거래 당시 회사의 미래가치" },
    rp := some { citation := { lawBefore := some 10423, decreeBefore := some 22951 }, fyStart := some 20130101, actDate := some 20101123, fromTaxpayer := [.officerOrEmployee] } }

/-- 2016두54213-1 (선고 20190530). 이사들. -/
def «2016두54213-1» : Facts :=
  { base := { citation := { lawBefore := some 10423, decreeBefore := some 22184 }, fyStart := none, actDate := none, kind := .otherBenefit },
    rp := some { citation := { lawBefore := some 10423, decreeBefore := some 22184 }, fyStart := none, actDate := none, fromTaxpayer := [.officerOrEmployee] } }

/-- 2014두14228-1 (선고 20170203). 보충적 평가(순손익가치)가 배제사유에 해당해 부적법. -/
def «2014두14228-1» : Facts :=
  { base := { citation := { lawBefore := some 7908, decreeBefore := some 18174 }, fyStart := some 20030101, actDate := some 20030703, kind := .capitalTxn, price := .notProven },
    mp := some { citation := { lawBefore := some 7908, decreeBefore := some 18174 }, fyStart := some 20030101, actDate := some 20030703, kind := .capitalTxn, basis := .goods { asset := .unlistedShare, supplementary := some .dev, supplementaryLawful := false } } }

/-- 2014두43301-1 (선고 20170829). 사택 무상 제공을 금전 대여로 의율. 금전 대여 사실 증명 없음. -/
def «2014두43301-1» : Facts :=
  { base := { citation := { lawBefore := some 10423, decreeBefore := some 22577 }, fyStart := some 20060101, actDate := some 20051026, kind := .underpricedLending, price := .notProven },
    mp := some { citation := { lawBefore := some 10423, decreeBefore := some 22577 }, fyStart := some 20060101, actDate := some 20051026, kind := .underpricedLending, basis := .asserted } }

/-- 2017두56827-1 (선고 20171228). 2014두43301과 같은 쟁점. -/
def «2017두56827-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 25194 }, fyStart := some 20110101, actDate := some 20051026, kind := .underpricedLending, price := .notProven },
    mp := some { citation := { lawBefore := none, decreeBefore := some 25194 }, fyStart := some 20110101, actDate := some 20051026, kind := .underpricedLending, basis := .asserted } }

/-- 2015두39842-1 (선고 20180720). 선순위 이자율에 일부 프리미엄만 더한 13.41%는 시가로 단정 불가. -/
def «2015두39842-1» : Facts :=
  { base := { citation := { lawBefore := some 11128, decreeBefore := some 26981 }, fyStart := some 20090101, actDate := some 20050520, kind := .overpricedBorrowing, price := .notProven, rationality := .present "민간투자사업 후순위차입 이율의 상관행" },
    mp := some { citation := { lawBefore := some 11128, decreeBefore := some 26981 }, fyStart := some 20090101, actDate := some 20050520, kind := .overpricedBorrowing, basis := .asserted } }

/-- 2015두45298-1 (선고 20180720). 선순위 이자율에 프리미엄을 더한 11.27%는 시가로 인정되지 않음. -/
def «2015두45298-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := some 20040115, kind := .overpricedBorrowing, price := .notProven, rationality := .present "후순위차입 이율의 상관행" },
    mp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := some 20040115, kind := .overpricedBorrowing, basis := .asserted } }

/-- 2016두32848-1 (선고 20180724). 과세관청이 전제한 13.15%를 시가로 할 수 없음. -/
def «2016두32848-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := none, kind := .overpricedBorrowing, price := .notProven, rationality := .present "후순위차입 이율의 상관행" },
    mp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := none, kind := .overpricedBorrowing, basis := .asserted } }

/-- 2016두40375-1 (선고 20180726). 비교대상을 임의로 줄여 산정한 13.21%는 시가 증명 부족. -/
def «2016두40375-1» : Facts :=
  { base := { citation := { lawBefore := some 10423, decreeBefore := some 22951 }, fyStart := some 20080101, actDate := some 20081128, kind := .overpricedBorrowing, price := .notProven, rationality := .present "후순위차입 이율의 상관행" },
    mp := some { citation := { lawBefore := some 10423, decreeBefore := some 22951 }, fyStart := some 20080101, actDate := some 20081128, kind := .overpricedBorrowing, basis := .asserted } }

/-- 2015두56458-1 (선고 20180830). 과세관청 주장 11.35% 배척. -/
def «2015두56458-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := none, kind := .overpricedBorrowing, price := .notProven, rationality := .present "후순위차입 이율의 상관행" },
    mp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := none, kind := .overpricedBorrowing, basis := .asserted } }

/-- 2016두39573-1 (선고 20181025). 차입 이자율 13.06%, 제89조 제3항 당좌대출이자율 8.5%(2009~2011년). -/
def «2016두39573-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 20090101, actDate := none, kind := .overpricedBorrowing, price := .amounts 850 1306 },
    mp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 20090101, actDate := none, kind := .overpricedBorrowing, basis := .loan { agreed := 1306, overdraft := 850 } } }

/-- 2019두38472-1 (선고 20230601). 코스닥 상장주식 장외거래. 상증법 평가액 37,285원이 시가. -/
def «2019두38472-1» : Facts :=
  { base := { citation := { lawBefore := some 10423, decreeBefore := some 22577 }, fyStart := some 20100101, actDate := some 20101026, kind := .underpricedTransfer, price := .amounts 37285 33531 1500000 },
    mp := some { citation := { lawBefore := some 10423, decreeBefore := some 22577 }, fyStart := some 20100101, actDate := some 20101026, kind := .underpricedTransfer, price := some 33531, qty := 1500000, basis := .goods { asset := .listedShare, venue := .offExchange, supplementary := some (.amt 37285) } } }

/-- 2019두38472-2 (선고 20230601). 위와 같은 거래. -/
def «2019두38472-2» : Facts :=
  { base := { citation := { lawBefore := some 10423, decreeBefore := some 22577 }, fyStart := some 20100101, actDate := some 20101026, kind := .underpricedTransfer, price := .amounts 37285 33531 1500000 },
    mp := some { citation := { lawBefore := some 10423, decreeBefore := some 22577 }, fyStart := some 20100101, actDate := some 20101026, kind := .underpricedTransfer, price := some 33531, qty := 1500000, basis := .goods { asset := .listedShare, venue := .offExchange, supplementary := some (.amt 37285) } } }

/-- 2017두47519-1 (선고 20181228). 과세관청은 상증법 보충적 평가 적용. 두 추출의 시가 인정이 엇갈려 시가 단계 기대값은 두지 않음. -/
def «2017두47519-1» : Facts :=
  { base := { citation := { lawBefore := some 10423, decreeBefore := some 22035 }, fyStart := some 20090101, actDate := some 20090603, kind := .underpricedTransfer, price := .deviates, rationality := .present "주식양수도계약의 경제적 합리성" },
    mp := some { citation := { lawBefore := some 10423, decreeBefore := some 22035 }, fyStart := some 20090101, actDate := some 20090603, kind := .underpricedTransfer, basis := .goods { asset := .unlistedShare, supplementary := some .dev } } }

theorem «2013두6206-1_rel_literal» : («2013두6206-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2013두6206-1_rel_calibrated_fails» : («2013두6206-1».rp.map RP.calibrated) ≠ some RP.Verdict.related := by decide
theorem «2013두6206-1_literal_fails» : literal «2013두6206-1» ≠ Verdict.noDeny := by decide
theorem «2013두6206-1_calibrated» : calibrated «2013두6206-1» = Verdict.noDeny := by decide

theorem «2014두335-2_rel_literal» : («2014두335-2».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2014두335-2_rel_calibrated» : («2014두335-2».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2014두335-2_literal» : literal «2014두335-2» = Verdict.deny := by decide
theorem «2014두335-2_calibrated» : calibrated «2014두335-2» = Verdict.deny := by decide

theorem «2017두36045-1_rel_literal» : («2017두36045-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2017두36045-1_rel_calibrated» : («2017두36045-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2017두36045-1_literal_fails» : literal «2017두36045-1» ≠ Verdict.noDeny := by decide
theorem «2017두36045-1_calibrated» : calibrated «2017두36045-1» = Verdict.noDeny := by decide

theorem «2018두33005-1_rel_literal» : («2018두33005-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2018두33005-1_rel_calibrated_fails» : («2018두33005-1».rp.map RP.calibrated) ≠ some RP.Verdict.related := by decide
theorem «2018두33005-1_price_literal» : («2018두33005-1».mp.bind MP.literal) = (some (.amounts 1583739000 0 1)) := by decide
theorem «2018두33005-1_price_calibrated» : («2018두33005-1».mp.bind MP.calibrated) = (some (.amounts 1583739000 0 1)) := by decide
theorem «2018두33005-1_literal» : literal «2018두33005-1» = Verdict.deny := by decide
theorem «2018두33005-1_calibrated_fails» : calibrated «2018두33005-1» ≠ Verdict.deny := by decide

theorem «2022두31570-4_rel_literal» : («2022두31570-4».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2022두31570-4_rel_calibrated» : («2022두31570-4».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2022두31570-4_price_literal_fails» : («2022두31570-4».mp.bind MP.literal) ≠ (some (.amounts 7247131508 0 1)) := by decide
theorem «2022두31570-4_price_calibrated_fails» : («2022두31570-4».mp.bind MP.calibrated) ≠ (some (.amounts 7247131508 0 1)) := by decide
theorem «2022두31570-4_literal_fails» : literal «2022두31570-4» ≠ Verdict.deny := by decide
theorem «2022두31570-4_calibrated_fails» : calibrated «2022두31570-4» ≠ Verdict.deny := by decide

theorem «2021두30679-1_rel_literal» : («2021두30679-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2021두30679-1_rel_calibrated» : («2021두30679-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2021두30679-1_literal_fails» : literal «2021두30679-1» ≠ Verdict.noDeny := by decide
theorem «2021두30679-1_calibrated» : calibrated «2021두30679-1» = Verdict.noDeny := by decide

theorem «2021두30679-2_rel_literal» : («2021두30679-2».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2021두30679-2_rel_calibrated» : («2021두30679-2».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2021두30679-2_literal» : literal «2021두30679-2» = Verdict.noDeny := by decide
theorem «2021두30679-2_calibrated» : calibrated «2021두30679-2» = Verdict.noDeny := by decide

theorem «2017두35165-1_rel_literal» : («2017두35165-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2017두35165-1_rel_calibrated» : («2017두35165-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2017두35165-1_literal_fails» : literal «2017두35165-1» ≠ Verdict.noDeny := by decide
theorem «2017두35165-1_calibrated» : calibrated «2017두35165-1» = Verdict.noDeny := by decide

theorem «2016두54213-1_rel_literal» : («2016두54213-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2016두54213-1_rel_calibrated» : («2016두54213-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2016두54213-1_literal» : literal «2016두54213-1» = Verdict.deny := by decide
theorem «2016두54213-1_calibrated» : calibrated «2016두54213-1» = Verdict.deny := by decide

theorem «2014두14228-1_price_literal_fails» : («2014두14228-1».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «2014두14228-1_price_calibrated_fails» : («2014두14228-1».mp.bind MP.calibrated) ≠ (some .notProven) := by decide
theorem «2014두14228-1_literal_fails» : literal «2014두14228-1» ≠ Verdict.noDeny := by decide
theorem «2014두14228-1_calibrated_fails» : calibrated «2014두14228-1» ≠ Verdict.noDeny := by decide

theorem «2014두43301-1_price_literal_fails» : («2014두43301-1».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «2014두43301-1_price_calibrated» : («2014두43301-1».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «2014두43301-1_literal_fails» : literal «2014두43301-1» ≠ Verdict.noDeny := by decide
theorem «2014두43301-1_calibrated» : calibrated «2014두43301-1» = Verdict.noDeny := by decide

theorem «2017두56827-1_price_literal_fails» : («2017두56827-1».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «2017두56827-1_price_calibrated» : («2017두56827-1».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «2017두56827-1_literal_fails» : literal «2017두56827-1» ≠ Verdict.noDeny := by decide
theorem «2017두56827-1_calibrated» : calibrated «2017두56827-1» = Verdict.noDeny := by decide

theorem «2015두39842-1_price_literal_fails» : («2015두39842-1».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «2015두39842-1_price_calibrated» : («2015두39842-1».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «2015두39842-1_literal_fails» : literal «2015두39842-1» ≠ Verdict.noDeny := by decide
theorem «2015두39842-1_calibrated» : calibrated «2015두39842-1» = Verdict.noDeny := by decide

theorem «2015두45298-1_price_literal_fails» : («2015두45298-1».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «2015두45298-1_price_calibrated» : («2015두45298-1».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «2015두45298-1_literal_fails» : literal «2015두45298-1» ≠ Verdict.noDeny := by decide
theorem «2015두45298-1_calibrated» : calibrated «2015두45298-1» = Verdict.noDeny := by decide

theorem «2016두32848-1_price_literal_fails» : («2016두32848-1».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «2016두32848-1_price_calibrated» : («2016두32848-1».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «2016두32848-1_literal_fails» : literal «2016두32848-1» ≠ Verdict.noDeny := by decide
theorem «2016두32848-1_calibrated» : calibrated «2016두32848-1» = Verdict.noDeny := by decide

theorem «2016두40375-1_price_literal_fails» : («2016두40375-1».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «2016두40375-1_price_calibrated» : («2016두40375-1».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «2016두40375-1_literal_fails» : literal «2016두40375-1» ≠ Verdict.noDeny := by decide
theorem «2016두40375-1_calibrated» : calibrated «2016두40375-1» = Verdict.noDeny := by decide

theorem «2015두56458-1_price_literal_fails» : («2015두56458-1».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «2015두56458-1_price_calibrated» : («2015두56458-1».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «2015두56458-1_literal_fails» : literal «2015두56458-1» ≠ Verdict.noDeny := by decide
theorem «2015두56458-1_calibrated» : calibrated «2015두56458-1» = Verdict.noDeny := by decide

theorem «2016두39573-1_price_literal» : («2016두39573-1».mp.bind MP.literal) = (some (.deviates (some true))) := by decide
theorem «2016두39573-1_price_calibrated» : («2016두39573-1».mp.bind MP.calibrated) = (some (.deviates (some true))) := by decide
theorem «2016두39573-1_literal» : literal «2016두39573-1» = Verdict.deny := by decide
theorem «2016두39573-1_calibrated» : calibrated «2016두39573-1» = Verdict.deny := by decide

theorem «2019두38472-1_price_literal» : («2019두38472-1».mp.bind MP.literal) = (some (.amounts 37285 33531 1500000)) := by decide
theorem «2019두38472-1_price_calibrated» : («2019두38472-1».mp.bind MP.calibrated) = (some (.amounts 37285 33531 1500000)) := by decide
theorem «2019두38472-1_literal» : literal «2019두38472-1» = Verdict.deny := by decide
theorem «2019두38472-1_calibrated» : calibrated «2019두38472-1» = Verdict.deny := by decide

theorem «2019두38472-2_price_literal» : («2019두38472-2».mp.bind MP.literal) = (some (.amounts 37285 33531 1500000)) := by decide
theorem «2019두38472-2_price_calibrated» : («2019두38472-2».mp.bind MP.calibrated) = (some (.amounts 37285 33531 1500000)) := by decide
theorem «2019두38472-2_literal» : literal «2019두38472-2» = Verdict.deny := by decide
theorem «2019두38472-2_calibrated» : calibrated «2019두38472-2» = Verdict.deny := by decide

theorem «2017두47519-1_literal_fails» : literal «2017두47519-1» ≠ Verdict.noDeny := by decide
theorem «2017두47519-1_calibrated» : calibrated «2017두47519-1» = Verdict.noDeny := by decide

end Validation
end VJK.CIT52.Full
