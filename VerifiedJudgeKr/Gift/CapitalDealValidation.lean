import VerifiedJudgeKr.Gift.CapitalDeal

/-!
# 자본거래 등에 따른 이익의 증여 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/gift38/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.CapitalDeal.Validation

open Verdict

/-- 2013두24495-1 (선고 20150212). 원심은 주가 변동성, 신주인수권증권 비상장 등을 들어 정당한 사유가 있다고 보아 처분이 위법하다고 하였으나, 대법원은 양도인들이 직접 행사해 단기간에 이익을 얻을 수 있었고 매수가격이 이론가격의 16.46%~23.07%에 불과하여 합리적 경제인이라면 그런 조건으로 거래하지 않았을 객관적 사정이 상당한 정도로 증명되었으므로 납세자가 특별한 사정을 증명하지 못 -/
def «2013두24495-1» : Facts := { date := 20070730, kind := .reorg, method := some .statutory, relation := some false, justCause := some false, issuerListed := some true, dispDate := some 20101201 }

/-- 2013두22437-1 (선고 20150910). 대법원은 신주의 저가발행 여부를 판단하는 '시가'의 평가기준일은 주금납입일이라고 보아, 이사회 결의일을 기준으로 해야 한다는 원고들 주장을 배척한 원심을 정당하다고 하고 상고를 기각하였다. 구체적 거래일·금액은 대법원 판결문에 적혀 있지 않다. -/
def «2013두22437-1» : Facts := { date := 20071231, kind := .capIncrease, sub := some .lowDirect }

/-- 2013두13266-1 (선고 20151015). 대법원은 부동산 증여가 단순한 부동산 증여일 뿐 제42조 제1항 제3호 후단의 '사업양수도 등'에 해당하지 않는다는 원심을 수긍하였다. 또 법인이 증여일 당시 결손금이 없거나 결손금이 있더라도(2006 사업연도 종료일 기준 결손금 7,896,809원) 그 한도 내 이익이 시행령 제31조 제6항 제1호의 과세대상에 해당하지 않고 법인이 자산수증이익 6,379 -/
def «2013두13266-1» : Facts := { date := 20060228, kind := .reorg, dispDate := some 20110704 }

/-- 2014두37924-1 (선고 20151015). 대법원은 금전의 무상대여에 따른 이자 상당액 이익은 제42조 제1항 제2호의 '무상으로 용역을 제공받음으로써 얻은 이익'에 해당하지 않고, 제41조의4 제1항과 제42조 제1항 제1호가 특수관계 없는 자 간 금전 무상대여를 과세대상에서 제외하는 한계를 설정하였으므로 제2조 제3항으로도 과세할 수 없다고 보아 처분이 위법하다는 원심을 지지하고 상고를 기각하였 -/
def «2014두37924-1» : Facts := { date := 20070515, kind := .useService, sub := some .free, relation := some false, dispDate := some 20120601, gain := some 86040000 }

/-- 2014두5392-1 (선고 20151015). 대법원은 이월결손금이 없는 법인은 사업연도 개시일부터 증여일까지의 손금이 익금을 초과하여야 '결손금이 있는 법인'에 해당한다고 보고, 법인이 2006 사업연도 종료일 기준 익금산입 전 결손금 7,896,809원이 있었으나 2006. 1. 1.~2006. 3. 3. 손금이 익금을 초과하였다고 볼 수 없어 특정법인이 아니라는 원심을 수긍하였다(current_y -/
def «2014두5392-1» : Facts := { date := 20060303, kind := .specificCorp, corp := some .notSpecific, carryover := some false, currentLoss := some true, dispDate := some 20110701 }

/-- 2013두14559-1 (선고 20151029). 대법원은 제41조의3 제6항의 '신주'에는 당초 증여·양도로 취득한 주식에 기초한 무상신주는 물론 유상신주도 포함되므로, 원고가 최대주주 등(소외 1)으로부터 2004. 12. 8. 양수한 3,000주에 기초하여 2005. 12. 22. 유상증자로 인수한 750주의 상장차익 105,000,000원도 과세대상임이 분명하다고 하였다. acquire_date는  -/
def «2013두14559-1» : Facts := { date := 20091231, kind := .listing, relation := some true, dispDate := some 20100701, acquire := some 20041208, listing := some 20080125, gain := some 105000000 }

/-- 2013두15224-1 (선고 20151029). 대법원은 부동산 증여가 제42조 제1항 제3호 후단의 '사업양수도 등'에 해당하지 않는다는 원심을 정당하다고 하고, 법인이 증여일 당시 결손금이 없거나 결손금이 있더라도(2006 사업연도 종료일 기준 7,896,809원) 한도 내 이익이 시행령 제31조 제6항 제1호 과세대상에 해당하지 않으며 법인이 법인세를 부담하였으므로 제2조 제3항 등으로도 과세할 수 -/
def «2013두15224-1» : Facts := { date := 20060228, kind := .reorg, dispDate := some 20110701 }

/-- 2013두25177-1 (선고 20151029). 대법원은 주식 증여가 제42조 제1항 제3호 후단의 '사업양수도 또는 법인의 조직변경 등'에 해당하지 않는다는 원심을 정당하다고 하고, 법인이 증여일 당시 결손금이 없는 법인이고 자산수증이익 25,646,827,500원에 대한 법인세를 부담하였으므로 제2조 제3항 등으로도 과세할 수 없어 처분이 위법하다는 원심을 지지하여 상고를 기각하였다. 원고는 당시 법 -/
def «2013두25177-1» : Facts := { date := 20071019, kind := .reorg, corp := some .notSpecific, dispDate := some 20110217 }

/-- 2016두39726-2 (선고 20161027). 대법원은 근로제공의 대가로 최대주주(웅진홀딩스)로부터 2008. 12. 2. 취득한 주식도 '유상으로 취득한 경우'에 해당하고, 정산기준일(상장일부터 3월이 되는 날인 2010. 9. 30.)을 기준으로 제63조 제3항 할증률을 적용하여 증여이익을 계산한 것이 적법하다는 원심을 지지하여 원고 상고를 기각하였다. 상장일 자체는 판결문에 날짜로 적혀 있지 않다 -/
def «2016두39726-2» : Facts := { date := 20091231, kind := .listing, method := some .statutory, relation := some true, acquire := some 20081202 }

/-- 2016두55926-1 (선고 20170330). 대법원은 제41조의3 제6항의 '신주'에는 최대주주 등으로부터 증여받거나 유상취득한 주식에 기초하지 않고 증여받은 재산과도 관계없이 인수·배정받은 신주가 포함되지 않으므로, 원고들이 최대주주와 특수관계에 있더라도 제3자 배정 유상증자에서 직접 인수대금을 부담하여 인수한 주식은 제41조의5 제1항·제3항의 적용요건을 충족하지 않는다는 원심을 지지하였다. 또  -/
def «2016두55926-1» : Facts := { date := 20111231, kind := .mergerListing, relation := some true }

/-- 2015두45700-1 (선고 20170420). 대법원(전원합의체)은 2010. 1. 1. 개정 법률 제41조 제1항도 주주 등이 보유한 특정법인 주식 가액 증가분의 계산방법만 위임한 것인데, 시행령 제31조 제6항은 주주가 실제 얻은 이익의 유무·다과와 무관하게 이익을 얻은 것으로 간주하므로 모법의 취지에 반하고 위임범위를 벗어나 여전히 무효라고 보았다. 무효인 시행령 조항에 근거한 처분은 위법하다고  -/
def «2015두45700-1» : Facts := { date := 20110420, kind := .specificCorp, method := some .transactionShare, corp := some .loss, relation := some true, dispDate := some 20130801 }

/-- 2014두14976-1 (선고 20170517). 대법원은 주주배정 증자에서 생긴 실권주를 유가증권 발행규정 제57조의 제한보다 높은 할인율로 제3자에게 배정한 경우에는 설령 간주모집 요건을 충족하더라도 괄호 규정의 비과세 대상인 '유가증권의 모집방법'에 해당하지 않는다고 하여, 간주모집에 의한 취득으로 볼 수 없어 비과세대상이 아니라는 원심을 지지하였다(deemed_offering 'no'는 원심 판단이 -/
def «2014두14976-1» : Facts := { date := 20071231, kind := .capIncrease, sub := some .lowReallot, deemed := some .no, issuerListed := some true, publicOffering := some false }

/-- 2014두14976-2 (선고 20170517). 신주 저가발행으로 인한 증여이익은 신주 발행시점에 이미 실현된 자본이득이므로 주식대금 납입일 기준으로 증여이익을 계산해 과세해도 미실현이익 과세가 아니고 보호예수되어 양도할 수 없더라도 마찬가지라고 하여, 처분이 위법하지 않다는 원심을 지지하였다. 제2차 유상증자의 배정 방식·일자·금액은 대법원 판결문에 구체적으로 적혀 있지 않다. -/
def «2014두14976-2» : Facts := { date := 20071231, kind := .capIncrease }

/-- 2015두3096-1 (선고 20170926). 대법원은 의제배당소득이 없어 과세되지 않은 경우는 '소득세가 수증자에게 부과되거나 비과세 또는 감면되는 때'에 해당하지 않으므로 제41조의5 제1항에 따라 증여세를 과세해도 제2조 제2항에 위반되지 않는다는 원심을 지지하였다. 2003. 12. 30. 개정된 조항이 위헌·무효가 아니라는 원심 판단에도 잘못이 없고, 증여 사실을 다투는 주장은 적법한 상고이유 -/
def «2015두3096-1» : Facts := { date := 20031231, kind := .mergerListing }

/-- 2012두27787-1 (선고 20180329). 대법원은 주식의 포괄적 교환으로 완전자회사 주주가 얻은 이익에는 제35조 제1항 제2호·제2항이나 제39조 제1항 제1호 (다)목을 적용할 수 없고 제42조 제1항 제3호를 적용하여 과세하여야 한다고 보아, 제35조 제2항을 적용한 과세가 적법하다고 본 원심 중 원고 2 부분을 파기환송하였다. 반포텍은 2006. 2. 27. 주식교환계약에 따라 신주를 발행 -/
def «2012두27787-1» : Facts := { date := 20060227, kind := .transfer35, method := some .statutory, shareExchange := some true, issuerListed := some true }

/-- 2015두40941-1 (선고 20181213). 대법원은 제41조의3 제1항이 법인 설립 전(설립 단계) 발기인의 주식 인수 등 그 규정이 정하지 않은 유형의 주식 취득에 대해서는 상장이익이 있더라도 과세하지 않도록 한계를 설정한 것이라고 보아, 원고가 최대주주로 예정된 소외인으로부터 증여받은 돈으로 발기인으로서 취득한 최초 발행주식에는 제41조의3을 적용하거나 유추적용할 수 없다는 원심을 지지하고 상고 -/
def «2015두40941-1» : Facts := { date := 20071231, kind := .listing }

/-- 2015두41821-1 (선고 20181213). 대법원은 제41조의3 제1항이 법인 설립 전(설립 단계) 발기인의 주식 인수 등 그 규정이 정하지 않은 유형의 주식 취득에 대해서는 상장이익이 있더라도 과세하지 않도록 한계를 설정한 것이라고 보아, 원고가 최대주주로 예정된 소외인으로부터 증여받은 돈으로 발기인으로서 취득한 최초 발행주식에는 제41조의3을 적용하거나 유추적용할 수 없다는 원심을 지지하고 상고 -/
def «2015두41821-1» : Facts := { date := 20071231, kind := .listing }

/-- 2016두59546-1 (선고 20190411). 원심은 원고가 특수관계에 있는 이노셀로부터 직접 취득한 것과 다름없는 우회거래로 증여세를 부당하게 회피하였다고 보아 처분이 적법하다고 하였다. 대법원은 사채 발행에 사업상 목적이 있고 각 당사자가 자발적으로 거래한 결과이며 원고가 주가 하락 위험을 상당 기간 감수하였으므로, 일련의 행위를 연속된 하나의 거래로 볼 수 없고 제40조 제1항 제2호와 방법 및  -/
def «2016두59546-1» : Facts := { date := 20121009, kind := .convertible, avoidance := some false, issuerListed := some true, dispDate := some 20131129, gain := some 18597088443 }

/-- 2016두59546-2 (선고 20190411). 대법원은 일련의 행위 또는 거래가 합리적인 경제인의 관점에서 정상적인 것이어서 구 상증세법 제42조 제3항의 '거래의 관행상 정당한 사유'가 있다고 보아, 제42조 제1항 제3호로 과세할 수 없다고 하였다. 설령 제40조가 적용되지 않더라도 제42조 제1항 제3호가 적용된다고 본 원심을 배척하고 파기환송하였다. -/
def «2016두59546-2» : Facts := { date := 20121009, kind := .reorg, relation := some false, justCause := some true, avoidance := some false, issuerListed := some true, dispDate := some 20131129, gain := some 18597088443 }

/-- 2017두52030-1 (선고 20190411). 원심은 신한증권과 십칠차유동화가 50인 이상의 개인투자자를 상대로 매도의 청약을 하거나 매수의 청약을 권유할 목적으로 사채 또는 신주인수권을 취득하였다고 볼 수 없어 제40조 제1항 제2호 (나)목으로 과세할 수 없고, 일련의 행위가 원고에게 주가 상승 이익을 과다하게 분여하기 위한 수단이라고 단정할 수 없어 제3호도 과세근거가 될 수 없다고 판단하였다.  -/
def «2017두52030-1» : Facts := { date := 20151231, kind := .convertible, avoidance := some false }

/-- 2017두55268-1 (선고 20190411). 원심은 신안상호저축은행이 위험부담의 대가로 수수료를 받은 바 없고 이자수익·매도차익을 얻으려는 투자자의 지위에서 사채를 취득하였을 뿐이어서 구 자본시장법 제9조 제12항의 인수인으로 볼 수 없으므로 제40조 제1항 제2호 (나)목을 과세근거로 삼을 수 없고, 일련의 행위가 사업상 목적 없이 증여세를 부당하게 회피·감소시키기 위한 것이라 볼 수 없어 제2조  -/
def «2017두55268-1» : Facts := { date := 20121231, kind := .convertible, avoidance := some false, publicOffering := some false }

/-- 2017두55268-2 (선고 20190411). 원심은 합리적인 경제인의 관점에서 거래의 관행상 정당한 사유가 없다고 볼 수 없으므로 제42조 제1항 제3호로도 과세할 수 없다고 판단하였고, 대법원은 이를 정당하다고 하여 상고를 기각하였다. -/
def «2017두55268-2» : Facts := { date := 20121231, kind := .reorg, relation := some false, justCause := some true, avoidance := some false, publicOffering := some false }

/-- 2017두57899-1 (선고 20190411). 원심은 산은캐피탈·신한캐피탈이 구 자본시장법 제9조 제12항의 인수인이 아니라 이자수익 및 매도차익을 얻기 위한 투자자의 지위에서 사채를 취득하였으므로 제40조 제1항 제1호 (나)목, 제2호 (나)목을 과세근거로 삼을 수 없고, 일련의 행위가 사업상 목적 없이 증여세를 부당하게 회피·감소시키기 위해 비정상적으로 이루어졌다고 볼 수 없어 제2조 제4항 및  -/
def «2017두57899-1» : Facts := { date := 20121231, kind := .convertible, avoidance := some false, publicOffering := some false }

/-- 2017두57899-2 (선고 20190411). 원심은 원고의 취득가격(권면가의 4.5%)이 당시 신주인수권 프리미엄 기준에 부합하고 행사가격도 객관적으로 정해진 점 등을 들어 합리적인 경제인의 관점에서 거래의 관행상 정당한 사유가 없다고 볼 수 없으므로 제35조 제2항 및 제42조 제1항 제3호로도 과세할 수 없다고 판단하였고, 대법원은 이를 수긍하여 상고를 기각하였다. -/
def «2017두57899-2» : Facts := { date := 20121231, kind := .reorg, relation := some false, justCause := some true, avoidance := some false, publicOffering := some false }

/-- 2017두47847-1 (선고 20190425). 원심은 메리츠증권이 20매 중 16매를 원고에게 곧바로 매도하였을 뿐 50인 이상의 투자자를 상대로 매도의 청약을 하거나 매수의 청약을 권유하려는 '매출' 목적을 가졌다고 보기 어려워 구 증권거래법 제2조 제7항의 인수인 지위에 있었다고 볼 수 없으므로 제40조 제1항 제2호 (나)목을 과세근거로 삼을 수 없다고 판단하였다. 대법원은 이를 수긍하여 상고를  -/
def «2017두47847-1» : Facts := { date := 20111231, kind := .convertible, publicOffering := some false }

/-- 2017두47847-2 (선고 20190425). 원심은 메리츠증권이 주가변동 위험을 피하려 신주인수권증권을 곧바로 매도한 선택에 합리성이 있고 매수자를 찾지 못한 16매를 최대주주인 원고에게 매수하도록 요구한 것이라는 사정 등을 들어 거래의 관행상 정당한 사유가 없다고 볼 수 없으므로 제42조 제1항 제3호로 과세할 수 없다고 판단하였다. 대법원은 이를 수긍하여 상고를 기각하였다. -/
def «2017두47847-2» : Facts := { date := 20111231, kind := .reorg, relation := some false, justCause := some true, publicOffering := some false }

/-- 2017두49560-1 (선고 20190530). 원심은 솔로몬이 신주인수권을 제3자에게 취득하게 할 목적으로 취득하였으므로 구 자본시장법 제9조 제12항의 인수인에 해당한다고 보아 처분이 적법하다고 하였다. 대법원은 솔로몬이 엔알디를 위하여 제3자에게 취득의 청약을 권유하여 취득시킬 목적이 아니라 투자자의 지위에서 이자수익과 매도차익 등 투자수익을 얻을 목적으로 사채를 취득하였으므로 인수인에 해당하지 않 -/
def «2017두49560-1» : Facts := { date := 20110916, kind := .convertible, issuerListed := some true, gain := some 976000752 }

/-- 2018두33449-1 (선고 20190725). 원심은 사모투자전문회사가 구 자본시장법상 인수인에 해당하고, 그렇지 않더라도 원고가 발행법인으로부터 직접 취득한 것과 다름없는 우회거래를 하였다고 보아 처분 중 정당세액 범위 내 부분이 적법하다고 하였다. 대법원은 사모투자전문회사가 인수수수료를 받지 않았고 투자수익을 얻으려는 투자자 지위에서 사채를 취득하였으므로 인수인이 아니며, 일련의 행위가 사업상 목적 -/
def «2018두33449-1» : Facts := { date := 20121130, kind := .convertible, avoidance := some false }

/-- 2018두33449-2 (선고 20190725). 원심은 원고가 사모투자전문회사로부터 신주인수권증권을 취득한 것이 합리적인 경제인의 거래가 아니어서 거래의 관행상 정당한 사유가 인정되지 않는다고 하였다. 대법원은 취득가격(권면금액의 4%)이 당시 프리미엄 기준에 부합하고 행사가격이 객관적으로 결정된 점 등에 비추어 제42조 제3항의 정당한 사유가 있으므로 제42조 제1항 제3호로 과세할 수 없다고 하였다. -/
def «2018두33449-2» : Facts := { date := 20121130, kind := .reorg, relation := some false, justCause := some true, avoidance := some false }

/-- 2018두65538-1 (선고 20201112). 대법원은 제40조 제1항의 과세요건을 충족하지 않더라도 제42조 제1항 제3호의 과세요건을 충족하면 그에 따라 과세할 수 있고, 원고가 코센의 특수관계인이 된 이후 전환사채를 주식으로 전환하여 얻은 전환이익은 제42조 제1항 제3호의 과세대상이라고 하였다. 전환 당시 원고가 코센과 특수관계에 있었으므로 '특수관계인이 아닌 자 간의 거래'가 아니어서 제42조 -/
def «2018두65538-1» : Facts := { date := 20130213, kind := .reorg, method := some .statutory, relation := some true, issuerListed := some true, dispDate := some 20150114, gain := some 2321437737 }

/-- 2019두35695-1 (선고 20210909). 원심은 2014. 1. 1. 증여일 당시에는 무효인 2014년 개정 전 상증세법 시행령 제31조 제6항이 시행되고 있었을 뿐이어서, 이 부분 처분은 확장된 특정법인 과세를 위한 시행령이 마련되지 않은 상태에서 요건을 시행령에 위임한 법 규정만을 근거로 한 것으로 조세법률주의·소급과세금지 원칙에 비추어 위법하다고 판단하였다. 대법원은 이를 정당하다고 하여 피 -/
def «2019두35695-1» : Facts := { date := 20140101, kind := .specificCorp, method := some .transactionShare, relation := some true, controlBp := some 10000 }

/-- 2019두35695-2 (선고 20210909). 대법원(전원합의체)은 2014년 개정 상증세법 시행령 제31조 제6항이 모법인 제41조 제1항의 규정 취지에 반하고 위임범위를 벗어나 무효라고 하였다. 시행령이 무효여서 '대통령령으로 정하는 이익'의 산정방법이 공백상태이므로 조세법률주의상 과세할 수 없고 보충적 평가방법 등을 적용하는 것도 법문을 함부로 유추·확장하는 것이라는 원심 판단을 정당하다고 하여  -/
def «2019두35695-2» : Facts := { date := 20150101, kind := .specificCorp, method := some .transactionShare, relation := some true, controlBp := some 10000 }

/-- 2017두66244-1 (선고 20210930). 원심은 합병법인이 포합주식에 대하여 합병신주를 배정받아 자기주식으로 상당 기간 보유한 이상 소각한 경우와 동일하게 취급할 수 없으므로 시행령 제28조가 정한 방법대로 증여이익을 계산한 처분이 적법하고, 법인 자산을 주주가 소유하는 것으로 볼 수 없어 자기증여 주장도 받아들일 수 없다고 판단하였다. 대법원은 이를 수긍하여 원고들의 상고를 기각하였다. even -/
def «2017두66244-1» : Facts := { date := 20100427, kind := .merger, method := some .statutory, relation := some true, dispDate := some 20130705 }

/-- 2021두33937-1 (선고 20211014). 대법원은 이 사건 시행령 조항이 특정법인에 대한 재산의 무상제공 거래 등이 있으면 그 자체로 주주 등이 이익을 얻은 것으로 간주하여 모법의 규정 취지에 반하고 위임범위를 벗어나 무효라고 하였다. 시행령이 무효여서 산정방법이 정해지지 않은 상태에서는 조세법률주의상 과세할 수 없고 무효인 시행령에 근거한 처분은 위법하다는 원심 판단을 수긍하여 피고의 상고를 기 -/
def «2021두33937-1» : Facts := { date := 20150202, kind := .specificCorp, method := some .transactionShare, corp := some .loss, relation := some true, carryover := some true, dispDate := some 20161201 }

/-- 2019두39635-1 (선고 20211028). 원심은 2015년 증여분 처분이 무효인 2014년 개정 상증세법 시행령 제31조 제6항을 근거로 한 것이어서 위법하다고 하고, 그 취소로 감소되는 재차증여 재산가액을 반영하여 2016년 증여분 중 정당세액 초과 부분도 위법하다고 판단하였다. 대법원은 이를 수긍하여 피고의 상고를 기각하였다. -/
def «2019두39635-1» : Facts := { date := 20150101, kind := .specificCorp, method := some .transactionShare, relation := some true, controlBp := some 10000 }

/-- 2019두39635-2 (선고 20211028). 원심은 2016년 증여분 처분(정당세액 범위 내)이 적법하다고 하였다. 대법원은 직권으로, 증여일 당시 2016년 개정 상증세법 시행령 제34조의4가 시행되지 않았고(부칙상 시행 이후 증여분부터 적용) 당시 시행되던 2014년 개정 시행령 제31조 제6항은 무효이므로, 이 처분은 제45조의5에 관한 시행령이 마련되지 않은 상태에서 일부 요건을 시행령에 위임 -/
def «2019두39635-2» : Facts := { date := 20160101, kind := .specificCorp, relation := some true, controlBp := some 10000 }

/-- 2019두56319-1 (선고 20220311). 대법원은 2014년 개정 전 상증세법 시행령 제31조 제6항이 모법의 규정 취지에 반하고 위임범위를 벗어나 무효라는 종전 전원합의체 판결의 법리를 그대로 확인하였다. 다만 이 사건은 무효확인 등 사건으로, 무효인 시행령에 근거한 처분의 하자는 취소사유에 해당할 뿐 당연무효는 아니라고 하여 원심을 파기환송하였다(쟁점 3 참조). 즉 holding은 과세요건( -/
def «2019두56319-1» : Facts := { date := 20131231, kind := .specificCorp, method := some .transactionShare, relation := some true, dispDate := some 20161206, controlBp := some 10000 }

/-- 2019두56319-2 (선고 20220311). 대법원은 2014년 개정 상증세법 시행령 제31조 제6항도 모법인 제41조 제1항의 규정 취지에 반하고 위임범위를 벗어나 무효라고 확인하였다. 다만 그 하자가 객관적으로 명백하지 않아 당연무효는 아니라고 하여 원심을 파기환송하였다(쟁점 3 참조). holding은 과세요건(시행령 효력) 측면의 방향이고, 판결의 결론은 원고들에게 불리한 파기환송이다. -/
def «2019두56319-2» : Facts := { date := 20151231, kind := .specificCorp, method := some .transactionShare, relation := some true, dispDate := some 20161206, controlBp := some 10000 }

/-- 2017두52795-1 (선고 20221110). 대법원은 제45조의3의 증여자는 특수관계법인, 수증자는 수혜법인의 지배주주 등이고 특수관계법인은 주주와 별개의 법적 주체이므로 자기증여가 성립하지 않으며 해당 이익이 과세대상에서 제외되지 않는다고 하였다. 제45조의3이 과잉금지원칙에 반하지 않고, '지배주주가 100% 출자한 법인' 매출액 공제 규정을 적용하지 않은 것이 과세형평에 반하지도 않는다고 하여  -/
def «2017두52795-1» : Facts := { date := 20121231, kind := .relatedSales, relation := some true, dispDate := some 20150915, controlBp := some 10000 }

/-- 2020두52214-1 (선고 20221110). 원심은 이 사건 거래가 제45조의3의 과세요건을 충족하였고, 주식을 간접 보유하는 원고도 지배주주로서 납세의무자이며, 자기증여·기여 부존재·변칙증여 의도 부존재 주장과 시행령 무효 주장을 모두 배척하였다. 대법원은 원심이 제45조의3을 완전포괄주의의 개별적 예시규정이라고 설시한 부분은 다소 부적절하나 결론이 정당하다고 하여 원고의 상고를 기각하였다(신고·과 -/
def «2020두52214-1» : Facts := { date := 20121231, kind := .relatedSales, relation := some true, dispDate := some 20141209 }

/-- 2020두52214-2 (선고 20221110). 원심은 이 사건 거래가 제45조의3의 과세요건을 충족하였고, 주식을 간접 보유하는 원고도 지배주주로서 납세의무자이며, 자기증여·기여 부존재·변칙증여 의도 부존재 주장과 시행령 무효 주장을 모두 배척하였다. 대법원은 원심이 제45조의3을 완전포괄주의의 개별적 예시규정이라고 설시한 부분은 다소 부적절하나 결론이 정당하다고 하여 원고의 상고를 기각하였다(신고·과 -/
def «2020두52214-2» : Facts := { date := 20131231, kind := .relatedSales, relation := some true, dispDate := some 20141209 }

/-- 2017두45742-1 (선고 20221117). 대법원은 증여자인 특수관계법인이 주주와 별개의 법적 주체이므로 수혜법인과 특수관계법인에 대한 지분율이 동일한 범위에서도 자기증여가 성립하지 않고 해당 이익이 과세대상에서 제외되지 않는다고 하였다. 세후영업이익 기준 계산(가공이익), 미실현이익 과세·이중과세, 정상거래비율 30% 단일비율에 관한 시행령 위헌·위법 주장과 과세형평 주장을 배척한 원심을 수긍하여 -/
def «2017두45742-1» : Facts := { date := 20121231, kind := .relatedSales, relation := some true, dispDate := some 20131113 }

/-- 2019두19-1 (선고 20221229). 거래의 관행상 정당한 사유가 있다는 원고 주장을 배척한 원심 판단과, 시행령 제31조의9 제2항 제5호 (나)목을 적용해 '변동후 가액(교부받은 반포텍 주식 가액) - 변동전 가액(당초 보유 스타엠 주식 가액)'으로 평가차액을 계산해야 한다는 원심 판단은 정당하다고 보았다. 그러나 변동 전후 '가액'은 합병규정(시행령 제28조 제3항 내지 제6항)을 준용해 -/
def «2019두19-1» : Facts := { date := 20060227, kind := .reorg, shareExchange := some true, justCause := some false, issuerListed := some true, dispDate := some 20100719 }

/-- 2023두32839-1 (선고 20230518). 원고 회사가 평가기준일 전 3년 내에 제1차 합병을 하였으므로 시행규칙 제17조의3 제1항 제3호·제4호 사유에 해당하여, 시행령 제56조 제1항의 '1주당 최근 3년간 순손익액의 가중평균액'을 기초로 합병 직전 주식가액을 산정할 수 없다고 보았다. 그 가액을 기초로 증여재산가액을 계산한 처분은 위법하다는 원심의 결론을 정당하다고 하여 상고를 기각하였다(원 -/
def «2023두32839-1» : Facts := { date := 20161001, kind := .merger, relation := some true, issuerListed := some false, dispDate := some 20181001, holderBp := some 7670 }

/-- 2019두31921-1 (선고 20230601). 공장 완공은 기업이 제품생산을 위하여 개별적으로 공장 건물을 신축한 것에 불과하여 '개발사업의 시행'에 해당하지 않는다는 원심 결론을 정당하다고 보았다. 재산가치증가사유가 제한적 열거라고 본 원심은 법리오해이나(예시적 규정), 예시로 보더라도 공장 완공은 열거된 사유와 유사하고 장래 재산가치 증가가 객관적으로 예정된 사유가 아니어서 재산가치증가사유에 해당하 -/
def «2019두31921-1» : Facts := { date := 20091231, kind := .valueRise, dispDate := some 20140911 }

/-- 2018두41327-1 (선고 20230629). 원심은 이 조항이 재산가치증가사유로 재산가치가 직접 증가하는 경우에만 적용되고 주주의 간접적 이익은 과세대상이 아니라고 보았으나, 대법원은 재산가치증가사유와 주식가치 증가분 사이에 인과관계가 인정되면 그 이익도 과세대상이라고 하여 원심을 파기환송하였다. 다만 환송 후 원심은 사업이 '개발사업의 시행' 등 재산가치증가사유에 해당하는지, 사유 발생일, 주식 취 -/
def «2018두41327-1» : Facts := { date := 20140724, kind := .valueRise, dispDate := some 20150701 }

/-- 2020두52405-1 (선고 20230713). 구 상증세법 제41조의3 제6항의 '신주'에는 자기자금으로 취득한 주식에 기초한 유상신주로서 최대주주 등으로부터 증여받은 재산으로 인수한 것이 당연히 포함된다고 보아, 이 사건 신주가 합병상장이익 과세대상이라는 원심 판단을 지지하였다. 유상증자 시 구주에서 신주로 이전된 자기증여 이익을 공제해야 한다는 주장도, 그런 이익을 인정하기 어렵고 시행령 문언상 공 -/
def «2020두52405-1» : Facts := { date := 20091231, kind := .mergerListing, relation := some true, dispDate := some 20161201, acquire := some 20051105, listing := some 20090513 }

/-- 2022두51567-1 (선고 20231026). 원심은 일련의 거래가 구 상증세법 제4조의2의 적용요건을 충족해야 증여세를 과세할 수 있는데 이를 충족하지 못한다고 보아 처분을 위법하다고 하였다. 대법원은 제42조 제1항 제3호는 주식 전환 등 단일 거래를 과세대상으로 규정한 가액산정규정이므로 그 과세요건을 충족하면 제4조의2 요건과 무관하게 과세할 수 있고, 원고들은 전환으로 이익을 얻었고 전환 당시  -/
def «2022두51567-1» : Facts := { date := 20151210, kind := .reorg, relation := some true }

/-- 2020두51181-1 (선고 20231109). 원고 1이 자신이 51%를 보유한 법인으로부터 취득한 주식의 상장차익도 주주와 회사가 별개의 권리주체라는 등의 이유로 과세대상에서 제외되지 않는다는 원심 판단을 지지하였다. 납세의무 성립시기는 주식 취득 시이고 당시 자본시장법상 '증권시장'은 유가증권시장과 코스닥시장뿐이어서, 코넥스시장 상장일(2013. 7. 1.)이나 코넥스시장 독립 개설일(2013. 9 -/
def «2020두51181-1» : Facts := { date := 20111231, kind := .listing, dispDate := some 20170712, listing := some 20141217 }

/-- 2020두51181-2 (선고 20231109). 원고 2에 대한 처분은 절차적 위법으로 취소되어야 하므로 이 부분 원심 판단의 당부는 판결 결과에 영향이 없다고 하면서도, 나아가 보더라도 원고 2가 소외인과 '특수관계에 있는 자'에 해당하지 않는다는 원심 판단은 정당하다고 부가적으로 판단하였다. 피고들의 상고 기각. -/
def «2020두51181-2» : Facts := { date := 20111231, kind := .listing, relation := some false, listing := some 20141217 }

/-- 2020두53224-1 (선고 20240412). 제40조 제1항 제2호 (다)목은 인수·취득자가 발행법인 최대주주의 특수관계인으로서 주주가 아닐 것을 요구하는 등 과세의 범위와 한계를 설정한 것이므로, 최대주주의 특수관계인이 아닌 자가 인수한 거래로 얻은 이익에는 제4조 제1항 제6호를 근거로도 증여세를 과세할 수 없다고 하였다. 이와 달리 처분이 적법하다고 본 원심을 파기환송하였다. 인수 당시 최대주주 -/
def «2020두53224-1» : Facts := { date := 20160906, kind := .convertible, relation := some false, dispDate := some 20180208 }

/-- 2022두62208-1 (선고 20240412). 제40조 제1항 제2호 (나)목은 주주와 발행법인 간 특수관계 및 발행법인 또는 자본시장법 제9조 제12항의 인수인으로부터의 인수·취득을 요건으로 과세의 범위와 한계를 설정한 것이므로, 발행법인이나 인수인으로부터 취득한 것이 아닌 신주인수권증권의 행사 이익에는 제4조 제1항 제6호를 근거로도 과세할 수 없다고 하였다. 원심의 이유 설시에 일부 부적절한 부분 -/
def «2022두62208-1» : Facts := { date := 20160307, kind := .convertible, relation := some true, dispDate := some 20180501 }

/-- 2021두44951-1 (선고 20240416). 경정청구 거부처분 사건이다. 제40조 제1항 제2호 (나)목은 발행법인 또는 구 자본시장법 제9조 제12항의 인수인으로부터의 인수·취득 등을 요건으로 과세의 범위와 한계를 설정한 것이어서, 발행법인이나 인수인으로부터 취득한 것이 아닌 신주인수권증권의 행사 이익에는 제4조 제1항 제6호를 근거로도 과세할 수 없다고 하였다. 원심의 이유 설시에 일부 부적절한  -/
def «2021두44951-1» : Facts := { date := 20161231, kind := .convertible }

/-- 2022두42228-1 (선고 20250424). 과세조항의 과세대상은 '타인의 기여에 의한 재산가치 증가'가 아니라 기존 주주로부터 신주인수인에게 무상 이전되는 증자 이익이므로, 이를 증여자인 기존 주주에게 신고기한 내 반환하면 제4조 제4항 전단 비과세조항을 적용할 수 있다고 하여 원심의 이유를 바로잡았다. 그러나 원고는 주식대금 납입일이 속하는 달의 말일부터 3개월이 지난 2016. 12. 31. 기 -/
def «2022두42228-1» : Facts := { date := 20160729, kind := .capIncrease, sub := some .lowDirect, dispDate := some 20190306 }

/-- 2025두32962-1 (선고 20251106). 원심은 특수관계인이 아닌 자 간의 거래에는 거래의 관행상 정당한 사유를 고려하여 과세 여부를 판단해야 한다고 보았으나, 대법원은 (다)목과 제4조 제1항 제4호의 법문에 없는 '거래의 관행상 정당한 사유'를 고려해서는 안 된다고 하여 이를 배척하였다. 다만 기존 주주의 신주인수권이 법률상 미치지 않거나 이에 준하는 증자(회생계획 또는 그에 준하는 기업구조조 -/
def «2025두32962-1» : Facts := { date := 20160610, kind := .capIncrease, sub := some .lowDirect, relation := some false, issuerListed := some true, dispDate := some 20210510 }

/-- 2025두34494-1 (선고 20251204). 각 대여금 채권의 소멸시효는 성립한 때부터 5년의 상사시효가 지난 2017년 전에 완성되었으므로, 채권이 2017년 이후에도 존재함을 전제로 2017~2020년의 이자 상당 이익을 특정법인의 이익으로 본 처분은 위법하다는 원심 판단을 정당하다고 하여 상고를 기각하였다. 시효 완성 후에는 채권의 존속을 전제로 하는 증여의제 요건이 충족되지 않는다는 것이다.  -/
def «2025두34494-1» : Facts := { date := 20191231, kind := .specificCorp, method := some .transactionShare, corp := some .controlled, txExists := some false, dispDate := some 20211217, controlBp := some 7040 }

/-- 2025두34823-1 (선고 20260115). 제45조의5 제2항 제2호 거래의 증여일인 '거래를 한 날'은 해당 재산의 양도일로서 대금을 청산한 날이라고 보아, 잔금 지급·소유권이전등기일인 2019. 5. 17.을 증여일로 본 원심 전제를 지지하였다. 토지 시가를 제1차 담보신탁계약상 수익권증서 발행금액 324억 원과 임대보증금 1억 원을 합한 325억 원으로 보아 200억 원에 양도한 것이 저가양도 -/
def «2025두34823-1» : Facts := { date := 20190517, kind := .specificCorp, method := some .transactionShare, corp := some .controlled, relation := some true, dispDate := some 20210622, controlBp := some 10000 }

/-- 2025두35812-1 (선고 20260430). 소외 1 회사가 신주발행 당시 발행법인(소외 2 회사) 발행주식총수의 30% 이상을 출자하고 있었고 원고는 발행법인의 이사였으므로, 원고는 소외 1 회사가 출자에 의하여 지배하는 법인의 사용인으로서 특수관계인에 해당한다는 원심 판단을 지지하였다. 의결권 행사 제한이나 경제적 연관관계 부재, 신주 인수 포기의 자발성 여부는 과세요건이 아니라고 보아 상고를 기 -/
def «2025두35812-1» : Facts := { date := 20201231, kind := .capIncrease, sub := some .lowNoReallot, relation := some true }

theorem «2013두24495-1_ok» : calibrated «2013두24495-1» = lawful := by decide
theorem «2013두22437-1_ok» : calibrated «2013두22437-1» = lawful := by decide
theorem «2013두13266-1_fail» : calibrated «2013두13266-1» ≠ unlawful := by decide
theorem «2014두37924-1_fail» : calibrated «2014두37924-1» ≠ unlawful := by decide
theorem «2014두5392-1_ok» : calibrated «2014두5392-1» = unlawful := by decide
theorem «2013두14559-1_fail» : calibrated «2013두14559-1» ≠ lawful := by decide
theorem «2013두15224-1_fail» : calibrated «2013두15224-1» ≠ unlawful := by decide
theorem «2013두25177-1_fail» : calibrated «2013두25177-1» ≠ unlawful := by decide
theorem «2016두39726-2_ok» : calibrated «2016두39726-2» = lawful := by decide
theorem «2016두55926-1_fail» : calibrated «2016두55926-1» ≠ unlawful := by decide
theorem «2015두45700-1_fail» : calibrated «2015두45700-1» ≠ unlawful := by decide
theorem «2014두14976-1_ok» : calibrated «2014두14976-1» = lawful := by decide
theorem «2014두14976-2_ok» : calibrated «2014두14976-2» = lawful := by decide
theorem «2015두3096-1_ok» : calibrated «2015두3096-1» = lawful := by decide
theorem «2012두27787-1_ok» : calibrated «2012두27787-1» = unlawful := by decide
theorem «2015두40941-1_fail» : calibrated «2015두40941-1» ≠ unlawful := by decide
theorem «2015두41821-1_fail» : calibrated «2015두41821-1» ≠ unlawful := by decide
theorem «2016두59546-1_fail» : calibrated «2016두59546-1» ≠ unlawful := by decide
theorem «2016두59546-2_ok» : calibrated «2016두59546-2» = unlawful := by decide
theorem «2017두52030-1_fail» : calibrated «2017두52030-1» ≠ unlawful := by decide
theorem «2017두55268-1_fail» : calibrated «2017두55268-1» ≠ unlawful := by decide
theorem «2017두55268-2_ok» : calibrated «2017두55268-2» = unlawful := by decide
theorem «2017두57899-1_fail» : calibrated «2017두57899-1» ≠ unlawful := by decide
theorem «2017두57899-2_ok» : calibrated «2017두57899-2» = unlawful := by decide
theorem «2017두47847-1_fail» : calibrated «2017두47847-1» ≠ unlawful := by decide
theorem «2017두47847-2_ok» : calibrated «2017두47847-2» = unlawful := by decide
theorem «2017두49560-1_fail» : calibrated «2017두49560-1» ≠ unlawful := by decide
theorem «2018두33449-1_fail» : calibrated «2018두33449-1» ≠ unlawful := by decide
theorem «2018두33449-2_ok» : calibrated «2018두33449-2» = unlawful := by decide
theorem «2018두65538-1_ok» : calibrated «2018두65538-1» = lawful := by decide
theorem «2019두35695-1_fail» : calibrated «2019두35695-1» ≠ unlawful := by decide
theorem «2019두35695-2_fail» : calibrated «2019두35695-2» ≠ unlawful := by decide
theorem «2017두66244-1_ok» : calibrated «2017두66244-1» = lawful := by decide
theorem «2021두33937-1_fail» : calibrated «2021두33937-1» ≠ unlawful := by decide
theorem «2019두39635-1_fail» : calibrated «2019두39635-1» ≠ unlawful := by decide
theorem «2019두39635-2_fail» : calibrated «2019두39635-2» ≠ unlawful := by decide
theorem «2019두56319-1_fail» : calibrated «2019두56319-1» ≠ unlawful := by decide
theorem «2019두56319-2_fail» : calibrated «2019두56319-2» ≠ unlawful := by decide
theorem «2017두52795-1_ok» : calibrated «2017두52795-1» = lawful := by decide
theorem «2020두52214-1_ok» : calibrated «2020두52214-1» = lawful := by decide
theorem «2020두52214-2_ok» : calibrated «2020두52214-2» = lawful := by decide
theorem «2017두45742-1_ok» : calibrated «2017두45742-1» = lawful := by decide
theorem «2019두19-1_fail» : calibrated «2019두19-1» ≠ undetermined := by decide
theorem «2023두32839-1_fail» : calibrated «2023두32839-1» ≠ unlawful := by decide
theorem «2019두31921-1_fail» : calibrated «2019두31921-1» ≠ unlawful := by decide
theorem «2018두41327-1_fail» : calibrated «2018두41327-1» ≠ undetermined := by decide
theorem «2020두52405-1_ok» : calibrated «2020두52405-1» = lawful := by decide
theorem «2022두51567-1_ok» : calibrated «2022두51567-1» = lawful := by decide
theorem «2020두51181-1_ok» : calibrated «2020두51181-1» = lawful := by decide
theorem «2020두51181-2_ok» : calibrated «2020두51181-2» = unlawful := by decide
theorem «2020두53224-1_ok» : calibrated «2020두53224-1» = unlawful := by decide
theorem «2022두62208-1_fail» : calibrated «2022두62208-1» ≠ unlawful := by decide
theorem «2021두44951-1_fail» : calibrated «2021두44951-1» ≠ unlawful := by decide
theorem «2022두42228-1_ok» : calibrated «2022두42228-1» = lawful := by decide
theorem «2025두32962-1_fail» : calibrated «2025두32962-1» ≠ undetermined := by decide
theorem «2025두34494-1_ok» : calibrated «2025두34494-1» = unlawful := by decide
theorem «2025두34823-1_ok» : calibrated «2025두34823-1» = lawful := by decide
theorem «2025두35812-1_ok» : calibrated «2025두35812-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2013두24495-1_literal» : literal «2013두24495-1» = lawful := by decide
theorem «2013두22437-1_literal» : literal «2013두22437-1» = lawful := by decide
theorem «2013두13266-1_literal_fails» : literal «2013두13266-1» ≠ unlawful := by decide
theorem «2014두37924-1_literal_fails» : literal «2014두37924-1» ≠ unlawful := by decide
theorem «2014두5392-1_literal» : literal «2014두5392-1» = unlawful := by decide
theorem «2013두14559-1_literal_fails» : literal «2013두14559-1» ≠ lawful := by decide
theorem «2013두15224-1_literal_fails» : literal «2013두15224-1» ≠ unlawful := by decide
theorem «2013두25177-1_literal_fails» : literal «2013두25177-1» ≠ unlawful := by decide
theorem «2016두39726-2_literal» : literal «2016두39726-2» = lawful := by decide
theorem «2016두55926-1_literal_fails» : literal «2016두55926-1» ≠ unlawful := by decide
theorem «2015두45700-1_literal_fails» : literal «2015두45700-1» ≠ unlawful := by decide
theorem «2014두14976-1_literal» : literal «2014두14976-1» = lawful := by decide
theorem «2014두14976-2_literal» : literal «2014두14976-2» = lawful := by decide
theorem «2015두3096-1_literal» : literal «2015두3096-1» = lawful := by decide
theorem «2012두27787-1_literal_fails» : literal «2012두27787-1» ≠ unlawful := by decide
theorem «2015두40941-1_literal_fails» : literal «2015두40941-1» ≠ unlawful := by decide
theorem «2015두41821-1_literal_fails» : literal «2015두41821-1» ≠ unlawful := by decide
theorem «2016두59546-1_literal_fails» : literal «2016두59546-1» ≠ unlawful := by decide
theorem «2016두59546-2_literal» : literal «2016두59546-2» = unlawful := by decide
theorem «2017두52030-1_literal_fails» : literal «2017두52030-1» ≠ unlawful := by decide
theorem «2017두55268-1_literal_fails» : literal «2017두55268-1» ≠ unlawful := by decide
theorem «2017두55268-2_literal» : literal «2017두55268-2» = unlawful := by decide
theorem «2017두57899-1_literal_fails» : literal «2017두57899-1» ≠ unlawful := by decide
theorem «2017두57899-2_literal» : literal «2017두57899-2» = unlawful := by decide
theorem «2017두47847-1_literal_fails» : literal «2017두47847-1» ≠ unlawful := by decide
theorem «2017두47847-2_literal» : literal «2017두47847-2» = unlawful := by decide
theorem «2017두49560-1_literal_fails» : literal «2017두49560-1» ≠ unlawful := by decide
theorem «2018두33449-1_literal_fails» : literal «2018두33449-1» ≠ unlawful := by decide
theorem «2018두33449-2_literal» : literal «2018두33449-2» = unlawful := by decide
theorem «2018두65538-1_literal» : literal «2018두65538-1» = lawful := by decide
theorem «2019두35695-1_literal_fails» : literal «2019두35695-1» ≠ unlawful := by decide
theorem «2019두35695-2_literal_fails» : literal «2019두35695-2» ≠ unlawful := by decide
theorem «2017두66244-1_literal» : literal «2017두66244-1» = lawful := by decide
theorem «2021두33937-1_literal_fails» : literal «2021두33937-1» ≠ unlawful := by decide
theorem «2019두39635-1_literal_fails» : literal «2019두39635-1» ≠ unlawful := by decide
theorem «2019두39635-2_literal_fails» : literal «2019두39635-2» ≠ unlawful := by decide
theorem «2019두56319-1_literal_fails» : literal «2019두56319-1» ≠ unlawful := by decide
theorem «2019두56319-2_literal_fails» : literal «2019두56319-2» ≠ unlawful := by decide
theorem «2017두52795-1_literal» : literal «2017두52795-1» = lawful := by decide
theorem «2020두52214-1_literal» : literal «2020두52214-1» = lawful := by decide
theorem «2020두52214-2_literal» : literal «2020두52214-2» = lawful := by decide
theorem «2017두45742-1_literal» : literal «2017두45742-1» = lawful := by decide
theorem «2019두19-1_literal_fails» : literal «2019두19-1» ≠ undetermined := by decide
theorem «2023두32839-1_literal_fails» : literal «2023두32839-1» ≠ unlawful := by decide
theorem «2019두31921-1_literal_fails» : literal «2019두31921-1» ≠ unlawful := by decide
theorem «2018두41327-1_literal_fails» : literal «2018두41327-1» ≠ undetermined := by decide
theorem «2020두52405-1_literal» : literal «2020두52405-1» = lawful := by decide
theorem «2022두51567-1_literal» : literal «2022두51567-1» = lawful := by decide
theorem «2020두51181-1_literal» : literal «2020두51181-1» = lawful := by decide
theorem «2020두51181-2_literal» : literal «2020두51181-2» = unlawful := by decide
theorem «2020두53224-1_literal» : literal «2020두53224-1» = unlawful := by decide
theorem «2022두62208-1_literal_fails» : literal «2022두62208-1» ≠ unlawful := by decide
theorem «2021두44951-1_literal_fails» : literal «2021두44951-1» ≠ unlawful := by decide
theorem «2022두42228-1_literal» : literal «2022두42228-1» = lawful := by decide
theorem «2025두32962-1_literal_fails» : literal «2025두32962-1» ≠ undetermined := by decide
theorem «2025두34494-1_literal» : literal «2025두34494-1» = unlawful := by decide
theorem «2025두34823-1_literal» : literal «2025두34823-1» = lawful := by decide
theorem «2025두35812-1_literal» : literal «2025두35812-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2013두24495-1", «2013두24495-1», lawful),
  ("2013두22437-1", «2013두22437-1», lawful),
  ("2013두13266-1", «2013두13266-1», unlawful),
  ("2014두37924-1", «2014두37924-1», unlawful),
  ("2014두5392-1", «2014두5392-1», unlawful),
  ("2013두14559-1", «2013두14559-1», lawful),
  ("2013두15224-1", «2013두15224-1», unlawful),
  ("2013두25177-1", «2013두25177-1», unlawful),
  ("2016두39726-2", «2016두39726-2», lawful),
  ("2016두55926-1", «2016두55926-1», unlawful),
  ("2015두45700-1", «2015두45700-1», unlawful),
  ("2014두14976-1", «2014두14976-1», lawful),
  ("2014두14976-2", «2014두14976-2», lawful),
  ("2015두3096-1", «2015두3096-1», lawful),
  ("2012두27787-1", «2012두27787-1», unlawful),
  ("2015두40941-1", «2015두40941-1», unlawful),
  ("2015두41821-1", «2015두41821-1», unlawful),
  ("2016두59546-1", «2016두59546-1», unlawful),
  ("2016두59546-2", «2016두59546-2», unlawful),
  ("2017두52030-1", «2017두52030-1», unlawful),
  ("2017두55268-1", «2017두55268-1», unlawful),
  ("2017두55268-2", «2017두55268-2», unlawful),
  ("2017두57899-1", «2017두57899-1», unlawful),
  ("2017두57899-2", «2017두57899-2», unlawful),
  ("2017두47847-1", «2017두47847-1», unlawful),
  ("2017두47847-2", «2017두47847-2», unlawful),
  ("2017두49560-1", «2017두49560-1», unlawful),
  ("2018두33449-1", «2018두33449-1», unlawful),
  ("2018두33449-2", «2018두33449-2», unlawful),
  ("2018두65538-1", «2018두65538-1», lawful),
  ("2019두35695-1", «2019두35695-1», unlawful),
  ("2019두35695-2", «2019두35695-2», unlawful),
  ("2017두66244-1", «2017두66244-1», lawful),
  ("2021두33937-1", «2021두33937-1», unlawful),
  ("2019두39635-1", «2019두39635-1», unlawful),
  ("2019두39635-2", «2019두39635-2», unlawful),
  ("2019두56319-1", «2019두56319-1», unlawful),
  ("2019두56319-2", «2019두56319-2», unlawful),
  ("2017두52795-1", «2017두52795-1», lawful),
  ("2020두52214-1", «2020두52214-1», lawful),
  ("2020두52214-2", «2020두52214-2», lawful),
  ("2017두45742-1", «2017두45742-1», lawful),
  ("2019두19-1", «2019두19-1», undetermined),
  ("2023두32839-1", «2023두32839-1», unlawful),
  ("2019두31921-1", «2019두31921-1», unlawful),
  ("2018두41327-1", «2018두41327-1», undetermined),
  ("2020두52405-1", «2020두52405-1», lawful),
  ("2022두51567-1", «2022두51567-1», lawful),
  ("2020두51181-1", «2020두51181-1», lawful),
  ("2020두51181-2", «2020두51181-2», unlawful),
  ("2020두53224-1", «2020두53224-1», unlawful),
  ("2022두62208-1", «2022두62208-1», unlawful),
  ("2021두44951-1", «2021두44951-1», unlawful),
  ("2022두42228-1", «2022두42228-1», lawful),
  ("2025두32962-1", «2025두32962-1», undetermined),
  ("2025두34494-1", «2025두34494-1», unlawful),
  ("2025두34823-1", «2025두34823-1», lawful),
  ("2025두35812-1", «2025두35812-1», lawful)
]

end VJK.Gift.CapitalDeal.Validation
