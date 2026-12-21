import VerifiedJudgeKr.VAT.TaxBase

/-!
# 부가가치세 과세표준(공급가액) 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/vat29/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.TaxBase.Validation

open Verdict

/-- 2013두19615-1 (선고 20151223). 파기환송. 원심은 원고와 대리점 사이에 보조금만큼 할인 판매하기로 하는 약정이 있다고 보기 어렵다고 보아 에누리액이 아니라 공급가액에 포함된다고 판단했으나, 대법원은 대리점이 보조금 지원 요건을 갖춘 가입자에게 보조금 상당액만큼 할인 판매하는 것을 조건으로 단말기 공급가액에서 보조금 상당액을 감액하여 결제하기로 하는 약정이 있었고 보조금 상당액은 공급가액에 -/
def «2013두19615-1» : Facts := { date := 20130606, kind := some .reduction, reduction := some .priceCut, tiedToTerms := some true }

/-- 2014두144-1 (선고 20160623). 상고기각. 원심은 위탁매매관계에서 상품구매자가 할인쿠폰 등에 의하여 할인된 가격을 상품의 대가로 지급했고 할인액은 상품의 판매가격 자체를 인하한 것으로서 공급조건에 따라 통상의 상품가격에서 직접 공제되는 에누리액이라고 보아, 할인액의 실질을 홈쇼핑업체가 구매자를 대신하여 지급한 판매대금으로 본 과세처분이 위법하다고 판단했고 대법원은 이를 수긍함. 판매수수료 -/
def «2014두144-1» : Facts := { date := 20060101, kind := some .reduction, reduction := some .priceCut, tiedToTerms := some true, afterSupply := some false }

/-- 2014두298-1 (선고 20160623). 상고기각. 원심은 공제액이 용역계약상 '판매회원은 프로모션에 동의하고 할인금액만큼 상품판매 가격을 인하한다'는 용역제공의 조건에 따라 서비스 이용료에서 직접 공제되는 에누리액이고, 공제액의 발생 근거·적용사유·공제 액수 등에 관한 사전적 합의가 있었다고 보아, 이를 원고가 구매회원을 대신해 지급한 판매대금 내지 판매촉진비로 본 처분이 위법하다고 판단했고 대 -/
def «2014두298-1» : Facts := { date := 20060101, kind := some .reduction, reduction := some .priceCut, tiedToTerms := some true, afterSupply := some false }

/-- 2015두58959-1 (선고 20160826). 전원합의체, 파기환송. 원심은 쟁점금액이 1차 거래 이후 제공되는 장려금 또는 이와 유사한 금액으로서 2차 거래의 공급가액에 포함된다고 보아 경정거부처분이 적법하다고 했으나, 다수의견은 포인트·증정 상품권은 사전 약정에 따라 할인받을 수 있는 지위를 수치화한 것에 불과하고 그에 따른 공제액은 미리 정해진 결제 조건에 따라 공급가액을 직접 공제·차감한 에누리 -/
def «2015두58959-1» : Facts := { date := 20090101, kind := some .reduction, reduction := some .priceCut, tiedToTerms := some true, afterSupply := some false }

/-- 2017두55329-1 (선고 20180125). 파기환송. 과세관청은 보상액을 과세표준에 가산한 것이 아니라, 원고가 철도이용객에게 제공하는 서비스 비용을 국가가 대신 부담한 것(비과세대상 용역의 공급대가·수입금액)으로 보아 공통매입세액 안분에 반영했음. authority_position은 '공급의 대가로 보았다'는 뜻에서 include로 적었으나 과세표준 산입 처분은 아님에 유의. 원심은 보상액을 비과 -/
def «2017두55329-1» : Facts := { date := 20080701, kind := some .subsidy, fundedBySubsidy := some true, supplierIsGrantee := some true, linkedToSupply := some false }

/-- 2016두48362-2 (선고 20180426). 대법원은 가맹본부가 월 매출총이익 중 가맹정산금을 제외하고 수취하는 금액은 원칙적으로 가맹용역의 대가이고, 가맹점사업자를 대신하여 유지보수업체로 하여금 시설물을 유지보수하게 한 것도 가맹용역 공급의 일환이며, 공제되는 유지보수비는 이익배분의 성격을 가지므로 가맹정산금 계산 시 공제한 유지보수비도 가맹용역의 금전적 대가에 가산해야 한다고 봄. 유지보수비를 매 -/
def «2016두48362-2» : Facts := { date := 20080101, kind := some .consideration, nature := some .price, received := some true }

/-- 2016두48362-3 (선고 20180426). 파기환송. 원심은 가맹본부가 위탁가맹점사업자들에게 유지보수 및 임대 용역과 전기를 공급했다고 보아 그 대가 상당액을 과세표준에 포함해야 한다고 했으나, 대법원은 유지보수비 등은 이익배분의 성격을 가진 것으로서 위탁판매수수료 산정 시의 차감 항목에 불과하고, 가맹본부가 유지보수비 등과 관련하여 별도의 재화·용역을 공급한다거나 그 차감 항목이 그 대가에 해당한 -/
def «2016두48362-3» : Facts := { date := 20080101, kind := some .consideration, nature := some .price, received := some false }

/-- 2016두48362-4 (선고 20180426). 파기환송. 과세관청은 위탁가맹점사업자들이 수수료에서 유지보수비 등을 공제함으로써 그만큼 매출액을 누락했다고 보았으나, 대법원은 위탁가맹계약의 경우 가맹점사업자가 제공하는 위탁판매용역의 대가는 원칙적으로 이익배분액과 유지보수비 등을 공제하는 산정방식에 따른 금액으로 보아야 한다고 하여 차감 전 금액을 과세표준에 포함해야 한다는 원심 판단을 배척함. 나머지 원 -/
def «2016두48362-4» : Facts := { date := 20080701, kind := some .consideration, nature := some .price, received := some false }

/-- 2018두57063-1 (선고 20190228). 파기환송. 원고는 전기요금을 포함해 신고·납부한 뒤 대납 전기요금의 매입세액 공제를 구하는 경정청구를 했고 과세관청은 세금계산서가 폐업자와의 거래에 관한 것이고 공급시기 뒤에 발급되었다는 이유로 거부함(결과적으로 전기요금이 과세표준에 포함된 상태 유지). 원심은 전기요금 대납업무가 건물 신축회사로부터 받기로 한 도급관리비와 대가관계에 있다는 등의 이유로 전 -/
def «2018두57063-1» : Facts := { date := 20110101, kind := some .consideration, nature := some .costPass, customerBurden := some true, separatelyCollected := some true, atCost := some true }

/-- 2017두61119-1 (선고 20190910). 파기환송. 원심은 위약금 등이 공급대가가 아니라 계약을 위반한 이용자로부터 받은 위약금에 불과하여 공급가액이 아니라고 했으나, 대법원은 약정에 따른 요금 등 할인은 중도 해지를 해제조건으로 하는 조건부 할인이고 위약금 등은 할인받은 금액의 반환(할인받은 금액 중 일부를 추가로 납부하는 금액)이므로 명목이 위약금이라도 전체적으로 원고의 재화 또는 용역 공급의 -/
def «2017두61119-1» : Facts := { date := 20110701, kind := some .consideration, nature := some .damages, inExchange := some true }

/-- 2019두43238-1 (선고 20200116). 상고기각. 원심은 원고가 고객으로부터 통신요금을 지급받았으므로 그 전부가 공급가액이고, 포인트 적립·사용에 관한 약정 내용은 이동통신 용역의 공급조건과 아무런 관련이 없으며, 포인트는 유통성이 없고 현금과 동일한 금전적 가치가 있다고 평가하기 어려워 적립대금을 운영사에 지급하고 포인트를 적립하게 한 것만으로 통신요금 중 일정액을 고객에게 반환했다고 볼 수  -/
def «2019두43238-1» : Facts := { date := 20110701, kind := some .reduction, reduction := some .incentive }

/-- 2017두72935-2 (선고 20200625). 상고기각. 원심은 '그 판시와 같은 이유로' 롤링커미션은 원고가 정켓들에게 반드시 지급해야 하는 돈이므로 지급하지 않았다고 보기 어렵고, 모집수수료 중 롤링커미션 해당 부분은 법인세와 부가가치세의 과세표준에 포함될 수 없다고 판단했고, 대법원은 지급 사실을 다투는 상고이유는 사실인정을 다투는 것이어서 적법한 상고이유가 아니며 원심 판단도 정당하다고 함. 대 -/
def «2017두72935-2» : Facts := { date := 20111230, kind := some .consideration }

/-- 2017두69977-1 (선고 20210708). 파기환송(원고 1 패소 부분). 원심은 임대용역의 시가를 임차 법인이 받은 전대료 상당액으로 보아 부가가치세·종합소득세 부과처분이 적법하다고 했으나, 대법원은 임차 법인이 종전과 달리 시설보수·유지업무, 세금·공과금, 세입자 분쟁 해결과 책임을 부담하기로 약정했고 약정 임대료는 이러한 비용과 책임이 고려된 것으로 보이므로, 그에 대한 고려 없이 전대료가 종 -/
def «2017두69977-1» : Facts := { date := 20080901, kind := some .lowPrice, method := some .comparable, goods := some false, related := some true, gratuitous := some false, valuationSound := some false }

/-- 2017두51983-1 (선고 20220127). 원고 상고 기각. 원심은 건축물 소유권을 무상으로 이전받는 것은 실질적으로 토지 임대료의 일부를 후불로 지급받는 것이라고 보아, 금전으로 받은 토지사용료만을 기초로 과세표준을 산정해야 한다는 원고 주장을 배척했고 대법원은 이를 수긍함. 금전이 아닌 건축물 소유권 이전(금전 외의 대가)의 대가관계 인정 여부 쟁점이며, 그 시가 산정방식은 쟁점 2로 따로 적음 -/
def «2017두51983-1» : Facts := { date := 20080101, kind := some .consideration, nature := some .price, received := some true }

/-- 2017두51983-2 (선고 20220127). 피고 상고 기각(이 부분). 과세관청은 대가로 받을 건축물의 토지사용기간 만료 시점 시가(감정평가액)를 전체 토지사용기간으로 안분한 금액을 과세표준에 가산했음(받는 현물의 가액 기준이라 received_value로 적음. 그 가액 자체는 감정으로 평가). 원심은 금전으로 받은 토지사용료에 해당 과세기간 토지임대용역 중 건축물과 대가관계가 있는 부분의 시가를 -/
def «2017두51983-2» : Facts := { date := 20080101, kind := some .nonMonetary, method := some .receivedValue, goods := some false, valuationSound := some false }

/-- 2017두51983-4 (선고 20220127). 파기환송. 원심은 실시협약 단계에서 토지사용기간 만료 후 골프장 용도로 계속 사용할 것이 확정되지 않았고 원상회복 가능성도 있어 조성비를 선수임대료로 받았다고 볼 수 없다고 했으나, 대법원은 조성비 지출로 원고 토지의 가치가 현실적으로 증가했으므로 토지에 대한 자본적 지출이고 그 조성비 상당은 토지 임대에 대한 대가이며, 가치 증가는 골프장 공사 완료 시  -/
def «2017두51983-4» : Facts := { date := 20080101, kind := some .consideration, nature := some .price, received := some true }

/-- 2018두39027-2 (선고 20220127). 피고 상고 기각(이 부분). 원고가 건축물 신축가액 안분액으로 신고했다가 경정청구하자, 과세관청은 감정으로 평가한 건축물의 토지사용기간 만료 시 가액을 토지사용기간으로 안분한 금액에 금전 토지사용료를 합산하여 다시 산정하고 초과분만 감액함(받는 현물의 가액 기준이라 received_value로 적음). 원심은 금전으로 받은 토지사용료와 해당 과세기간 토지임 -/
def «2018두39027-2» : Facts := { date := 20080701, kind := some .nonMonetary, method := some .receivedValue, goods := some false, valuationSound := some false }

/-- 2018두39027-3 (선고 20220127). 원고 상고 기각. 원심은 건축물 소유권을 이전받기로 한 것은 실질적으로 토지 임대료의 일부를 후불로 지급받는 것이라고 보아, 금전으로 받은 토지사용료만을 기초로 과세표준을 정해야 한다는 원고 주장을 배척했고 대법원은 대가관계와 시가 개념에 관한 법리오해가 없다고 함. 금전 외의 대가의 대가관계 인정 여부 쟁점. -/
def «2018두39027-3» : Facts := { date := 20080701, kind := some .consideration, nature := some .price, received := some true }

/-- 2017두53170-1 (선고 20220831). 상고기각. 원심은 보조금이 이동통신용역의 일정 기간 이용을 조건으로 단말기 구입비용을 지원하기 위해 지급되는 것이라는 점에 원고와 이용자 사이에 의사 합치가 있었고, 원고가 대리점에 보조금을 지급함으로써 이용자가 대리점에 지급할 단말기 대금 일부를 대신 변제한 것이며, 보조금을 이동통신용역의 공급가액에서 직접 공제하기로 하는 의사 합치가 있었다고 보기 어렵 -/
def «2017두53170-1» : Facts := { date := 20080701, kind := some .reduction, reduction := some .incentive }

/-- 2022두33149-1 (선고 20221117). 파기환송이나 이 쟁점의 공급가액 판단은 납세자 주장대로임. 대법원은 포인트가 사전에 약정된 할인받을 지위를 수치화한 것이고, 고객은 포인트 상당액을 감액한 나머지 대금만 지급하고 단말기를 공급받았으므로 포인트 상당액은 원고(대리점)의 고객에 대한 단말기 공급가액에서 직접 공제되는 에누리액이라고 봄(원심도 같은 판단). 다만 같은 금액이 이동통신사업자의 원고 -/
def «2022두33149-1» : Facts := { date := 20120701, kind := some .reduction, reduction := some .priceCut, tiedToTerms := some true, afterSupply := some false, taxPeriod := some 20122 }

/-- 2019두58766-1 (선고 20230601). 피고 상고 기각. 원심은 업무 제휴 계약에 따라 1차 거래 시 포인트를 적립해 주고 2차 거래 시 적립된 포인트로 결제대금을 할인받을 수 있도록 한 것이고 제휴사와의 정산 시기·방법은 사업상 필요에 따라 달라질 수 있는 것이므로 2015두58959 전원합의체 판결의 법리가 적용되어 제휴사포인트 사용액은 에누리액이라고 판단했고 대법원은 이를 정당하다고 함.  -/
def «2019두58766-1» : Facts := { date := 20110701, kind := some .reduction, reduction := some .priceCut, tiedToTerms := some true, afterSupply := some false, taxPeriod := some 20112 }

/-- 2019두58766-3 (선고 20230601). 원고 상고 기각. 원심은 복지포인트 관련 거래를 실질적으로 보면 제휴사가 원고에게 복지포인트 사용액을 지급한 것은 고객이 원고로부터 공급받은 재화나 용역의 대가를 대납한 것으로 평가할 수 있다는 등의 이유로 에누리액이 아니라고 했고, 대법원은 이유 설시에 일부 부적절한 부분이 있지만 결론은 정당하다고 함. 복지포인트는 쇼핑몰 구매로 적립되지 않고 제휴사가  -/
def «2019두58766-3» : Facts := { date := 20110701, kind := some .reduction, reduction := some .priceCut, afterSupply := some false, taxPeriod := some 20112 }

/-- 2020두56780-1 (선고 20231228). 원심은 전세운임이 경상북도에 대한 열차 운행대행 용역의 대가여서 과세표준에 포함된다고 보았으나, 대법원은 전세운임이 변동비용 일부 보전 목적으로 교부된 보조금이고, 운임 매출액의 40%를 전세운임 한도로 돌려받는 구조이며, 운행 용역을 직접 공급받은 상대방은 철도이용자이므로 '용역의 공급과 직접 관련되지 아니하는 공공보조금'에 해당하여 과세표준에 포함되지  -/
def «2020두56780-1» : Facts := { date := 20231228, kind := some .subsidy, fundedBySubsidy := some true, supplierIsGrantee := some true, linkedToSupply := some false }

/-- 2022두49984-1 (선고 20241226). 원고가 대리점에 출고가격으로 단말기를 팔고 대리점이 보조금 상당액을 깎아 이용자에게 판 경우, 이용자가 원고에게 위약금을 직접 지급한 것은 단축급부이고 원고는 대리점과의 할인판매계약에 따라 정당하게 수령한 것이므로 단말기 공급대가로서 공급가액에 포함된다고 본 원심 결론을 지지하였다(공급자 지위 이전 합의가 있다는 원심 설시는 부적절하다고 지적). 과세기간은 -/
def «2022두49984-1» : Facts := { date := 20120101, kind := some .consideration, nature := some .damages, inExchange := some true }

/-- 2022두49984-2 (선고 20241226). 원심은 3면 계약으로 공급자 지위가 원고에게 이전되었다고 보아 이 부분 위약금도 원고의 단말기 공급대가라고 하였으나, 대법원은 원고가 제조사 유통 단말기 공급거래에 관여한 적이 없고 계약인수 합의를 인정하기 어려워(할부금 채권 양수로 볼 여지만 있음) 재화의 공급 없이 받은 이 부분 위약금은 공급가액에 포함될 수 없다고 하여 파기환송하였다. 해당 금액을 특 -/
def «2022두49984-2» : Facts := { date := 20120101, kind := some .consideration, nature := some .damages, inExchange := some false }

/-- 2023두34644-1 (선고 20250911). 원심은 용역 단위가 각 숙박계약의 중개행위이므로 초과할인액은 에누리가 아닌 장려금이라고 보아 경정거부처분을 적법하다고 하였으나, 대법원은 원고와 제휴점 사이에 정산기간 동안 총판매대금 기준 수수료에서 같은 기간 할인액을 일괄 공제하기로 하는 사전 합의가 있었고 여러 거래를 통산하여 공급조건이 정해졌으므로, 실제 공제된 할인 상당액은 해당 정산기간 총수수료를 -/
def «2023두34644-1» : Facts := { date := 20160101, kind := some .reduction, reduction := some .priceCut, tiedToTerms := some true, taxPeriod := some 20161 }

/-- 2024두33914-1 (선고 20260312). 원심은 발급사일일분담금이 국외원천 사업소득이더라도 원천세 상당액 역시 용역의 대가로서 과세표준에 포함된다고 보았으나, 대법원은 발급사일일분담금이 당연히 국내원천소득이라고 단정하기 어려우므로 이를 전제로 원천세 상당액을 공급가액에 일률적으로 포함시킬 수 없다고 하여 파기환송하면서, 적용될 조세조약, 분담금의 법적 성격, 원천징수의무 유무를 먼저 심리하라고 하 -/
def «2024두33914-1» : Facts := { date := 20120101, kind := some .consideration, nature := some .price }

/-- 2025두33035-1 (선고 20260722). 원심은 위 시행령 조항이 유효하다는 전제에서 제3자적립마일리지에 해당하는 타사 포인트 결제액을 과세표준에 포함시킨 경정거부처분을 적법하다고 보았으나, 대법원(전원합의체, 전원일치)은 2017년 개정 전 법 제29조 제3항 제6호를 위임 근거로 하는 위 시행령 조항이 에누리액에 해당하는 제3자적립마일리지를 법률 근거 없이 제외하여 무효라고 하여 파기환송하였다 -/
def «2025두33035-1» : Facts := { date := 20170401, kind := some .reduction, reduction := some .priceCut, tiedToTerms := some true, afterSupply := some false, taxPeriod := some 20171 }

/-- 2025두34707-1 (선고 20260722). 대법원(전원합의체, 전원일치)은 2017년 개정 전 법 제29조 제3항 제6호를 위임 근거로 하는 시행령 조항은 무효이므로 이에 기한 2017년 제1기분 및 제2기분 경정거부처분은 위법하다고 보아, 이 부분을 위법하다고 한 원심을 지지하고 피고의 상고를 기각하였다. -/
def «2025두34707-1» : Facts := { date := 20170401, kind := some .reduction, reduction := some .priceCut, tiedToTerms := some true, afterSupply := some false, taxPeriod := some 20171 }

/-- 2025두34707-2 (선고 20260722). 원심은 포인트 결제액이 에누리액인 이상 제3자로부터 정산금을 받았더라도 공급가액에 포함될 수 없다고 하여 이 부분 처분도 위법하다고 보았으나, 대법원은 2018. 1. 1. 시행된 개정 법 제29조 제3항 제6호가 위임 근거를 부여하여 시행령 조항(개정 전·후)이 유효하고 그 범위에서 공급가액이 확대되고 에누리액 범위는 축소되었으므로 이 부분 처분은 위법하 -/
def «2025두34707-2» : Facts := { date := 20180101, kind := some .reduction, reduction := some .priceCut, tiedToTerms := some true, afterSupply := some false, taxPeriod := some 20181 }

/-- 2025두34733-1 (선고 20260813). 원심은 포인트 사용액이 에누리액이어서 과세표준에 포함되지 않는다고 보아 경정거부처분을 위법하다고 하였고, 대법원은 위 시행령 조항이 무효라는 전원합의체 판결(2025두33035, 2025두34707)을 따라 원심 결론이 정당하다고 하여 피고들의 상고를 기각하였다(원심 이유 설시 일부는 부적절하다고 지적). 멤버십 운영사가 월별로 적립·사용 포인트 차액을 계 -/
def «2025두34733-1» : Facts := { date := 20170401, kind := some .reduction, reduction := some .priceCut, tiedToTerms := some true, afterSupply := some false, taxPeriod := some 20171 }

theorem «2013두19615-1_ok» : calibrated «2013두19615-1» = unlawful := by decide
theorem «2014두144-1_ok» : calibrated «2014두144-1» = unlawful := by decide
theorem «2014두298-1_ok» : calibrated «2014두298-1» = unlawful := by decide
theorem «2015두58959-1_ok» : calibrated «2015두58959-1» = unlawful := by decide
theorem «2017두55329-1_ok» : calibrated «2017두55329-1» = unlawful := by decide
theorem «2016두48362-2_ok» : calibrated «2016두48362-2» = lawful := by decide
theorem «2016두48362-3_ok» : calibrated «2016두48362-3» = unlawful := by decide
theorem «2016두48362-4_ok» : calibrated «2016두48362-4» = unlawful := by decide
theorem «2018두57063-1_ok» : calibrated «2018두57063-1» = unlawful := by decide
theorem «2017두61119-1_ok» : calibrated «2017두61119-1» = lawful := by decide
theorem «2019두43238-1_ok» : calibrated «2019두43238-1» = lawful := by decide
theorem «2017두72935-2_fail» : calibrated «2017두72935-2» ≠ unlawful := by decide
theorem «2017두69977-1_ok» : calibrated «2017두69977-1» = unlawful := by decide
theorem «2017두51983-1_ok» : calibrated «2017두51983-1» = lawful := by decide
theorem «2017두51983-2_ok» : calibrated «2017두51983-2» = unlawful := by decide
theorem «2017두51983-4_ok» : calibrated «2017두51983-4» = lawful := by decide
theorem «2018두39027-2_ok» : calibrated «2018두39027-2» = unlawful := by decide
theorem «2018두39027-3_ok» : calibrated «2018두39027-3» = lawful := by decide
theorem «2017두53170-1_ok» : calibrated «2017두53170-1» = lawful := by decide
theorem «2022두33149-1_ok» : calibrated «2022두33149-1» = unlawful := by decide
theorem «2019두58766-1_ok» : calibrated «2019두58766-1» = unlawful := by decide
theorem «2019두58766-3_fail» : calibrated «2019두58766-3» ≠ lawful := by decide
theorem «2020두56780-1_ok» : calibrated «2020두56780-1» = unlawful := by decide
theorem «2022두49984-1_ok» : calibrated «2022두49984-1» = lawful := by decide
theorem «2022두49984-2_ok» : calibrated «2022두49984-2» = unlawful := by decide
theorem «2023두34644-1_ok» : calibrated «2023두34644-1» = unlawful := by decide
theorem «2024두33914-1_ok» : calibrated «2024두33914-1» = undetermined := by decide
theorem «2025두33035-1_ok» : calibrated «2025두33035-1» = unlawful := by decide
theorem «2025두34707-1_ok» : calibrated «2025두34707-1» = unlawful := by decide
theorem «2025두34707-2_fail» : calibrated «2025두34707-2» ≠ lawful := by decide
theorem «2025두34733-1_ok» : calibrated «2025두34733-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2013두19615-1_literal» : literal «2013두19615-1» = unlawful := by decide
theorem «2014두144-1_literal» : literal «2014두144-1» = unlawful := by decide
theorem «2014두298-1_literal» : literal «2014두298-1» = unlawful := by decide
theorem «2015두58959-1_literal» : literal «2015두58959-1» = unlawful := by decide
theorem «2017두55329-1_literal» : literal «2017두55329-1» = unlawful := by decide
theorem «2016두48362-2_literal» : literal «2016두48362-2» = lawful := by decide
theorem «2016두48362-3_literal» : literal «2016두48362-3» = unlawful := by decide
theorem «2016두48362-4_literal» : literal «2016두48362-4» = unlawful := by decide
theorem «2018두57063-1_literal_fails» : literal «2018두57063-1» ≠ unlawful := by decide
theorem «2017두61119-1_literal» : literal «2017두61119-1» = lawful := by decide
theorem «2019두43238-1_literal» : literal «2019두43238-1» = lawful := by decide
theorem «2017두72935-2_literal_fails» : literal «2017두72935-2» ≠ unlawful := by decide
theorem «2017두69977-1_literal» : literal «2017두69977-1» = unlawful := by decide
theorem «2017두51983-1_literal» : literal «2017두51983-1» = lawful := by decide
theorem «2017두51983-2_literal» : literal «2017두51983-2» = unlawful := by decide
theorem «2017두51983-4_literal» : literal «2017두51983-4» = lawful := by decide
theorem «2018두39027-2_literal» : literal «2018두39027-2» = unlawful := by decide
theorem «2018두39027-3_literal» : literal «2018두39027-3» = lawful := by decide
theorem «2017두53170-1_literal» : literal «2017두53170-1» = lawful := by decide
theorem «2022두33149-1_literal» : literal «2022두33149-1» = unlawful := by decide
theorem «2019두58766-1_literal» : literal «2019두58766-1» = unlawful := by decide
theorem «2019두58766-3_literal_fails» : literal «2019두58766-3» ≠ lawful := by decide
theorem «2020두56780-1_literal» : literal «2020두56780-1» = unlawful := by decide
theorem «2022두49984-1_literal» : literal «2022두49984-1» = lawful := by decide
theorem «2022두49984-2_literal» : literal «2022두49984-2» = unlawful := by decide
theorem «2023두34644-1_literal» : literal «2023두34644-1» = unlawful := by decide
theorem «2024두33914-1_literal_fails» : literal «2024두33914-1» ≠ undetermined := by decide
theorem «2025두33035-1_literal» : literal «2025두33035-1» = unlawful := by decide
theorem «2025두34707-1_literal» : literal «2025두34707-1» = unlawful := by decide
theorem «2025두34707-2_literal_fails» : literal «2025두34707-2» ≠ lawful := by decide
theorem «2025두34733-1_literal» : literal «2025두34733-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2013두19615-1", «2013두19615-1», unlawful),
  ("2014두144-1", «2014두144-1», unlawful),
  ("2014두298-1", «2014두298-1», unlawful),
  ("2015두58959-1", «2015두58959-1», unlawful),
  ("2017두55329-1", «2017두55329-1», unlawful),
  ("2016두48362-2", «2016두48362-2», lawful),
  ("2016두48362-3", «2016두48362-3», unlawful),
  ("2016두48362-4", «2016두48362-4», unlawful),
  ("2018두57063-1", «2018두57063-1», unlawful),
  ("2017두61119-1", «2017두61119-1», lawful),
  ("2019두43238-1", «2019두43238-1», lawful),
  ("2017두72935-2", «2017두72935-2», unlawful),
  ("2017두69977-1", «2017두69977-1», unlawful),
  ("2017두51983-1", «2017두51983-1», lawful),
  ("2017두51983-2", «2017두51983-2», unlawful),
  ("2017두51983-4", «2017두51983-4», lawful),
  ("2018두39027-2", «2018두39027-2», unlawful),
  ("2018두39027-3", «2018두39027-3», lawful),
  ("2017두53170-1", «2017두53170-1», lawful),
  ("2022두33149-1", «2022두33149-1», unlawful),
  ("2019두58766-1", «2019두58766-1», unlawful),
  ("2019두58766-3", «2019두58766-3», lawful),
  ("2020두56780-1", «2020두56780-1», unlawful),
  ("2022두49984-1", «2022두49984-1», lawful),
  ("2022두49984-2", «2022두49984-2», unlawful),
  ("2023두34644-1", «2023두34644-1», unlawful),
  ("2024두33914-1", «2024두33914-1», undetermined),
  ("2025두33035-1", «2025두33035-1», unlawful),
  ("2025두34707-1", «2025두34707-1», unlawful),
  ("2025두34707-2", «2025두34707-2», lawful),
  ("2025두34733-1", «2025두34733-1», unlawful)
]

end VJK.VAT.TaxBase.Validation
