import VerifiedJudgeKr.CIT.Deduction

/-!
# 손금 보정용 판례 (2000~2014년 선고)

`scripts/cit19/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.Deduction.Calibration

open Verdict

/-- 98두9363-1 (선고 20010508). 법인세의 손금불산입에 관한 구 법인세법 제16조 제3호를 준용하는 제43조 제7항의 취지상 미지급법인세는 청산소득 계산에서 자산총액에서 공제되지 않으며, 특별부가세도 성질상 법인세와 구별할 필요가 없어 공제할 수 없다고 보았다. 특별부가세를 공제해야 한다는 원고 주장을 배척한 원심을 지지하였다. -/
def «98두9363-1» : Facts := { date := 20010508, expense := some .other, disallowed := some true }

/-- 2001두489-1 (선고 20020924). 채무자 부도 3일 만에 사업연도가 종료되어 잔존재산 정리도 시작되지 않았고 대위변제 상당부분이 1997년에 이루어지는 등 1996 사업연도에는 회수불능이 객관적으로 확정되지 않았다는 원심 판단을 지지하였다. 회수불능 확정 시기는 1997 사업연도 이후라고 보았다. -/
def «2001두489-1» : Facts := { date := 19961231, expense := some .loss, spent := some false }

/-- 2001두489-2 (선고 20020924). 대표이사의 부동산 증여는 회사가 자산수증이익으로 익금산입한 것으로서 공동연대보증인 부담부분의 이행으로 볼 수 없으므로, 해당 대위변제금 12억여 원이 구상불능 손실로 확정되었다는 원고 주장을 배척한 원심을 지지하였다. -/
def «2001두489-2» : Facts := { date := 19961231, expense := some .loss, spent := some false }

/-- 2002두2673-1 (선고 20031127). 종업원들은 무보수로 근로하였고 가공계상 인건비는 경리책임자가 일괄 수령하여 종교공동체 운영비 등으로 사용하였으므로 임금 지급도 임금채무 부담도 없다고 보아, 가공 인건비와 퇴직급여충당금 전액을 손금불산입한 처분을 정당하다고 한 원심을 지지하였다. 도시근로자 평균 가계지출 상당 임금의 손금 산입 주장도 배척되었다. -/
def «2002두2673-1» : Facts := { date := 20031127, expense := some .other, spent := some false }

/-- 2002두2673-3 (선고 20031127). 원고가 대응 필요경비 지출에 관한 장부·증빙을 전혀 제출하지 않아 누락 비용의 존재를 인정할 증거가 없으므로 총손금에 이미 포함된 것으로 보아야 한다는 원심을 지지하였다. -/
def «2002두2673-3» : Facts := { date := 20031127, expense := some .other, spent := some false }

/-- 2003두6559-1 (선고 20031212). 판매촉진비 예산을 미리 편성하고 대리점 매출·판매목표 등을 분석하여 판매촉진 목적으로 정품을 지원한 경위에 비추어 접대비가 아니라 제품 판매에 직접 관련된 판매부대비용으로서 손금산입되어야 한다고 보아 접대비 한도 손금불산입 처분을 위법하다고 한 원심 결론을 지지하였다. 1993 사업연도 지출이다. -/
def «2003두6559-1» : Facts := { date := 20031212, expense := some .other, business := some true, ordinary := some true, spent := some true, disallowed := some false }

/-- 2001두1949-1 (선고 20040318). 공과금은 사업경비 성격이어서 손금산입이 원칙이고 법률이 정한 경우에만 예외적으로 부정되므로, 열거된 공과금만 손금산입하도록 한 시행령 제25조 제1항은 모법의 위임범위를 벗어나 무효라고 보았다. 무효인 시행령에 따라 택지초과소유부담금을 손금불산입하여 과다신고한 경우 감액경정청구를 받아들여야 한다는 원심을 지지하였다(대법관 전원 일치). -/
def «2001두1949-1» : Facts := { date := 20040318, expense := some .other, business := some true, disallowed := some false }

/-- 2003두6870-1 (선고 20040923). 가지급금 채권은 회사정리개시 당시 부외부채에 상응하여 특수관계자에 대해 허위로 계상한 가공채권이므로, 이를 기업회계상 바로잡는다고 하여 손금산입이 허용되는 대손금이 될 수 없다는 원심을 지지하였다. 1998 사업연도 손금불산입은 정당하다. -/
def «2003두6870-1» : Facts := { date := 20040923, expense := some .loss, spent := some false }

/-- 2004두14168-1 (선고 20050610). 세금계산서 발행자가 실물거래 없는 자료상으로 판명되었고, 원고가 불특정 다수 주유소로부터 경유를 구입하였다는 주장을 인정할 증거가 없으므로 해당 공급가액을 손금부인한 처분이 적법하다는 원심을 지지하였다. 1997 사업연도 신고분이다. -/
def «2004두14168-1» : Facts := { date := 20050610, expense := some .other, spent := some false }

/-- 2005두3851-2 (선고 20060928). 판매확장 조직 운영, 수당 지급절차 등에 비추어 판매확장수당이 가공경비라는 증거는 믿기 어렵고 오히려 실제 판매확장요원에게 지급되었다고 보아, 가공경비를 전제로 한 제2처분을 위법하다고 한 원심을 지지하여 피고 상고를 기각하였다. -/
def «2005두3851-2» : Facts := { date := 20060928, expense := some .other, spent := some true }

/-- 2005두4731-3 (선고 20061123). 대위변제 당시 주채무자가 이미 부도로 국세결손처분을 받아 구상권을 행사할 수 없었고 다른 연대보증인에 대한 구상채권도 발생할 여지가 없으므로 당해 사업연도 대손금으로 손금산입함이 상당하다고 보았다. 다만 원심이 구상채권의 손금산입 여부를 심리하지 않고 처분 전부를 취소하여 2000 사업연도 부분을 파기환송하였다. -/
def «2005두4731-3» : Facts := { date := 20061123, expense := some .loss, spent := some true }

/-- 2005두4731-4 (선고 20061123). 주채무자가 화의인가결정을 받아 2004년 이후 구상권 행사가 가능한 상태였으므로 대위변제 당시 대손요건을 충족하지 못하여 곧바로 당해 사업연도 손금으로 산입할 수 없다고 보았다. 이를 심리하지 않고 처분을 전부 취소한 원심을 대손요건 법리오해·심리미진으로 파기환송하였다. -/
def «2005두4731-4» : Facts := { date := 20061123, expense := some .loss, spent := some false }

/-- 2005두12251-1 (선고 20070614). 지연이자 중 불량품으로 인하여 발생한 부분은 수출상이 부담하여야 할 비용으로서 손금산입 대상이라는 원심을 지지하여 피고 상고를 기각하였다. -/
def «2005두12251-1» : Facts := { date := 20070614, expense := some .interest, business := some true }

/-- 2005두12251-2 (선고 20070614). 현지법인이 수입물품 판매 즉시 대금을 지급하기로 약정하였으므로 지연이자는 수출상이 당연히 부담할 수출부대비용이라는 원고 주장을 증거 부족으로 배척하고 손금산입 대상이 아니라고 한 원심을 지지하였다. 법원은 수출상이 부담할 비용임이 입증되지 않았다고만 하였으므로 business_related는 null로 둔다. -/
def «2005두12251-2» : Facts := { date := 20070614, expense := some .interest, business := some false }

/-- 2005두12251-3 (선고 20070614). 보증신용장 발급 수수료는 해외현지법인들이 부담할 비용을 대신 지급한 것으로서 특별한 사정이 없는 한 원고의 사업과 관련하여 발생한 통상적이거나 수익과 직접 관련된 비용이 아니어서 손금산입 대상이 아니라는 원심을 지지하였다. -/
def «2005두12251-3» : Facts := { date := 20070614, expense := some .other, business := some false, ordinary := some false }

/-- 2005두11234-1 (선고 20070628). 1998 사업연도에 지급한 일반공제권유비 103억여 원은 원고의 사업과 관련하여 지출된 비용으로서 일반적으로 용인되는 통상적인 것이거나 수익과 직접 관련된 것으로 손금산입 대상이라는 원심을 지지하였다. -/
def «2005두11234-1» : Facts := { date := 20070628, expense := some .other, business := some true, ordinary := some true, spent := some true }

/-- 2005두11234-2 (선고 20070628). 원고 소유 물건의 공제 가입은 회사 방침에 따른 것일 뿐 담당 직원의 노력에 의한 성과라 할 수 없으므로 물건공제권유비 2억여 원은 손금산입 대상이 아니라는 원심을 지지하였다. 판결은 일반공제권유비와 대비하여 통상성·수익관련성을 부정한 취지로 읽히나 명시적 요건 언급은 없다. -/
def «2005두11234-2» : Facts := { date := 19981231, expense := some .other, ordinary := some false, spent := some true }

/-- 2005두8924-1 (선고 20071025). 주가지수는 유가증권이 아니고 선물거래는 정산차액만 결제하므로 주가지수선물 매각대금은 접대비 한도 기준 수입금액에 포함되지 않는다는 원심을 지지하였다. 이에 따라 한도가 늘지 않아 한도 초과 접대비 손금불산입이 유지되는 방향이다(직접 쟁점은 한도 기준금액 산정). -/
def «2005두8924-1» : Facts := { date := 20071025, expense := some .entertainment, disallowed := some true }

/-- 2005두8924-3 (선고 20071025). 유가증권 매각대금은 매매수익 목적 거래 대금만을 의미하지 않으므로 당일 동일가격 채권 매각대금도 포함된다는 원심을 지지하여 피고 상고를 기각하였다. 한도 기준금액이 늘어나 그 범위에서 접대비가 손금 인정되는 방향이다(직접 쟁점은 한도 기준금액 산정). -/
def «2005두8924-3» : Facts := { date := 20071025, expense := some .entertainment, disallowed := some false }

/-- 2005두8924-4 (선고 20071025). 투자자문 수수료는 실질적 투자자문 대가와 투자자문회사들이 고객 자금을 원고 계좌로 운용하여 거래수수료 수입을 올려준 대가로 이루어져 판매부대비용이고 접대비에 포함시켜서는 안 된다는 원심을 지지하였다. -/
def «2005두8924-4» : Facts := { date := 20071025, expense := some .other, business := some true, ordinary := some true, disallowed := some false }

/-- 2005두4755-2 (선고 20071115). 중도해지 후 임차인이 렌탈자산을 반환하지 않아 대여업체가 반환청구권에 갈음하는 손해배상채권을 취득하였으므로 그 렌탈자산은 더 이상 사업에 공하여지지 않는 자산으로서 감가상각 대상이 아니라는 원심을 지지하였다. -/
def «2005두4755-2» : Facts := { date := 20071115, expense := some .other, business := some false }

/-- 2005두9552-1 (선고 20071129). 조기 초과인수가 합리화기준 위반은 아니므로 손금산입할 수 있되, 초과액은 즉시가 아니라 합리화기준의 시기·인수예정액에 따라 차후 순차로 손금산입하여야 한다고 보았다. 손금산입하지 못한 실제인수액을 손금에 산입할 수 있다고 한 원심을 지지하여 피고 상고를 배척하였다(1998 사업연도). -/
def «2005두9552-1» : Facts := { date := 20071129, expense := some .loss, disallowed := some false }

/-- 2005두9552-3 (선고 20071129). 재평가적립금 자본전입 무상주는 장부가액이 0이나 이를 다시 자산재평가법에 의해 재평가하면 재평가차액이 장부가액이 되므로 구 법인세법 제18조의3 제2항 제1호의 '다른 법인의 주식'에 해당한다고 보아, 이를 부정한 원심을 차입금과다법인 지급이자 손금불산입 법리오해로 파기하였다. -/
def «2005두9552-3» : Facts := { date := 20071129, expense := some .interest, disallowed := some true }

/-- 2006두1098-1 (선고 20080710). 지급 상대방이 사업자가 아닌 지국 직원들이고 거래수량·금액과 무관하게 모든 지국에 지급되었으며 노고 치하와 친목으로 거래관계를 원활히 하려는 의도였으므로 접대비라는 원심을 지지하였다. 접대비로 분류되어 접대비 손금산입 한도 규정의 적용을 받는다는 의미이며, 한도초과 금액은 판결문에 명시되지 않았다. -/
def «2006두1098-1» : Facts := { date := 20080710, expense := some .entertainment, business := some true, disallowed := some true }

/-- 2006두1098-2 (선고 20080710). 인쇄비로 대체하지 않고 장기간 회수하지 않은 선급금 5억 원은 실질적으로 장기 무상대여로서 업무무관 가지급금이고 부당행위계산(무상대부)에도 해당하므로, 지급이자 상당액 손금불산입과 인정이자 익금산입이 적법하다는 원심을 지지하였다. -/
def «2006두1098-2» : Facts := { date := 20080710, expense := some .interest, business := some false, disallowed := some true }

/-- 2006두1098-3 (선고 20080710). 채무자가 1995. 1.경 부도 후 사실상 폐업 상태로 집행 가능한 자산이 없고 가압류 부동산에서도 배당 여지가 없었으므로 대손 계상한 1995 사업연도 당시 회수가 객관적으로 불가능하여 그 사업연도 대손금에 해당한다는 원심을 지지하여 피고 상고를 기각하였다. -/
def «2006두1098-3» : Facts := { date := 20080710, expense := some .loss, spent := some true }

/-- 2008두7779-1 (선고 20090623). 수탁고 격감과 대규모 해지·인출사태를 방지하기 위해 다른 시중은행들과 협의하여 지출하였고 다른 은행들도 같은 방식으로 지출한 점 등에 비추어 사업상 필요하고 통상적인 것이라는 원심을 지지하였다. 지출 자체의 위법성(구 신탁업법 위반) 주장에도 위법비용 손금 법리에 따라 손금산입을 인정하였다. against_social_order=false는 판결이 '특별한 -/
def «2008두7779-1» : Facts := { date := 20090623, expense := some .illegal, business := some true, ordinary := some true, spent := some true, antiSocial := some false }

/-- 2008두7779-2 (선고 20090623). 보전금은 접대·향응 등의 방식이 아니고 외환위기 하 불가피한 방편으로 지출된 것이어서 접대비가 아니므로, 원심의 판단누락은 결과에 영향이 없다고 하였다. 기부금 주장은 상고심에서 처음 제기되어 적법한 상고이유가 아니라고 하였다. -/
def «2008두7779-2» : Facts := { date := 20090623, expense := some .other, business := some true, disallowed := some false }

/-- 2007두10389-3 (선고 20090709). 판촉물제작비 1억 9,600여만 원은 원고 발행 월간지 등의 판매와 관련한 사은품·답례품 증정 지출로서 판매부대비용이라는 원심을 지지하였다. -/
def «2007두10389-3» : Facts := { date := 20090709, expense := some .other, business := some true, ordinary := some true, disallowed := some false }

/-- 2007두10389-4 (선고 20090709). 판촉물제작비와 경조화환비를 제외한 나머지는 지출대상이 거래처 등 특정인에게 한정되고 내용이 주로 식비·숙박비 등이므로 접대비라는 원심을 지지하였다. 접대비로 분류되어 한도 규정 적용 대상이 된다는 의미이며 한도초과 금액은 판결문에 명시되지 않았다. -/
def «2007두10389-4» : Facts := { date := 20090709, expense := some .entertainment, business := some true, disallowed := some true }

/-- 2007두10389-5 (선고 20090709). 1998·1999 사업연도에 받은 어음채권이 모두 부도발생일부터 6월 이상 경과하였으므로 구 법인세법 제34조 제2항의 대손금으로 손금산입할 수 있다는 원심을 지지하여 피고 상고를 배척하였다. -/
def «2007두10389-5» : Facts := { date := 20090709, expense := some .loss, spent := some true }

/-- 2007두4049-1 (선고 20090709). 원고가 대가를 지급하고 리스물건을 구입하여 실제로 제품생산 등에 사용하며 현실적으로 지배하였으므로, 원인행위에 하자가 있더라도 반환될 때까지는 사업에 실질적으로 제공한 자산으로서 감가상각 대상이라는 원심 결론을 지지하였다(1997·1998 사업연도 계상분). -/
def «2007두4049-1» : Facts := { date := 20090709, expense := some .other, business := some true, spent := some true }

/-- 2007두12422-1 (선고 20091112). 영업부진 지역 신규시장 개척과 판매촉진 목적으로 사전약정에 따라 제한적으로 지급되었고 매출 대비 비중이 크지 않으며 담배사업법 취지상 법률상 허용되지 않거나 사회질서에 위반된다고 할 수 없으므로, 일반적으로 용인되는 통상적인 판매부대비용이라는 원심을 지지하였다. 이를 접대비 한도초과액으로 전부 손금불산입한 처분은 위법하다(1999~2002 사업연도). -/
def «2007두12422-1» : Facts := { date := 20091112, expense := some .other, business := some true, ordinary := some true, spent := some true, disallowed := some false, antiSocial := some false }

/-- 2007두11955-1 (선고 20091210). 적어도 전 판매점 발행 어음채무액은 사업 개시를 위해 면책적으로 인수하면서 구상권을 포기한 것으로서 시행규칙 제12조 제1항 제2호의 '기부금 등'에 해당하는 영업권이고 사업개시일(2001. 10. 4.경)에 취득한 것이므로 그 감가상각비를 손금에 산입할 수 있다고 보았다. 쟁점채무액 전액이 영업권이 아니라고 하여 감가상각비 전액 손금부인을 유지한 원심을  -/
def «2007두11955-1» : Facts := { date := 20091210, expense := some .other, business := some true }

/-- 2008두12320-1 (선고 20110127). 쟁점 1 판매수수료는 구 방문판매법의 지급한도를 위반하거나 '방판마케팅 플랜'의 약정을 초과하여 임의로 지급한 것으로서 상품판매에 직접 관련하여 정상적으로 소요되는 비용이라 할 수 없고, 특별보너스 포함 여부도 확인할 수 없어 전액을 고정거래처인 판매원들에 대한 접대비로 보아야 한다는 원심을 지지하였다. 접대비로 보아 한 부과처분이 적법하다는 취지이며, 위 -/
def «2008두12320-1» : Facts := { date := 20110127, expense := some .entertainment, ordinary := some false, disallowed := some true }

/-- 2008두2330-1 (선고 20110210). 합병에 따른 구주의 신주로의 교체는 자산의 대체에 불과하여 그 차액 약 179억 원은 자산의 평가차손이고, 주식 교체를 손실 실현으로 보는 명문 규정도 없으므로 1998 사업연도 손금에 산입할 수 없다는 원심을 지지하였다. 그와 같은 회계처리가 공정·타당한 기업회계기준이나 관행에 따른 것이라고 볼 수도 없다는 원심 판단도 수긍하였다. -/
def «2008두2330-1» : Facts := { date := 20110210, expense := some .loss, spent := some false }

/-- 2007두21587-2 (선고 20110224). 1995년 지급한 위성방송사업단 인건비 2억여 원은 사업권을 취득하지 못하여 구 법인세법 시행규칙 [별표 4]의 무형고정자산에 해당하지 않으므로 당기비용으로 손금산입되어야 하고, 이를 자산 취득가액으로 보아 손금불산입한 부분은 위법하다는 원심을 지지하여 피고 상고를 배척하였다. -/
def «2007두21587-2» : Facts := { date := 20110224, expense := some .other, spent := some true }

/-- 2010두14329-1 (선고 20120927). 세무조사 당시 원고 대표이사 명의로 추가 노무비가 없다는 확인서를 제출한 점 등에 비추어 2003·2005 사업연도 계상 노무비 중 일부를 가공노무비로 보아 손금불산입하고, 추가 지급 주장 특별상여금 등은 실제 지출 증거가 없어 손금산입할 수 없다는 원심을 지지하였다. -/
def «2010두14329-1» : Facts := { date := 20120927, expense := some .other, spent := some false }

/-- 2010두14329-4 (선고 20120927). 원고는 공사 수주를 위해 어쩔 수 없이 공상처리비 약정에 동의하였고 그 지급은 하도급 공사대금과 대가관계에 있어 수익과 직접 관련된 비용이므로 접대비가 아니라고 보았다. 지급의무 없는 비용 지급으로서 채권 포기에 해당한다며 전부를 접대비 한도초과액으로 손금불산입한 처분을 적법하다 한 원심의 2005 사업연도 부분을 파기환송하였다. -/
def «2010두14329-4» : Facts := { date := 20120927, expense := some .other, business := some true, ordinary := some true, spent := some true, disallowed := some false }

/-- 2010두17847-1 (선고 20130411). 부동산이 상품으로 판매되는 경우 매입가액은 현금 지급이든 매입채무 부담이든 가액이 확정되면 양도금액이 익금으로 귀속되는 사업연도의 손금에 산입되어야 하고 현실 지출을 요하지 않으므로, 미지급 잔금은 매입채무로서 2002 사업연도 손금이라고 보았다. 실질적으로 소요된 비용이 아니라며 손금불산입을 적법하다 한 원심을 파기환송하였다. actually_spent= -/
def «2010두17847-1» : Facts := { date := 20130411, expense := some .other, spent := some true }

/-- 2010두17847-2 (선고 20130411). 13억 원 별도 채무 부담 주장은 원심의 사실인정을 다투는 것에 불과하다고 하였다. 계약금 18억 5,000만 원은 나중에 지급하도록 확정되었더라도 그 채무가 확정된 때의 손금으로 볼 수 있을지언정 2002 사업연도 손금은 아니라고 하였다. -/
def «2010두17847-2» : Facts := { date := 20130411, expense := some .other, spent := some false }

/-- 2013두673-1 (선고 20130523). 쟁점금액은 주식 취득의 대가로서 자본감소절차의 일환인 주식 유상소각에 의한 자본의 환급에 해당하므로, 손해배상 약정을 이유로 한 별도 비용이라거나 일부가 출자전환 대출금 이자비용이라는 원고 주장을 배척한 원심을 지지하였다. 자본거래라는 이유이므로 holding_reason은 other이다. -/
def «2013두673-1» : Facts := { date := 20130523, expense := some .other, spent := some true, disallowed := some true }

/-- 2012두23341-1 (선고 20140820). 2001~2004 사업연도 지급 경영자문료 중 14개 항목 67억여 원은 원고의 사업과 관련하여 발생하였거나 수익과 직접 관련된 것으로 보이지 않고, 상응하는 용역이 실제 제공되었다거나 수익발생과 합리적 관련이 있다는 원고의 증명이 부족하다는 원심을 지지하였다. -/
def «2012두23341-1» : Facts := { date := 20140820, expense := some .other, business := some false, ordinary := some false }

theorem «98두9363-1_ok» : calibrated «98두9363-1» = notDeductible := by decide
theorem «2001두489-1_ok» : calibrated «2001두489-1» = notDeductible := by decide
theorem «2001두489-2_ok» : calibrated «2001두489-2» = notDeductible := by decide
theorem «2002두2673-1_ok» : calibrated «2002두2673-1» = notDeductible := by decide
theorem «2002두2673-3_ok» : calibrated «2002두2673-3» = notDeductible := by decide
theorem «2003두6559-1_ok» : calibrated «2003두6559-1» = deductible := by decide
theorem «2001두1949-1_ok» : calibrated «2001두1949-1» = deductible := by decide
theorem «2003두6870-1_ok» : calibrated «2003두6870-1» = notDeductible := by decide
theorem «2004두14168-1_ok» : calibrated «2004두14168-1» = notDeductible := by decide
theorem «2005두3851-2_ok» : calibrated «2005두3851-2» = deductible := by decide
theorem «2005두4731-3_ok» : calibrated «2005두4731-3» = deductible := by decide
theorem «2005두4731-4_ok» : calibrated «2005두4731-4» = notDeductible := by decide
theorem «2005두12251-1_ok» : calibrated «2005두12251-1» = deductible := by decide
theorem «2005두12251-2_ok» : calibrated «2005두12251-2» = notDeductible := by decide
theorem «2005두12251-3_ok» : calibrated «2005두12251-3» = notDeductible := by decide
theorem «2005두11234-1_ok» : calibrated «2005두11234-1» = deductible := by decide
theorem «2005두11234-2_ok» : calibrated «2005두11234-2» = notDeductible := by decide
theorem «2005두8924-1_ok» : calibrated «2005두8924-1» = notDeductible := by decide
theorem «2005두8924-3_ok» : calibrated «2005두8924-3» = deductible := by decide
theorem «2005두8924-4_ok» : calibrated «2005두8924-4» = deductible := by decide
theorem «2005두4755-2_ok» : calibrated «2005두4755-2» = notDeductible := by decide
theorem «2005두9552-1_ok» : calibrated «2005두9552-1» = deductible := by decide
theorem «2005두9552-3_ok» : calibrated «2005두9552-3» = notDeductible := by decide
theorem «2006두1098-1_ok» : calibrated «2006두1098-1» = notDeductible := by decide
theorem «2006두1098-2_ok» : calibrated «2006두1098-2» = notDeductible := by decide
theorem «2006두1098-3_ok» : calibrated «2006두1098-3» = deductible := by decide
theorem «2008두7779-1_ok» : calibrated «2008두7779-1» = deductible := by decide
theorem «2008두7779-2_ok» : calibrated «2008두7779-2» = deductible := by decide
theorem «2007두10389-3_ok» : calibrated «2007두10389-3» = deductible := by decide
theorem «2007두10389-4_ok» : calibrated «2007두10389-4» = notDeductible := by decide
theorem «2007두10389-5_ok» : calibrated «2007두10389-5» = deductible := by decide
theorem «2007두4049-1_ok» : calibrated «2007두4049-1» = deductible := by decide
theorem «2007두12422-1_ok» : calibrated «2007두12422-1» = deductible := by decide
theorem «2007두11955-1_ok» : calibrated «2007두11955-1» = deductible := by decide
theorem «2008두12320-1_ok» : calibrated «2008두12320-1» = notDeductible := by decide
theorem «2008두2330-1_ok» : calibrated «2008두2330-1» = notDeductible := by decide
theorem «2007두21587-2_ok» : calibrated «2007두21587-2» = deductible := by decide
theorem «2010두14329-1_ok» : calibrated «2010두14329-1» = notDeductible := by decide
theorem «2010두14329-4_ok» : calibrated «2010두14329-4» = deductible := by decide
theorem «2010두17847-1_ok» : calibrated «2010두17847-1» = deductible := by decide
theorem «2010두17847-2_ok» : calibrated «2010두17847-2» = notDeductible := by decide
theorem «2013두673-1_ok» : calibrated «2013두673-1» = notDeductible := by decide
theorem «2012두23341-1_ok» : calibrated «2012두23341-1» = notDeductible := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두9363-1_literal» : literal «98두9363-1» = notDeductible := by decide
theorem «2001두489-1_literal» : literal «2001두489-1» = notDeductible := by decide
theorem «2001두489-2_literal» : literal «2001두489-2» = notDeductible := by decide
theorem «2002두2673-1_literal» : literal «2002두2673-1» = notDeductible := by decide
theorem «2002두2673-3_literal» : literal «2002두2673-3» = notDeductible := by decide
theorem «2003두6559-1_literal» : literal «2003두6559-1» = deductible := by decide
theorem «2001두1949-1_literal» : literal «2001두1949-1» = deductible := by decide
theorem «2003두6870-1_literal» : literal «2003두6870-1» = notDeductible := by decide
theorem «2004두14168-1_literal» : literal «2004두14168-1» = notDeductible := by decide
theorem «2005두3851-2_literal» : literal «2005두3851-2» = deductible := by decide
theorem «2005두4731-3_literal» : literal «2005두4731-3» = deductible := by decide
theorem «2005두4731-4_literal» : literal «2005두4731-4» = notDeductible := by decide
theorem «2005두12251-1_literal» : literal «2005두12251-1» = deductible := by decide
theorem «2005두12251-2_literal» : literal «2005두12251-2» = notDeductible := by decide
theorem «2005두12251-3_literal» : literal «2005두12251-3» = notDeductible := by decide
theorem «2005두11234-1_literal» : literal «2005두11234-1» = deductible := by decide
theorem «2005두11234-2_literal_fails» : literal «2005두11234-2» ≠ notDeductible := by decide
theorem «2005두8924-1_literal» : literal «2005두8924-1» = notDeductible := by decide
theorem «2005두8924-3_literal» : literal «2005두8924-3» = deductible := by decide
theorem «2005두8924-4_literal» : literal «2005두8924-4» = deductible := by decide
theorem «2005두4755-2_literal» : literal «2005두4755-2» = notDeductible := by decide
theorem «2005두9552-1_literal» : literal «2005두9552-1» = deductible := by decide
theorem «2005두9552-3_literal» : literal «2005두9552-3» = notDeductible := by decide
theorem «2006두1098-1_literal» : literal «2006두1098-1» = notDeductible := by decide
theorem «2006두1098-2_literal» : literal «2006두1098-2» = notDeductible := by decide
theorem «2006두1098-3_literal» : literal «2006두1098-3» = deductible := by decide
theorem «2008두7779-1_literal» : literal «2008두7779-1» = deductible := by decide
theorem «2008두7779-2_literal» : literal «2008두7779-2» = deductible := by decide
theorem «2007두10389-3_literal» : literal «2007두10389-3» = deductible := by decide
theorem «2007두10389-4_literal» : literal «2007두10389-4» = notDeductible := by decide
theorem «2007두10389-5_literal» : literal «2007두10389-5» = deductible := by decide
theorem «2007두4049-1_literal» : literal «2007두4049-1» = deductible := by decide
theorem «2007두12422-1_literal» : literal «2007두12422-1» = deductible := by decide
theorem «2007두11955-1_literal» : literal «2007두11955-1» = deductible := by decide
theorem «2008두12320-1_literal» : literal «2008두12320-1» = notDeductible := by decide
theorem «2008두2330-1_literal» : literal «2008두2330-1» = notDeductible := by decide
theorem «2007두21587-2_literal» : literal «2007두21587-2» = deductible := by decide
theorem «2010두14329-1_literal» : literal «2010두14329-1» = notDeductible := by decide
theorem «2010두14329-4_literal» : literal «2010두14329-4» = deductible := by decide
theorem «2010두17847-1_literal» : literal «2010두17847-1» = deductible := by decide
theorem «2010두17847-2_literal» : literal «2010두17847-2» = notDeductible := by decide
theorem «2013두673-1_literal» : literal «2013두673-1» = notDeductible := by decide
theorem «2012두23341-1_literal» : literal «2012두23341-1» = notDeductible := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두9363-1", «98두9363-1», notDeductible),
  ("2001두489-1", «2001두489-1», notDeductible),
  ("2001두489-2", «2001두489-2», notDeductible),
  ("2002두2673-1", «2002두2673-1», notDeductible),
  ("2002두2673-3", «2002두2673-3», notDeductible),
  ("2003두6559-1", «2003두6559-1», deductible),
  ("2001두1949-1", «2001두1949-1», deductible),
  ("2003두6870-1", «2003두6870-1», notDeductible),
  ("2004두14168-1", «2004두14168-1», notDeductible),
  ("2005두3851-2", «2005두3851-2», deductible),
  ("2005두4731-3", «2005두4731-3», deductible),
  ("2005두4731-4", «2005두4731-4», notDeductible),
  ("2005두12251-1", «2005두12251-1», deductible),
  ("2005두12251-2", «2005두12251-2», notDeductible),
  ("2005두12251-3", «2005두12251-3», notDeductible),
  ("2005두11234-1", «2005두11234-1», deductible),
  ("2005두11234-2", «2005두11234-2», notDeductible),
  ("2005두8924-1", «2005두8924-1», notDeductible),
  ("2005두8924-3", «2005두8924-3», deductible),
  ("2005두8924-4", «2005두8924-4», deductible),
  ("2005두4755-2", «2005두4755-2», notDeductible),
  ("2005두9552-1", «2005두9552-1», deductible),
  ("2005두9552-3", «2005두9552-3», notDeductible),
  ("2006두1098-1", «2006두1098-1», notDeductible),
  ("2006두1098-2", «2006두1098-2», notDeductible),
  ("2006두1098-3", «2006두1098-3», deductible),
  ("2008두7779-1", «2008두7779-1», deductible),
  ("2008두7779-2", «2008두7779-2», deductible),
  ("2007두10389-3", «2007두10389-3», deductible),
  ("2007두10389-4", «2007두10389-4», notDeductible),
  ("2007두10389-5", «2007두10389-5», deductible),
  ("2007두4049-1", «2007두4049-1», deductible),
  ("2007두12422-1", «2007두12422-1», deductible),
  ("2007두11955-1", «2007두11955-1», deductible),
  ("2008두12320-1", «2008두12320-1», notDeductible),
  ("2008두2330-1", «2008두2330-1», notDeductible),
  ("2007두21587-2", «2007두21587-2», deductible),
  ("2010두14329-1", «2010두14329-1», notDeductible),
  ("2010두14329-4", «2010두14329-4», deductible),
  ("2010두17847-1", «2010두17847-1», deductible),
  ("2010두17847-2", «2010두17847-2», notDeductible),
  ("2013두673-1", «2013두673-1», notDeductible),
  ("2012두23341-1", «2012두23341-1», notDeductible)
]

end VJK.CIT.Deduction.Calibration
