import VerifiedJudgeKr.VAT.TaxBase

/-!
# 부가가치세 과세표준(공급가액) 보정용 판례 (2000~2014년 선고)

`scripts/vat29/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.TaxBase.Calibration

open Verdict

/-- 99두7876-1 (선고 20010130). 감정평가법인의 감정평가액이라도 적정한 감정방법에 따른 공정하고 합리적인 것이어야 시행령 제48조의2 제4항 제3호의 실지거래가액으로 볼 수 있다. 원고가 의뢰한 감정은 고급자재 투입비용을 인정하지 않고 복성식평가법을 써 시가를 적정하게 반영하지 못했고 분양가격의 절반 정도여서 이를 받아들이지 않은 원심을 지지하였다. -/
def «99두7876-1» : Facts := { date := 19951228, kind := some .landBuilding, appraisalExists := some true, appraisalSound := some false }

/-- 99두12229-1 (선고 20010629). 이 사건 연체료는 공사용역과 대가관계에 있는 금전이라고 볼 수 없어 부가가치세의 과세표준에 포함되지 않는다는 원심 판단을 정당하다고 하였다. 과세관청의 이 사건 처분도 연체료가 과세표준이 아님을 전제로 매입세액을 공제하지 않은 것이다. -/
def «99두12229-1» : Facts := { date := 19981227, kind := some .consideration, authorityIncludes := false, nature := some .lateInterest }

/-- 99두8169-1 (선고 20010727). 금전 이외의 대가를 받은 경우 과세표준은 받은 현물의 가액이 아니라 공급한 용역의 시가이고 시가는 정상적인 거래에서 형성된 객관적 교환가격이다. 협찬품 고지방송의 시가는 프로그램광고료에서 방송물 제작비 상당을 뺀 방송순서전파료에 국한되므로 이를 초과하는 부과처분은 위법하다는 원심을 지지하였다(과세관청 상고 기각). 과세관청이 프로그램광고료 수준을 기준으로  -/
def «99두8169-1» : Facts := { date := 19951229, kind := some .nonMonetary, method := some .comparable, goods := some false, valuationSound := some false }

/-- 2000두369-1 (선고 20011009). 국고보조금 제외 규정은 사업자가 보조사업의 수행자로서 재화·용역을 공급하고 국고보조금을 받은 경우에 적용된다. 원고는 보조사업 수행자인 추진위원회로부터 공사를 도급받아 대가를 받은 자에 불과하므로 대금의 재원이 국고보조금이라는 이유만으로 과세표준에서 제외할 수 없다고 하여, 제외된다고 본 원심을 파기환송하였다. -/
def «2000두369-1» : Facts := { date := 19970520, kind := some .subsidy, fundedBySubsidy := some true, supplierIsGrantee := some false, linkedToSupply := some true }

/-- 2000두8875-1 (선고 20020426). 영업주임은 독립된 사업자가 아니라 실질적으로 원고의 종업원이고 담당 고객별 매출액의 25%를 지급한 돈은 성과급 형태의 보수일 뿐 과세표준에 포함하지 않는 봉사료로 볼 수 없다는 원심을 지지하였다. -/
def «2000두8875-1» : Facts := { date := 19981227, kind := some .consideration, nature := some .tip, tipStated := some true, tipPaid := some true, tipIsWage := some true }

/-- 2001두3105-2 (선고 20030110). 수질개선부담금은 먹는물관리법상 제조업자가 부담하는 것이고 도·소매상이 부담할 것이 아니므로, 이를 판매대금에 덧붙여 받은 것은 자신의 경제적 부담을 전가한 것으로서 재화 공급의 대가에 해당하여 과세표준에 포함된다는 원심을 지지하였다. -/
def «2001두3105-2» : Facts := { date := 19981227, kind := some .consideration, nature := some .costPass, customerBurden := some false }

/-- 2001두10707-1 (선고 20030411). 실제 사용량이 아니라 점포 면적에 비례한 일정액 관리비로 징수하였고, 추가 징수분도 자가계량기와 자체 기준으로 산정하였으며, 요금 전액을 용역 원가에 산입하고 매입세액으로 공제받은 점 등에 비추어 납부 대행이 아니라 관리용역과 대가관계가 있다고 본 원심을 지지하였다. -/
def «2001두10707-1» : Facts := { date := 20030411, kind := some .consideration, nature := some .costPass, separatelyCollected := some false, atCost := some false }

/-- 2001두6586-1 (선고 20030425). 에누리액은 품질·수량·인도·결제 기타 공급조건에 따라 정해지면 충분하고 발생 시기가 공급시기 전으로 한정되지 않는다. 이 사건 할인액은 서비스 가입이라는 공급조건에 따라 통상의 공급가액에서 직접 공제한 금액으로 에누리액이고, 상당 부분이 공급 후에 정해졌어도 미수금 결제와 관련한 할인액이 아니라고 본 원심을 지지하였다(과세관청 상고 기각). -/
def «2001두6586-1» : Facts := { date := 20030425, kind := some .reduction, reduction := some .priceCut, tiedToTerms := some true, afterSupply := some true }

/-- 2002두1892-1 (선고 20030905). 특수관계 회사가 총 급유물량의 50%를 넘게 차지하고 할인율 10%가 과다하지 않으며 차등가격으로도 적정 수준을 넘는 이윤을 얻은 점 등에 비추어 부당하게 낮은 대가를 받은 경우가 아니라는 원심을 지지하였다(과세관청 상고 기각). -/
def «2002두1892-1» : Facts := { date := 19930101, kind := some .lowPrice, method := some .comparable, goods := some false, related := some true, gratuitous := some false, undulyLow := some false }

/-- 2002두4051-4 (선고 20030905). 금전 이외의 대가를 받은 경우이므로 과세표준은 용역의 시가, 즉 공사비 총액이고 그에 포함된 부가가치세도 시가에 포함된다. 다른 회사와 국가 사이의 화해만으로 공사비가 과다책정되었다고 단정할 수 없다고 하여, 공사비 총액을 기초로 한 과세표준 산정을 정당하다고 본 원심을 지지하였다. -/
def «2002두4051-4» : Facts := { date := 20030905, kind := some .nonMonetary, method := some .cost, goods := some false, valuationSound := some true, reclamation := some true }

/-- 2002두1922-2 (선고 20030923). 특수관계 회사가 총 급유량의 50%를 넘게 차지하고 할인율 10%가 과다하지 않으며 차등가격으로도 적정 수준을 넘는 이윤을 얻은 점 등에 비추어 구 부가가치세법 제13조 제1항 제3호의 부당하게 낮은 대가를 받은 경우가 아니라는 원심을 지지하였다(과세관청 상고 기각). -/
def «2002두1922-2» : Facts := { date := 19930101, kind := some .lowPrice, method := some .comparable, goods := some false, related := some true, gratuitous := some false, undulyLow := some false }

/-- 2002두1588-3 (선고 20040923). 세 거래는 합리적인 경제인으로서 행하기 어려운 비정상적 거래이고 과세관청이 정한 시가는 특수관계 없는 기업 사이의 거래가격으로 객관적 교환가치이다. 부당하게 낮은 대가로 공급한 경우 시가와의 매출차액은 신고하여야 할 영세율 과세표준에 미달하게 신고한 것이어서 영세율과세표준신고불성실가산세가 적법하다는 원심을 지지하였다. -/
def «2002두1588-3» : Facts := { date := 19960101, kind := some .lowPrice, method := some .comparable, goods := some true, related := some true, gratuitous := some false, undulyLow := some true, comparableExists := some true, valuationSound := some true }

/-- 2002두1588-6 (선고 20040923). 같은 기간 다른 회사가 과세관청이 인정한 시가보다 낮은 가격으로 공급한 사례가 있는 점 등에 비추어 1996년 5월 공급가격은 시가보다 현저하게 낮다고 보기 부족하여 부당행위계산이 아니라는 원심을 지지하였다(과세관청 상고 기각). -/
def «2002두1588-6» : Facts := { date := 19960501, kind := some .lowPrice, method := some .comparable, goods := some true, related := some true, gratuitous := some false, undulyLow := some false }

/-- 2004두11299-2 (선고 20050909). 금전으로 대가를 받는 경우 과세표준은 부가가치세를 제외한 그 대가이므로 골프회원권을 다시 양도하는 경우 과세표준은 양도대금 총액이고 그 속에 입회보증금 상당액이 포함되어 있어도 같다고 하여, 양도대금 전액을 과세표준으로 한 처분을 적법하다고 본 원심을 지지하였다. -/
def «2004두11299-2» : Facts := { date := 20050909, kind := some .consideration, nature := some .price, received := some true }

/-- 2006두18522-4 (선고 20070906). 원고가 매체사용료를 세금계산서 발행금액과 상계하는 방법으로 지급받고도 매출을 누락하였다는 원심의 사실인정은 수긍하였다. 그러나 직접 광고용역을 제공하였다는 것과 타인에게 전광판을 이용하게 하고 매체사용료만 받았다는 것은 양립할 수 없으므로 매체사용료를 가산하는 이상 양립할 수 없는 광고용역 매출액은 감액되어야 하는데, 원심이 이중 산입 여부를 심리·판단하지 -/
def «2006두18522-4» : Facts := { date := 19970101, kind := some .consideration, nature := some .price, received := some true, overlapClaimed := some true }

/-- 2007두9778-1 (선고 20070906). 공공요금도 공급과 대가관계가 있는지에 따라 과세표준 포함 여부가 정해지고, 거래상대방이 부담하는 공공요금을 대가와 구분하여 편의상 함께 받아 납부를 대행한 것에 불과하면 대가관계가 없다. 원고는 관리용역비와 전기·가스요금을 구분 징수하였고 실제 사용량 또는 전체 사용량의 면적 비례로 산정하였으며 수수료 등을 더하지 않았으므로 납부 대행이고, 매입세액으로 공 -/
def «2007두9778-1» : Facts := { date := 20070906, kind := some .consideration, nature := some .costPass, customerBurden := some true, separatelyCollected := some true, atCost := some true }

/-- 2005두4755-6 (선고 20071115). 중도해지된 경우 임차인이 렌탈자산을 반환하지 않고 미도래 렌탈료와 물건양도금액의 현재가치 할인액을 지급한다는 것은 렌탈회사가 더 이상 반환을 요구하지 않는다는 뜻이어서 실질적으로 렌탈자산의 소유권이 양도된 것이므로 그 금액은 렌탈자산의 공급대가라는 원심을 지지하였다. -/
def «2005두4755-6» : Facts := { date := 19940301, kind := some .consideration, nature := some .damages, inExchange := some true }

/-- 2008두11211-1 (선고 20080925). 게임업자가 공급하는 것은 게임기 이용 용역뿐이고 상품권은 게임의 우연한 결과에 따라 부수적으로 주는 경품으로 장려금적 성격이 있다고 볼 여지가 있으며 부가가치세에는 비용 공제 개념이 없으므로, 투입 총금액에서 상품권 가액을 공제할 수 없다는 원심을 지지하였다. -/
def «2008두11211-1» : Facts := { date := 20061229, kind := some .reduction, reduction := some .incentive }

/-- 2006두11620-7 (선고 20081211). 부당하게 낮은 대가로 부동산을 임대한 경우 시가는 특수관계 없는 자와의 정상적인 거래에서 형성되는 가격이 기준이나 그런 거래 실례가 없으면 공신력 있는 감정기관의 감정가액도 시가로 볼 수 있다. 기업은행에 대한 임대 사례는 일반적으로 거래된 시가라고 단정할 수 없어 시가가 불분명한 경우이므로 감정가액을 시가로 본 원심을 지지하고 과세관청의 상고를 기각하였다 -/
def «2006두11620-7» : Facts := { date := 20081211, kind := some .lowPrice, method := some .comparable, goods := some false, related := some true, gratuitous := some false, undulyLow := some true, comparableExists := some false, valuationSound := some false }

/-- 2006두2565-1 (선고 20081224). 복권판매대행 용역의 과세표준은 그 대가로 받은 판매대행수수료 상당액이다. 원고와 중간도매상 사이의 계약이 판매대행 용역의 위탁이 아니라 단순한 복권판매계약이라면 과세표준은 중간도매상에 대한 판매가액과 재단 인수가액의 차액이 되는데, 원심이 계약의 성질을 충분히 심리하지 않고 액면가와 인수가액의 차액 전부를 대가로 보았다고 하여 파기환송하였다(대법원 방향은  -/
def «2006두2565-1» : Facts := { date := 20081224, kind := some .consideration, nature := some .price }

/-- 2007두10389-7 (선고 20090709). 금전 이외의 대가를 받은 경우 과세표준은 받은 현물의 가액이 아니라 공급한 용역의 시가이므로, 과세관청이 협찬품의 가액을 기준으로 협찬품 광고게재 용역의 과세표준을 산정한 것은 위법하다는 원심을 지지하였다(과세관청 상고 기각). -/
def «2007두10389-7» : Facts := { date := 20001228, kind := some .nonMonetary, method := some .receivedValue, goods := some false, valuationSound := some false }

/-- 2007두7505-1 (선고 20090924). 지료의 연수익률이 공시지가 기준 0.57~0.81%로 정기예금이자율에 비해 현저히 낮아 부가가치세 부담을 부당하게 감소시킨 것이고, 원고가 든 인접 토지 임대사례는 유사 거래사례가 아니다. 2003. 1. 1. 시행 시행령을 준용하여 법인세법 시행령 제89조 제4항 제1호의 방식으로 산정한 금액은 인근 유사토지의 실제 임대사례가 없는 이 사건에서 객관적이고 -/
def «2007두7505-1» : Facts := { date := 19990101, kind := some .lowPrice, method := some .formula, goods := some false, related := some true, gratuitous := some false, undulyLow := some true, comparableExists := some false, valuationSound := some true }

/-- 2008두12986-1 (선고 20110513). 원고는 대행사업비를 총액으로 일괄 지급받아 전체를 수입으로 회계처리하였고 인건비 대상 직원도 원고 소속이다. 시설비·인건비·경비는 광역시를 위하여 지출을 대행하는 것이 아니라 용역 수행 과정에서 원고의 계산으로 지출하는 것이므로 대행사업비 전체가 용역의 대가로서 과세표준이 되고, 예산 승인 등 통제를 받는다는 사정만으로 대가관계를 부정할 수 없다는 원심을  -/
def «2008두12986-1» : Facts := { date := 20060208, kind := some .consideration, nature := some .costPass, customerBurden := some false, separatelyCollected := some false }

/-- 2008두18939-1 (선고 20110630). 금전 이외의 대가를 받는 경우이므로 각 과세기간별로 그 과세기간에 실제로 공급한 토지임대용역 중 휴게소 등과 대가관계가 있는 부분의 시가를 합산하여야 한다. 이와 달리 이전받기로 한 휴게소 등의 신축원가 중 과세기간 대응분을 합산한 처분은 위법하다고 하여 원심 결론을 유지하였다(과세관청 상고 기각). -/
def «2008두18939-1» : Facts := { date := 20010101, kind := some .nonMonetary, method := some .receivedValue, goods := some false, valuationSound := some false }

/-- 2009두10901-1 (선고 20110825). 세관장이 부가가치세를 징수한 경우 공급자는 원래의 공급가액에서 수입에 대한 과세표준 해당액을 공제한 금액을 합계표의 공급가액으로 적어야 한다. 받은 대가 합계액과 수입 과세표준 합계액이 같아 적어야 할 공급가액은 0원인데 2,682,733,000원으로 적었으므로 공급가액을 사실과 다르게 기재한 경우라고 하여, 처분이 위법하다고 본 원심을 파기환송하였다. -/
def «2009두10901-1» : Facts := { date := 20030101, kind := some .consideration, authorityIncludes := false, nature := some .importBase, customsCollected := some true }

/-- 2011두8178-1 (선고 20130411). 에누리액에는 공급조건에 따라 공급이 이루어지지 않았음을 이유로 공급 후에 당초 공급가액에서 차감되는 금액도 포함된다. 유치권 행사로 임대용역을 제대로 공급하지 못해 면제한 차임 2,010만 원은 에누리액이고 면제합의일이 속하는 2005년 제2기 공급가액에서 차감되어야 하므로 이를 포함한 처분 부분은 위법하다고 하여 원심을 파기환송하였다. -/
def «2011두8178-1» : Facts := { date := 20050915, kind := some .reduction, reduction := some .priceCut, tiedToTerms := some true, afterSupply := some true, taxPeriod := some 20052, adjustDate := some 20051130 }

/-- 2011두8178-2 (선고 20130411). 이 차임도 에누리액이지만 면제합의일인 2006. 12. 20.이 속하는 2006년 제2기의 총공급가액에서 차감되어야 한다고 하여, 2005년 제2기 처분 중 이 부분에 관한 원고의 상고이유는 받아들이지 않았다. -/
def «2011두8178-2» : Facts := { date := 20050901, kind := some .reduction, reduction := some .priceCut, tiedToTerms := some true, afterSupply := some true, taxPeriod := some 20052, adjustDate := some 20061220 }

/-- 2011두8178-3 (선고 20130411). 보증금 잔액은 임차인의 원상회복의무 이행에 갈음하여 손해배상금 명목으로 받은 것이고 원고 등이 임차인에게 철거용역을 제공한 바도 없으므로 이를 2007년 제1기 과세표준에 포함한 처분은 위법하다는 원심을 지지하였다(과세관청 상고 기각). -/
def «2011두8178-3» : Facts := { date := 20070410, kind := some .consideration, nature := some .damages, inExchange := some false }

theorem «99두7876-1_ok» : calibrated «99두7876-1» = lawful := by decide
theorem «99두12229-1_ok» : calibrated «99두12229-1» = lawful := by decide
theorem «99두8169-1_ok» : calibrated «99두8169-1» = unlawful := by decide
theorem «2000두369-1_ok» : calibrated «2000두369-1» = lawful := by decide
theorem «2000두8875-1_ok» : calibrated «2000두8875-1» = lawful := by decide
theorem «2001두3105-2_ok» : calibrated «2001두3105-2» = lawful := by decide
theorem «2001두10707-1_ok» : calibrated «2001두10707-1» = lawful := by decide
theorem «2001두6586-1_ok» : calibrated «2001두6586-1» = unlawful := by decide
theorem «2002두1892-1_ok» : calibrated «2002두1892-1» = unlawful := by decide
theorem «2002두4051-4_ok» : calibrated «2002두4051-4» = lawful := by decide
theorem «2002두1922-2_ok» : calibrated «2002두1922-2» = unlawful := by decide
theorem «2002두1588-3_ok» : calibrated «2002두1588-3» = lawful := by decide
theorem «2002두1588-6_ok» : calibrated «2002두1588-6» = unlawful := by decide
theorem «2004두11299-2_ok» : calibrated «2004두11299-2» = lawful := by decide
theorem «2006두18522-4_ok» : calibrated «2006두18522-4» = undetermined := by decide
theorem «2007두9778-1_ok» : calibrated «2007두9778-1» = unlawful := by decide
theorem «2005두4755-6_ok» : calibrated «2005두4755-6» = lawful := by decide
theorem «2008두11211-1_ok» : calibrated «2008두11211-1» = lawful := by decide
theorem «2006두11620-7_ok» : calibrated «2006두11620-7» = unlawful := by decide
theorem «2006두2565-1_ok» : calibrated «2006두2565-1» = undetermined := by decide
theorem «2007두10389-7_ok» : calibrated «2007두10389-7» = unlawful := by decide
theorem «2007두7505-1_ok» : calibrated «2007두7505-1» = lawful := by decide
theorem «2008두12986-1_ok» : calibrated «2008두12986-1» = lawful := by decide
theorem «2008두18939-1_ok» : calibrated «2008두18939-1» = unlawful := by decide
theorem «2009두10901-1_ok» : calibrated «2009두10901-1» = lawful := by decide
theorem «2011두8178-1_ok» : calibrated «2011두8178-1» = unlawful := by decide
theorem «2011두8178-2_ok» : calibrated «2011두8178-2» = lawful := by decide
theorem «2011두8178-3_ok» : calibrated «2011두8178-3» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «99두7876-1_literal_fails» : literal «99두7876-1» ≠ lawful := by decide
theorem «99두12229-1_literal_fails» : literal «99두12229-1» ≠ lawful := by decide
theorem «99두8169-1_literal» : literal «99두8169-1» = unlawful := by decide
theorem «2000두369-1_literal_fails» : literal «2000두369-1» ≠ lawful := by decide
theorem «2000두8875-1_literal_fails» : literal «2000두8875-1» ≠ lawful := by decide
theorem «2001두3105-2_literal» : literal «2001두3105-2» = lawful := by decide
theorem «2001두10707-1_literal» : literal «2001두10707-1» = lawful := by decide
theorem «2001두6586-1_literal_fails» : literal «2001두6586-1» ≠ unlawful := by decide
theorem «2002두1892-1_literal» : literal «2002두1892-1» = unlawful := by decide
theorem «2002두4051-4_literal» : literal «2002두4051-4» = lawful := by decide
theorem «2002두1922-2_literal» : literal «2002두1922-2» = unlawful := by decide
theorem «2002두1588-3_literal» : literal «2002두1588-3» = lawful := by decide
theorem «2002두1588-6_literal» : literal «2002두1588-6» = unlawful := by decide
theorem «2004두11299-2_literal» : literal «2004두11299-2» = lawful := by decide
theorem «2006두18522-4_literal_fails» : literal «2006두18522-4» ≠ undetermined := by decide
theorem «2007두9778-1_literal_fails» : literal «2007두9778-1» ≠ unlawful := by decide
theorem «2005두4755-6_literal» : literal «2005두4755-6» = lawful := by decide
theorem «2008두11211-1_literal» : literal «2008두11211-1» = lawful := by decide
theorem «2006두11620-7_literal» : literal «2006두11620-7» = unlawful := by decide
theorem «2006두2565-1_literal_fails» : literal «2006두2565-1» ≠ undetermined := by decide
theorem «2007두10389-7_literal» : literal «2007두10389-7» = unlawful := by decide
theorem «2007두7505-1_literal_fails» : literal «2007두7505-1» ≠ lawful := by decide
theorem «2008두12986-1_literal» : literal «2008두12986-1» = lawful := by decide
theorem «2008두18939-1_literal» : literal «2008두18939-1» = unlawful := by decide
theorem «2009두10901-1_literal» : literal «2009두10901-1» = lawful := by decide
theorem «2011두8178-1_literal_fails» : literal «2011두8178-1» ≠ unlawful := by decide
theorem «2011두8178-2_literal» : literal «2011두8178-2» = lawful := by decide
theorem «2011두8178-3_literal» : literal «2011두8178-3» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("99두7876-1", «99두7876-1», lawful),
  ("99두12229-1", «99두12229-1», lawful),
  ("99두8169-1", «99두8169-1», unlawful),
  ("2000두369-1", «2000두369-1», lawful),
  ("2000두8875-1", «2000두8875-1», lawful),
  ("2001두3105-2", «2001두3105-2», lawful),
  ("2001두10707-1", «2001두10707-1», lawful),
  ("2001두6586-1", «2001두6586-1», unlawful),
  ("2002두1892-1", «2002두1892-1», unlawful),
  ("2002두4051-4", «2002두4051-4», lawful),
  ("2002두1922-2", «2002두1922-2», unlawful),
  ("2002두1588-3", «2002두1588-3», lawful),
  ("2002두1588-6", «2002두1588-6», unlawful),
  ("2004두11299-2", «2004두11299-2», lawful),
  ("2006두18522-4", «2006두18522-4», undetermined),
  ("2007두9778-1", «2007두9778-1», unlawful),
  ("2005두4755-6", «2005두4755-6», lawful),
  ("2008두11211-1", «2008두11211-1», lawful),
  ("2006두11620-7", «2006두11620-7», unlawful),
  ("2006두2565-1", «2006두2565-1», undetermined),
  ("2007두10389-7", «2007두10389-7», unlawful),
  ("2007두7505-1", «2007두7505-1», lawful),
  ("2008두12986-1", «2008두12986-1», lawful),
  ("2008두18939-1", «2008두18939-1», unlawful),
  ("2009두10901-1", «2009두10901-1», lawful),
  ("2011두8178-1", «2011두8178-1», unlawful),
  ("2011두8178-2", «2011두8178-2», lawful),
  ("2011두8178-3", «2011두8178-3», unlawful)
]

end VJK.VAT.TaxBase.Calibration
