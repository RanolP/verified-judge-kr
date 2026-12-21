import VerifiedJudgeKr.CIT52.Full

/-!
# 제87조·제89조: 보정용 판례 (2000~2014년 선고)

`scripts/cit52_full_calibration.tsv`와 `scripts/cit52_calibration.tsv`에서 `scripts/cit52_full_cases.py`가 생성했다. 직접 고치지 않는다.

* `_rel_*`: 특수관계 판단(`RP.literal`, `RP.calibrated`)이 판례의 판단과 같은가.
* `_price_*`: 시가 사실인정(`MP.literal`, `MP.calibrated`)이 판례의 인정과 같은가.
* `_literal`, `_calibrated`: 제87조·제89조 판단을 제52조 규칙에 넣은 결론이 판례 결론과 같은가.
* 재현하지 못한 것은 `_fails`로 끝나고 `≠`를 증명한다.
-/

namespace VJK.CIT52.Full
namespace Calibration

/-- 97누13184-1 (선고 20000211). 상대방은 원고의 자회사. 원고가 그 주주일 뿐이다. 판결은 특수관계를 전제로 판단(전원합의체 전). -/
def «97누13184-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19910101, actDate := none, kind := .underpricedTransfer, price := .deviates },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19910101, actDate := none, fromCounterparty := [.shareholder { tiedToController := true }] } }

/-- 2003두9893-1 (선고 20041027). 원고가 100% 출자한 해외 현지법인. -/
def «2003두9893-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := some 19930101, kind := .underpricedLending, price := .deviates },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := some 19930101, fromCounterparty := [.shareholder { permille := some 1000 }] } }

/-- 2002두2581-1 (선고 20020827). 자회사로부터 매수 당시 시세보다 높게 주식 매수. -/
def «2002두2581-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := none, kind := .overpricedPurchase, price := .deviates, actBefore := some 19990101 },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := none, fromCounterparty := [.shareholder { tiedToController := true }] },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := none, kind := .overpricedPurchase, basis := .goods { asset := .listedShare, comparables := [{ ref := .dev }] } } }

/-- 2002두9995-1 (선고 20031212). 원고가 대주주(경영권자)인 자회사. -/
def «2002두9995-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := none, kind := .otherBenefit, rationality := .present "보증채무 위험을 끊기 위한 처분" },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := none, fromCounterparty := [.shareholder { tiedToController := true }] } }

/-- 2008두15541-1 (선고 20101028). 원고가 모기업인 자회사. -/
def «2008두15541-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 17457 }, fyStart := some 19990101, actDate := none, kind := .underpricedLending, price := .deviates },
    rp := some { citation := { lawBefore := none, decreeBefore := some 17457 }, fyStart := some 19990101, actDate := none, fromCounterparty := [.shareholder { tiedToController := true }] } }

/-- 2007두15872-1 (선고 20091210). 자회사에 정리절차 개시·파산선고가 있어도 주주 관계(제87조 제1항 제2호)는 소멸하지 않음. -/
def «2007두15872-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 19891 }, fyStart := some 20020101, actDate := none, kind := .underpricedLending, price := .deviates },
    rp := some { citation := { lawBefore := none, decreeBefore := some 19891 }, fyStart := some 20020101, actDate := none, fromCounterparty := [.shareholder { tiedToController := true }], insolvency := true } }

/-- 2006두18522-1 (선고 20070906). 원고가 주주인 회사. -/
def «2006두18522-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 17826 }, fyStart := none, actDate := none, kind := .delayedCollection, price := .deviates },
    rp := some { citation := { lawBefore := none, decreeBefore := some 17826 }, fyStart := none, actDate := none, fromCounterparty := [.shareholder {}] } }

/-- 2008두150-1 (선고 20110721). 원고 주주(48.57%)가 상대방에 20% 출자. 납세의무자 기준 30% 미만(전원합의체). -/
def «2008두150-1» : Facts :=
  { base := { citation := { lawBefore := some 10423, decreeBefore := some 17826 }, fyStart := some 19990101, actDate := none, kind := .underpricedTransfer, price := .deviates, relation := .counterpartySideOnly },
    rp := some { citation := { lawBefore := some 10423, decreeBefore := some 17826 }, fyStart := some 19990101, actDate := none, fromTaxpayer := [.investee (some 200)], fromCounterparty := [.investee (some 485)] } }

/-- 2011두1832-1 (선고 20131226). 원고가 100%·98.87% 출자한 자회사. 원고가 그 주주라는 사정만으로는 특수관계인 아님. -/
def «2011두1832-1» : Facts :=
  { base := { citation := { lawBefore := some 7838, decreeBefore := some 17457 }, fyStart := some 20010101, actDate := some 20010621, kind := .newShareOverpriced, price := .deviates, relation := .counterpartySideOnly },
    rp := some { citation := { lawBefore := some 7838, decreeBefore := some 17457 }, fyStart := some 20010101, actDate := some 20010621, fromTaxpayer := [.investee (some 0) 1000], fromCounterparty := [.shareholder { permille := some 988 }] } }

/-- 2002두7005-2 (선고 20040213). 동일인·가족이 발행주식 30% 이상을 출자한 법인. -/
def «2002두7005-2» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := none, kind := .newShareOverpriced, price := .deviates },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := none, fromTaxpayer := [.investee (some 300)] } }

/-- 2003두1059-2 (선고 20040709). 주주(28%, 20%)로부터 토지 매입. 사실심이 채택한 감정가액 기초 시가. -/
def «2003두1059-2» : Facts :=
  { base := { citation := { lawBefore := some 4804, decreeBefore := some 14468 }, fyStart := some 19920101, actDate := some 19901010, kind := .overpricedPurchase, price := .deviates },
    rp := some { citation := { lawBefore := some 4804, decreeBefore := some 14468 }, fyStart := some 19920101, actDate := some 19901010, fromTaxpayer := [.shareholder { permille := some 280 }] },
    mp := some { citation := { lawBefore := some 4804, decreeBefore := some 14468 }, fyStart := some 19920101, actDate := some 19901010, kind := .overpricedPurchase, basis := .goods { appraisals := [.dev] } } }

/-- 2012두27091-1 (선고 20130509). 2대주주(35.86%)이자 이사. -/
def «2012두27091-1» : Facts :=
  { base := { citation := { lawBefore := some 10423, decreeBefore := some 22577 }, fyStart := some 20050101, actDate := some 20040531, kind := .underpricedLending, price := .deviates, rationality := .unexamined },
    rp := some { citation := { lawBefore := some 10423, decreeBefore := some 22577 }, fyStart := some 20050101, actDate := some 20040531, fromTaxpayer := [.shareholder { permille := some 358 }, .officerOrEmployee] } }

/-- 2003두5235-1 (선고 20041015). 출자자이자 대표사원. 무상대여라는 증명 부족. -/
def «2003두5235-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19970101, actDate := some 19970104, kind := .underpricedLending, price := .notProven },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19970101, actDate := some 19970104, fromTaxpayer := [.shareholder {}, .officerOrEmployee] },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19970101, actDate := some 19970104, kind := .underpricedLending, basis := .asserted } }

/-- 2007두14978-1 (선고 20100513). 대표이사이자 대주주. -/
def «2007두14978-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15797 }, fyStart := none, actDate := some 19941129, kind := .overpricedPurchase, price := .deviates },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15797 }, fyStart := none, actDate := some 19941129, fromTaxpayer := [.officerOrEmployee, .shareholder { tiedToController := true }] } }

/-- 2004두14397-1 (선고 20060224). 사용인. -/
def «2004두14397-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := none, kind := .underpricedLending, price := .deviates, actBefore := some 19990101 },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := none, fromTaxpayer := [.officerOrEmployee] } }

/-- 2005두10163-1 (선고 20060224). 사용인. -/
def «2005두10163-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := none, kind := .underpricedLending, price := .deviates, actBefore := some 19990101, exclusions := [.employeeHousing] },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := none, fromTaxpayer := [.officerOrEmployee] } }

/-- 2005두10163-2 (선고 20060224). 사용인. -/
def «2005두10163-2» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := none, kind := .underpricedLending, price := .deviates, actBefore := some 19990101 },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := none, fromTaxpayer := [.officerOrEmployee] } }

/-- 2004두7993-1 (선고 20060511). 임직원. -/
def «2004두7993-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := some 19880601, kind := .underpricedLending, price := .deviates, exclusions := [.employeeHousing] },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := some 19880601, fromTaxpayer := [.officerOrEmployee] } }

/-- 2006두19013-2 (선고 20081009). 직원. -/
def «2006두19013-2» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 15970 }, fyStart := none, actDate := none, kind := .underpricedLending, price := .deviates, exclusions := [.employeeHousing] },
    rp := some { citation := { lawBefore := none, decreeBefore := some 15970 }, fyStart := none, actDate := none, fromTaxpayer := [.officerOrEmployee] } }

/-- 2010두1484-2 (선고 20100527). 임직원. 부여 당시 평가 시가 6,238원, 행사가격 6,300원. -/
def «2010두1484-2» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 21302 }, fyStart := none, actDate := some 20050907, kind := .underpricedTransfer, price := .amounts 6238 6300 },
    rp := some { citation := { lawBefore := none, decreeBefore := some 21302 }, fyStart := none, actDate := some 20050907, fromTaxpayer := [.officerOrEmployee] },
    mp := some { citation := { lawBefore := none, decreeBefore := some 21302 }, fyStart := none, actDate := some 20050907, kind := .underpricedTransfer, price := some 6300, basis := .goods { asset := .listedShare, comparables := [{ ref := .amt 6238 }] } } }

/-- 2006두13831-1 (선고 20080529). 대주주이자 실질적 창업주. -/
def «2006두13831-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19980101, actDate := some 19980101, kind := .overpricedBorrowing, price := .deviates },
    rp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19980101, actDate := some 19980101, fromTaxpayer := [.shareholder { tiedToController := true }] } }

/-- 2004두6211-2 (선고 20060713). 대주주. -/
def «2004두6211-2» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := none, kind := .underpricedTransfer, price := .deviates, actBefore := some 20000101 },
    rp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := none, fromTaxpayer := [.shareholder { tiedToController := true }] } }

/-- 2007두5363-1 (선고 20091126). 원고와 계열회사의 대주주. -/
def «2007두5363-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19970101, actDate := some 19971202, kind := .newShareOverpriced, price := .deviates },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19970101, actDate := some 19971202, fromTaxpayer := [.shareholder { tiedToController := true }] } }

/-- 2004두8170-1 (선고 20060908). 신주 인수주주(출자자). -/
def «2004두8170-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19920101, actDate := none, kind := .underpricedLending, price := .deviates },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19920101, actDate := none, fromTaxpayer := [.shareholder {}] } }

/-- 2001두6715-1 (선고 20020531). 상장주식의 시가는 평가기준일 종가. -/
def «2001두6715-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := some 19971223, kind := .overpricedPurchase, price := .deviates },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := some 19971223, kind := .overpricedPurchase, basis := .goods { asset := .listedShare, listedClose := some .dev } } }

/-- 2003두12493-1 (선고 20041027). 과세관청이 든 거래는 특수관계자 간 거래이거나 정상 거래가 아님. -/
def «2003두12493-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := none, kind := .underpricedTransfer, price := .notProven },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := none, kind := .underpricedTransfer, basis := .goods { asset := .unlistedShare, comparables := [{ ref := .dev, unrelated := false }, { ref := .dev, normal := false }] } } }

/-- 2001두9394-1 (선고 20030613). 경영권과 함께 양도한 가격(주당 375,000원)은 주식만의 시가가 아님. -/
def «2001두9394-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := some 19950410, kind := .underpricedTransfer, price := .notProven },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := some 19950410, kind := .underpricedTransfer, price := some 5000, basis := .goods { asset := .unlistedShare, comparables := [{ ref := .amt 375000, controlPremium := true }] } } }

/-- 2003두13267-2-가 (선고 20060113). 같은 주식 전부의 제3자 간 거래가격(230억여 원)보다 낮게 매입. -/
def «2003두13267-2-가» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := some 19970523, kind := .overpricedPurchase, price := .withinMarket },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := none, actDate := some 19970523, kind := .overpricedPurchase, price := some 19310000000, basis := .goods { asset := .unlistedShare, dealWithControl := true, comparables := [{ ref := .amt 23062165000, controlPremium := true }] } } }

/-- 2002두1588-1 (선고 20040923). 특수관계 없는 기업 간 거래가격보다 저가 공급. -/
def «2002두1588-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19960101, actDate := some 19960221, kind := .underpricedTransfer, price := .deviates },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19960101, actDate := some 19960221, kind := .underpricedTransfer, basis := .goods { comparables := [{ ref := .dev }] } } }

/-- 2002두1588-2 (선고 20040923). 같은 기간 더 낮은 제3자 공급사례가 있어 저가라는 증명 부족. -/
def «2002두1588-2» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19960101, actDate := some 19960501, kind := .underpricedTransfer, price := .notProven, rationality := .present "현저한 저가 아님" },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19960101, actDate := some 19960501, kind := .underpricedTransfer, basis := .goods { comparables := [{ ref := .dev }, { ref := .nodev }] } } }

/-- 99두3423-1 (선고 20011023). 비교가능 제3자 사용료율(조정)보다 높은 사용료. -/
def «99두3423-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 14468 }, fyStart := some 19900101, actDate := none, kind := .overpricedBorrowing, price := .deviates },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 14468 }, fyStart := some 19900101, actDate := none, kind := .overpricedBorrowing, basis := .goods { comparables := [{ ref := .dev }] } } }

/-- 99두3423-2 (선고 20011023). 납세의무자가 든 정상가격 범위는 비교가능성이 없어 배척. -/
def «99두3423-2» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 14468 }, fyStart := some 19900101, actDate := none, kind := .overpricedBorrowing, price := .deviates },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 14468 }, fyStart := some 19900101, actDate := none, kind := .overpricedBorrowing, basis := .goods { comparables := [{ ref := .dev }, { ref := .nodev, similar := false }] } } }

/-- 2008두9577-1-가 (선고 20110324). 비특수관계자와의 합작계약 가격으로 산정한 1주당 45,100원. 175,000주(기존 표의 수량 1,750,000은 오기). -/
def «2008두9577-1-가» : Facts :=
  { base := { citation := { lawBefore := some 8831, decreeBefore := some 17457 }, fyStart := some 19990101, actDate := some 19990708, kind := .overpricedPurchase, price := .amounts 45100 56300 1750000 },
    mp := some { citation := { lawBefore := some 8831, decreeBefore := some 17457 }, fyStart := some 19990101, actDate := some 19990708, kind := .overpricedPurchase, price := some 56300, qty := 175000, basis := .goods { asset := .unlistedShare, comparables := [{ ref := .amt 45100 }] } } }

/-- 2007두17892-1 (선고 20100211). 보충적 평가에서 기계장비를 장부가액으로 평가해 순자산가액 과대. -/
def «2007두17892-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 17826 }, fyStart := some 20000101, actDate := some 20000225, kind := .underpricedTransfer, price := .notProven },
    mp := some { citation := { lawBefore := none, decreeBefore := some 17826 }, fyStart := some 20000101, actDate := some 20000225, kind := .underpricedTransfer, basis := .goods { asset := .unlistedShare, supplementary := some .dev, supplementaryLawful := false } } }

/-- 2008두8994-1 (선고 20101111). 협회중개시장 구주 거래가격(3,000원대)보다 높은 액면가 인수. -/
def «2008두8994-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 19328 }, fyStart := none, actDate := some 19991201, kind := .newShareOverpriced, price := .deviates },
    mp := some { citation := { lawBefore := none, decreeBefore := some 19328 }, fyStart := none, actDate := some 19991201, kind := .newShareOverpriced, basis := .goods { asset := .listedShare, comparables := [{ ref := .dev }] } } }

/-- 2005두10545-1 (선고 20070426). 감정가액의 약 95%로 매도(경제적 합리성 인정). -/
def «2005두10545-1» : Facts :=
  { base := { citation := { lawBefore := some 6558, decreeBefore := some 17457 }, fyStart := none, actDate := none, kind := .underpricedTransfer, price := .deviates, rationality := .present "감정가 약 95% 매도는 정상 범위" },
    mp := some { citation := { lawBefore := some 6558, decreeBefore := some 17457 }, fyStart := none, actDate := none, kind := .underpricedTransfer, basis := .goods { appraisals := [.dev] } } }

/-- 2001두7268-1 (선고 20020904). 다른 광업권 거래가격과 같은 시가(다툼 없음)보다 고가 매입. -/
def «2001두7268-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19950101, actDate := none, kind := .overpricedPurchase, price := .deviates },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19950101, actDate := none, kind := .overpricedPurchase, basis := .goods { comparables := [{ ref := .dev }] } } }

/-- 2002두1922-1 (선고 20030923). 다른 거래업체 요율보다 약 10% 낮은 요율(경제적 합리성 인정). -/
def «2002두1922-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19930101, actDate := some 19930101, kind := .underpricedLending, price := .deviates, rationality := .present "대량 거래처 할인은 정상적 거래관행" },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19930101, actDate := some 19930101, kind := .underpricedLending, basis := .goods { comparables := [{ ref := .dev }] } } }

/-- 2005두14257-3 (선고 20071213). 주식시장 최종시세가액보다 낮은 양도(경제적 합리성 인정). -/
def «2005두14257-3» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 17457 }, fyStart := none, actDate := some 19971013, kind := .underpricedTransfer, price := .deviates, rationality := .present "침해된 권리 회복" },
    mp := some { citation := { lawBefore := none, decreeBefore := some 17457 }, fyStart := none, actDate := some 19971013, kind := .underpricedTransfer, basis := .goods { asset := .listedShare, listedClose := some .dev } } }

/-- 2005두9415-2 (선고 20070920). 당좌대월이자율(12%) 이상(13.42%)으로 약정. 과세관청은 차입금 이자율 25% 적용. -/
def «2005두9415-2» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19980101, actDate := some 19971114, kind := .underpricedLending, price := .withinMarket },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19980101, actDate := some 19971114, kind := .underpricedLending, basis := .loan { agreed := 1342, overdraft := 1200, higherBorrowing := some 2500, toBusiness := true, fixedTerm := true } } }

/-- 2006두1647-2 (선고 20070920). 약정 당시 당좌대월이자율(12%) 이상(13%). 과세관청은 차입금 이자율 33.5% 적용. -/
def «2006두1647-2» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19980101, actDate := some 19971129, kind := .underpricedLending, price := .withinMarket },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19980101, actDate := some 19971129, kind := .underpricedLending, basis := .loan { agreed := 1300, overdraft := 1200, higherBorrowing := some 3350, toBusiness := true, fixedTerm := true } } }

/-- 2014두4719-3 (선고 20140826). 개정 시행령에 맞춰 가중평균차입이자율 수준(5.5%)으로 이자율 변경. 과세관청은 종전 당좌대출이자율 9% 적용. -/
def «2014두4719-3» : Facts :=
  { base := { citation := { lawBefore := some 10423, decreeBefore := some 22035 }, fyStart := some 20070101, actDate := some 20070102, kind := .underpricedLending, price := .withinMarket, rationality := .present "개정된 시가 이자율에 맞춘 조정" },
    mp := some { citation := { lawBefore := some 10423, decreeBefore := some 22035 }, fyStart := some 20070101, actDate := some 20070102, kind := .underpricedLending, basis := .loan { agreed := 550, overdraft := 900, weightedAvg := some 550, rateReset := some 20070724 } } }

/-- 2010두19294-1-(2) (선고 20121129). 당좌대출이자율(11%)보다 낮은 8% 교환사채 인수. 판결은 그것만으로 부당하다고 볼 수 없다고 함(경제적 합리성). -/
def «2010두19294-1-(2)» : Facts :=
  { base := { citation := { lawBefore := some 10423, decreeBefore := some 19328 }, fyStart := some 20010101, actDate := some 20010607, kind := .underpricedLending, price := .notProven, rationality := .present "교환사채 인수 조건의 합리성" },
    mp := some { citation := { lawBefore := some 10423, decreeBefore := some 19328 }, fyStart := some 20010101, actDate := some 20010607, kind := .underpricedLending, basis := .loan { agreed := 800, overdraft := 1100 } } }

/-- 2014두40517-1 (선고 20141211). 영업이익률이 같다는 전제의 독자적 시가 산정. -/
def «2014두40517-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := none, kind := .otherBenefit, price := .notProven },
    mp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := none, kind := .otherBenefit, basis := .asserted } }

/-- 2013두10335-1 (선고 20130927). 사업부문 전체의 시가 증명 없음. -/
def «2013두10335-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := none, kind := .overpricedPurchase, price := .notProven },
    mp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := none, kind := .overpricedPurchase, basis := .asserted } }

theorem «97누13184-1_rel_literal» : («97누13184-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «97누13184-1_rel_calibrated_fails» : («97누13184-1».rp.map RP.calibrated) ≠ some RP.Verdict.related := by decide
theorem «97누13184-1_literal» : literal «97누13184-1» = Verdict.deny := by decide
theorem «97누13184-1_calibrated_fails» : calibrated «97누13184-1» ≠ Verdict.deny := by decide

theorem «2003두9893-1_rel_literal» : («2003두9893-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2003두9893-1_rel_calibrated_fails» : («2003두9893-1».rp.map RP.calibrated) ≠ some RP.Verdict.related := by decide
theorem «2003두9893-1_literal» : literal «2003두9893-1» = Verdict.deny := by decide
theorem «2003두9893-1_calibrated_fails» : calibrated «2003두9893-1» ≠ Verdict.deny := by decide

theorem «2002두2581-1_rel_literal» : («2002두2581-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2002두2581-1_rel_calibrated_fails» : («2002두2581-1».rp.map RP.calibrated) ≠ some RP.Verdict.related := by decide
theorem «2002두2581-1_price_literal» : («2002두2581-1».mp.bind MP.literal) = (some (.deviates none)) := by decide
theorem «2002두2581-1_price_calibrated» : («2002두2581-1».mp.bind MP.calibrated) = (some (.deviates none)) := by decide
theorem «2002두2581-1_literal» : literal «2002두2581-1» = Verdict.deny := by decide
theorem «2002두2581-1_calibrated_fails» : calibrated «2002두2581-1» ≠ Verdict.deny := by decide

theorem «2002두9995-1_rel_literal» : («2002두9995-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2002두9995-1_rel_calibrated_fails» : («2002두9995-1».rp.map RP.calibrated) ≠ some RP.Verdict.related := by decide
theorem «2002두9995-1_literal_fails» : literal «2002두9995-1» ≠ Verdict.noDeny := by decide
theorem «2002두9995-1_calibrated» : calibrated «2002두9995-1» = Verdict.noDeny := by decide

theorem «2008두15541-1_rel_literal» : («2008두15541-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2008두15541-1_rel_calibrated_fails» : («2008두15541-1».rp.map RP.calibrated) ≠ some RP.Verdict.related := by decide
theorem «2008두15541-1_literal» : literal «2008두15541-1» = Verdict.deny := by decide
theorem «2008두15541-1_calibrated_fails» : calibrated «2008두15541-1» ≠ Verdict.deny := by decide

theorem «2007두15872-1_rel_literal» : («2007두15872-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2007두15872-1_rel_calibrated_fails» : («2007두15872-1».rp.map RP.calibrated) ≠ some RP.Verdict.related := by decide
theorem «2007두15872-1_literal» : literal «2007두15872-1» = Verdict.deny := by decide
theorem «2007두15872-1_calibrated_fails» : calibrated «2007두15872-1» ≠ Verdict.deny := by decide

theorem «2006두18522-1_rel_literal» : («2006두18522-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2006두18522-1_rel_calibrated_fails» : («2006두18522-1».rp.map RP.calibrated) ≠ some RP.Verdict.related := by decide
theorem «2006두18522-1_literal» : literal «2006두18522-1» = Verdict.deny := by decide
theorem «2006두18522-1_calibrated_fails» : calibrated «2006두18522-1» ≠ Verdict.deny := by decide

theorem «2008두150-1_rel_literal_fails» : («2008두150-1».rp.map RP.literal) ≠ some RP.Verdict.notRelated := by decide
theorem «2008두150-1_rel_calibrated» : («2008두150-1».rp.map RP.calibrated) = some RP.Verdict.notRelated := by decide
theorem «2008두150-1_literal_fails» : literal «2008두150-1» ≠ Verdict.noDeny := by decide
theorem «2008두150-1_calibrated» : calibrated «2008두150-1» = Verdict.noDeny := by decide

theorem «2011두1832-1_rel_literal_fails» : («2011두1832-1».rp.map RP.literal) ≠ some RP.Verdict.notRelated := by decide
theorem «2011두1832-1_rel_calibrated» : («2011두1832-1».rp.map RP.calibrated) = some RP.Verdict.notRelated := by decide
theorem «2011두1832-1_literal_fails» : literal «2011두1832-1» ≠ Verdict.noDeny := by decide
theorem «2011두1832-1_calibrated» : calibrated «2011두1832-1» = Verdict.noDeny := by decide

theorem «2002두7005-2_rel_literal» : («2002두7005-2».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2002두7005-2_rel_calibrated» : («2002두7005-2».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2002두7005-2_literal» : literal «2002두7005-2» = Verdict.deny := by decide
theorem «2002두7005-2_calibrated» : calibrated «2002두7005-2» = Verdict.deny := by decide

theorem «2003두1059-2_rel_literal» : («2003두1059-2».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2003두1059-2_rel_calibrated» : («2003두1059-2».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2003두1059-2_price_literal» : («2003두1059-2».mp.bind MP.literal) = (some (.deviates none)) := by decide
theorem «2003두1059-2_price_calibrated» : («2003두1059-2».mp.bind MP.calibrated) = (some (.deviates none)) := by decide
theorem «2003두1059-2_literal» : literal «2003두1059-2» = Verdict.deny := by decide
theorem «2003두1059-2_calibrated» : calibrated «2003두1059-2» = Verdict.deny := by decide

theorem «2012두27091-1_rel_literal» : («2012두27091-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2012두27091-1_rel_calibrated» : («2012두27091-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2012두27091-1_literal_fails» : literal «2012두27091-1» ≠ Verdict.undetermined := by decide
theorem «2012두27091-1_calibrated» : calibrated «2012두27091-1» = Verdict.undetermined := by decide

theorem «2003두5235-1_rel_literal» : («2003두5235-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2003두5235-1_rel_calibrated» : («2003두5235-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2003두5235-1_price_literal_fails» : («2003두5235-1».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «2003두5235-1_price_calibrated» : («2003두5235-1».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «2003두5235-1_literal_fails» : literal «2003두5235-1» ≠ Verdict.noDeny := by decide
theorem «2003두5235-1_calibrated» : calibrated «2003두5235-1» = Verdict.noDeny := by decide

theorem «2007두14978-1_rel_literal» : («2007두14978-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2007두14978-1_rel_calibrated» : («2007두14978-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2007두14978-1_literal» : literal «2007두14978-1» = Verdict.deny := by decide
theorem «2007두14978-1_calibrated» : calibrated «2007두14978-1» = Verdict.deny := by decide

theorem «2004두14397-1_rel_literal» : («2004두14397-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2004두14397-1_rel_calibrated» : («2004두14397-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2004두14397-1_literal» : literal «2004두14397-1» = Verdict.deny := by decide
theorem «2004두14397-1_calibrated» : calibrated «2004두14397-1» = Verdict.deny := by decide

theorem «2005두10163-1_rel_literal» : («2005두10163-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2005두10163-1_rel_calibrated» : («2005두10163-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2005두10163-1_literal» : literal «2005두10163-1» = Verdict.noDeny := by decide
theorem «2005두10163-1_calibrated» : calibrated «2005두10163-1» = Verdict.noDeny := by decide

theorem «2005두10163-2_rel_literal» : («2005두10163-2».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2005두10163-2_rel_calibrated» : («2005두10163-2».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2005두10163-2_literal» : literal «2005두10163-2» = Verdict.deny := by decide
theorem «2005두10163-2_calibrated» : calibrated «2005두10163-2» = Verdict.deny := by decide

theorem «2004두7993-1_rel_literal» : («2004두7993-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2004두7993-1_rel_calibrated» : («2004두7993-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2004두7993-1_literal» : literal «2004두7993-1» = Verdict.noDeny := by decide
theorem «2004두7993-1_calibrated» : calibrated «2004두7993-1» = Verdict.noDeny := by decide

theorem «2006두19013-2_rel_literal» : («2006두19013-2».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2006두19013-2_rel_calibrated» : («2006두19013-2».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2006두19013-2_literal» : literal «2006두19013-2» = Verdict.noDeny := by decide
theorem «2006두19013-2_calibrated» : calibrated «2006두19013-2» = Verdict.noDeny := by decide

theorem «2010두1484-2_rel_literal» : («2010두1484-2».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2010두1484-2_rel_calibrated» : («2010두1484-2».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2010두1484-2_price_literal» : («2010두1484-2».mp.bind MP.literal) = (some .withinMarket) := by decide
theorem «2010두1484-2_price_calibrated» : («2010두1484-2».mp.bind MP.calibrated) = (some .withinMarket) := by decide
theorem «2010두1484-2_literal» : literal «2010두1484-2» = Verdict.noDeny := by decide
theorem «2010두1484-2_calibrated» : calibrated «2010두1484-2» = Verdict.noDeny := by decide

theorem «2006두13831-1_rel_literal» : («2006두13831-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2006두13831-1_rel_calibrated» : («2006두13831-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2006두13831-1_literal» : literal «2006두13831-1» = Verdict.deny := by decide
theorem «2006두13831-1_calibrated» : calibrated «2006두13831-1» = Verdict.deny := by decide

theorem «2004두6211-2_rel_literal» : («2004두6211-2».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2004두6211-2_rel_calibrated» : («2004두6211-2».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2004두6211-2_literal» : literal «2004두6211-2» = Verdict.deny := by decide
theorem «2004두6211-2_calibrated» : calibrated «2004두6211-2» = Verdict.deny := by decide

theorem «2007두5363-1_rel_literal» : («2007두5363-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2007두5363-1_rel_calibrated» : («2007두5363-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2007두5363-1_literal» : literal «2007두5363-1» = Verdict.deny := by decide
theorem «2007두5363-1_calibrated» : calibrated «2007두5363-1» = Verdict.deny := by decide

theorem «2004두8170-1_rel_literal» : («2004두8170-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2004두8170-1_rel_calibrated» : («2004두8170-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2004두8170-1_literal» : literal «2004두8170-1» = Verdict.deny := by decide
theorem «2004두8170-1_calibrated» : calibrated «2004두8170-1» = Verdict.deny := by decide

theorem «2001두6715-1_price_literal» : («2001두6715-1».mp.bind MP.literal) = (some (.deviates none)) := by decide
theorem «2001두6715-1_price_calibrated» : («2001두6715-1».mp.bind MP.calibrated) = (some (.deviates none)) := by decide
theorem «2001두6715-1_literal» : literal «2001두6715-1» = Verdict.deny := by decide
theorem «2001두6715-1_calibrated» : calibrated «2001두6715-1» = Verdict.deny := by decide

theorem «2003두12493-1_price_literal_fails» : («2003두12493-1».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «2003두12493-1_price_calibrated» : («2003두12493-1».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «2003두12493-1_literal_fails» : literal «2003두12493-1» ≠ Verdict.noDeny := by decide
theorem «2003두12493-1_calibrated» : calibrated «2003두12493-1» = Verdict.noDeny := by decide

theorem «2001두9394-1_price_literal_fails» : («2001두9394-1».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «2001두9394-1_price_calibrated» : («2001두9394-1».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «2001두9394-1_literal_fails» : literal «2001두9394-1» ≠ Verdict.noDeny := by decide
theorem «2001두9394-1_calibrated» : calibrated «2001두9394-1» = Verdict.noDeny := by decide

theorem «2003두13267-2-가_price_literal» : («2003두13267-2-가».mp.bind MP.literal) = (some .withinMarket) := by decide
theorem «2003두13267-2-가_price_calibrated» : («2003두13267-2-가».mp.bind MP.calibrated) = (some .withinMarket) := by decide
theorem «2003두13267-2-가_literal» : literal «2003두13267-2-가» = Verdict.noDeny := by decide
theorem «2003두13267-2-가_calibrated» : calibrated «2003두13267-2-가» = Verdict.noDeny := by decide

theorem «2002두1588-1_price_literal» : («2002두1588-1».mp.bind MP.literal) = (some (.deviates none)) := by decide
theorem «2002두1588-1_price_calibrated» : («2002두1588-1».mp.bind MP.calibrated) = (some (.deviates none)) := by decide
theorem «2002두1588-1_literal» : literal «2002두1588-1» = Verdict.deny := by decide
theorem «2002두1588-1_calibrated» : calibrated «2002두1588-1» = Verdict.deny := by decide

theorem «2002두1588-2_price_literal_fails» : («2002두1588-2».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «2002두1588-2_price_calibrated» : («2002두1588-2».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «2002두1588-2_literal_fails» : literal «2002두1588-2» ≠ Verdict.noDeny := by decide
theorem «2002두1588-2_calibrated» : calibrated «2002두1588-2» = Verdict.noDeny := by decide

theorem «99두3423-1_price_literal» : («99두3423-1».mp.bind MP.literal) = (some (.deviates none)) := by decide
theorem «99두3423-1_price_calibrated» : («99두3423-1».mp.bind MP.calibrated) = (some (.deviates none)) := by decide
theorem «99두3423-1_literal» : literal «99두3423-1» = Verdict.deny := by decide
theorem «99두3423-1_calibrated» : calibrated «99두3423-1» = Verdict.deny := by decide

theorem «99두3423-2_price_literal» : («99두3423-2».mp.bind MP.literal) = (some (.deviates none)) := by decide
theorem «99두3423-2_price_calibrated» : («99두3423-2».mp.bind MP.calibrated) = (some (.deviates none)) := by decide
theorem «99두3423-2_literal» : literal «99두3423-2» = Verdict.deny := by decide
theorem «99두3423-2_calibrated» : calibrated «99두3423-2» = Verdict.deny := by decide

theorem «2008두9577-1-가_price_literal» : («2008두9577-1-가».mp.bind MP.literal) = (some (.amounts 45100 56300 175000)) := by decide
theorem «2008두9577-1-가_price_calibrated» : («2008두9577-1-가».mp.bind MP.calibrated) = (some (.amounts 45100 56300 175000)) := by decide
theorem «2008두9577-1-가_literal» : literal «2008두9577-1-가» = Verdict.deny := by decide
theorem «2008두9577-1-가_calibrated» : calibrated «2008두9577-1-가» = Verdict.deny := by decide

theorem «2007두17892-1_price_literal_fails» : («2007두17892-1».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «2007두17892-1_price_calibrated» : («2007두17892-1».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «2007두17892-1_literal_fails» : literal «2007두17892-1» ≠ Verdict.noDeny := by decide
theorem «2007두17892-1_calibrated» : calibrated «2007두17892-1» = Verdict.noDeny := by decide

theorem «2008두8994-1_price_literal» : («2008두8994-1».mp.bind MP.literal) = (some (.deviates none)) := by decide
theorem «2008두8994-1_price_calibrated» : («2008두8994-1».mp.bind MP.calibrated) = (some (.deviates none)) := by decide
theorem «2008두8994-1_literal» : literal «2008두8994-1» = Verdict.deny := by decide
theorem «2008두8994-1_calibrated» : calibrated «2008두8994-1» = Verdict.deny := by decide

theorem «2005두10545-1_price_literal» : («2005두10545-1».mp.bind MP.literal) = (some (.deviates none)) := by decide
theorem «2005두10545-1_price_calibrated» : («2005두10545-1».mp.bind MP.calibrated) = (some (.deviates none)) := by decide
theorem «2005두10545-1_literal_fails» : literal «2005두10545-1» ≠ Verdict.noDeny := by decide
theorem «2005두10545-1_calibrated» : calibrated «2005두10545-1» = Verdict.noDeny := by decide

theorem «2001두7268-1_price_literal» : («2001두7268-1».mp.bind MP.literal) = (some (.deviates none)) := by decide
theorem «2001두7268-1_price_calibrated» : («2001두7268-1».mp.bind MP.calibrated) = (some (.deviates none)) := by decide
theorem «2001두7268-1_literal» : literal «2001두7268-1» = Verdict.deny := by decide
theorem «2001두7268-1_calibrated» : calibrated «2001두7268-1» = Verdict.deny := by decide

theorem «2002두1922-1_price_literal» : («2002두1922-1».mp.bind MP.literal) = (some (.deviates none)) := by decide
theorem «2002두1922-1_price_calibrated» : («2002두1922-1».mp.bind MP.calibrated) = (some (.deviates none)) := by decide
theorem «2002두1922-1_literal_fails» : literal «2002두1922-1» ≠ Verdict.noDeny := by decide
theorem «2002두1922-1_calibrated» : calibrated «2002두1922-1» = Verdict.noDeny := by decide

theorem «2005두14257-3_price_literal» : («2005두14257-3».mp.bind MP.literal) = (some (.deviates none)) := by decide
theorem «2005두14257-3_price_calibrated» : («2005두14257-3».mp.bind MP.calibrated) = (some (.deviates none)) := by decide
theorem «2005두14257-3_literal_fails» : literal «2005두14257-3» ≠ Verdict.noDeny := by decide
theorem «2005두14257-3_calibrated» : calibrated «2005두14257-3» = Verdict.noDeny := by decide

theorem «2005두9415-2_price_literal_fails» : («2005두9415-2».mp.bind MP.literal) ≠ (some .withinMarket) := by decide
theorem «2005두9415-2_price_calibrated» : («2005두9415-2».mp.bind MP.calibrated) = (some .withinMarket) := by decide
theorem «2005두9415-2_literal_fails» : literal «2005두9415-2» ≠ Verdict.noDeny := by decide
theorem «2005두9415-2_calibrated» : calibrated «2005두9415-2» = Verdict.noDeny := by decide

theorem «2006두1647-2_price_literal_fails» : («2006두1647-2».mp.bind MP.literal) ≠ (some .withinMarket) := by decide
theorem «2006두1647-2_price_calibrated» : («2006두1647-2».mp.bind MP.calibrated) = (some .withinMarket) := by decide
theorem «2006두1647-2_literal_fails» : literal «2006두1647-2» ≠ Verdict.noDeny := by decide
theorem «2006두1647-2_calibrated» : calibrated «2006두1647-2» = Verdict.noDeny := by decide

theorem «2014두4719-3_price_literal_fails» : («2014두4719-3».mp.bind MP.literal) ≠ (some .withinMarket) := by decide
theorem «2014두4719-3_price_calibrated» : («2014두4719-3».mp.bind MP.calibrated) = (some .withinMarket) := by decide
theorem «2014두4719-3_literal_fails» : literal «2014두4719-3» ≠ Verdict.noDeny := by decide
theorem «2014두4719-3_calibrated» : calibrated «2014두4719-3» = Verdict.noDeny := by decide

theorem «2010두19294-1-(2)_literal_fails» : literal «2010두19294-1-(2)» ≠ Verdict.noDeny := by decide
theorem «2010두19294-1-(2)_calibrated» : calibrated «2010두19294-1-(2)» = Verdict.noDeny := by decide

theorem «2014두40517-1_price_literal_fails» : («2014두40517-1».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «2014두40517-1_price_calibrated» : («2014두40517-1».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «2014두40517-1_literal_fails» : literal «2014두40517-1» ≠ Verdict.noDeny := by decide
theorem «2014두40517-1_calibrated» : calibrated «2014두40517-1» = Verdict.noDeny := by decide

theorem «2013두10335-1_price_literal_fails» : («2013두10335-1».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «2013두10335-1_price_calibrated» : («2013두10335-1».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «2013두10335-1_literal_fails» : literal «2013두10335-1» ≠ Verdict.noDeny := by decide
theorem «2013두10335-1_calibrated» : calibrated «2013두10335-1» = Verdict.noDeny := by decide

end Calibration
end VJK.CIT52.Full
