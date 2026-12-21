import VerifiedJudgeKr.CIT.Interest

/-!
# 지급이자 손금불산입(업무무관 자산·가지급금) 보정용 판례 (2000~2014년 선고)

`scripts/cit28/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.Interest.Calibration

open Verdict

/-- 98두13102-1 (선고 20000118). 법인이 타인 명의로 취득하였더라도 실질적으로 취득·보유한 주식이면 구 법인세법 제18조의3의 다른 법인의 주식에 해당하고, 시행령이 정한 제외 주식에 해당하지 않는다고 본 원심을 지지하였다. 차입금이 그 주식 취득에 직접 쓰였을 것을 요하지도 않는다고 보았다. -/
def «98두13102-1» : Facts := { date := 19901231, kind := some .share, ownName := some false, beneficial := some true, excludedShare := some false }

/-- 98두6029-1 (선고 20000208). 취득 후 행정작용(여신관리 규제에 따른 주거래은행의 승인 거부)으로 현실적으로 사용이 금지·제한된 경우도 시행규칙 제18조 제4항 제1호의 '법령의 규정에 의하여 사용이 금지 또는 제한된 부동산'에 해당한다고 보아 비업무용 부동산이 아니라고 한 원심을 지지하였다(피고 상고기각). -/
def «98두6029-1» : Facts := { date := 19901231, kind := some .realty, ground := some .unused, graceClass := some .specialSite, restriction := some .administrative, acquisitionValid := some true, directlyUsed := some false, restrictBlocks := some true, acquireDate := some 19891205, disposedDate := some 19901227, restrictStart := some 19900508 }

/-- 97누10154-1 (선고 20000425). 임대용 부동산으로서 수입금액 비율에 미달하더라도, 공업단지 임대 동의에 따라 임대료가 제한된 것은 주무부장관 승인 등에 의한 임대료 제한에 해당하여 비업무용 부동산에서 제외된다고 본 원심을 지지하였다(피고 상고기각). -/
def «97누10154-1» : Facts := { date := 19981231, kind := some .realty, ground := some .listedType, typeException := some false, listedExclusion := some true }

/-- 99두4006-1 (선고 20000822). 임업을 주업으로 하지 않는 법인의 임야는 시행규칙 제18조 제3항 제4호의 비업무용 부동산이고, 예고등기는 법원에 의한 사용 금지에 해당하지 않으며, 제4항에 열거되지 않은 '정당한 사유'만으로는 제외되지 않는다고 본 원심을 지지하였다. 시행규칙의 위임도 유효하다고 보았다. -/
def «99두4006-1» : Facts := { date := 19981231, kind := some .realty, ground := some .listedType, restriction := some .notRestricted, typeException := some false, listedExclusion := some false }

/-- 97누18462-1 (선고 20000929). 사채의 실질 채무자는 원고이고 조달 자금을 특수관계 있는 모회사에 대여한 것이므로 업무와 관련 없는 가지급금에 해당한다고 보아 지급이자 손금불산입과 인정이자 익금산입이 적법하다고 한 원심을 지지하였다. -/
def «97누18462-1» : Facts := { date := 19981231, kind := some .loan, transaction := some .lending, relatedParty := some true, businessRelated := some false, interestCharged := some true }

/-- 98두7916-1 (선고 20001124). 휴양시설업용 토지는 그 사업을 주업으로 하는 법인의 것이 아니면 비업무용 부동산으로 열거되어 있고, 원고의 주업은 기존 관광숙박업이므로 건설에 착수하여 업무에 사용 중이더라도 비업무용 부동산이라고 본 원심을 지지하였다. -/
def «98두7916-1» : Facts := { date := 19901231, kind := some .realty, ground := some .listedType, directlyUsed := some true, typeException := some false }

/-- 99두8107-1 (선고 20010116). 법인이 유효하게 소유권을 취득하지 못한 부동산은 등기가 되어 있더라도 법인이 취득·보유하는 비업무용 부동산이라 할 수 없어 손금불산입 규정을 적용할 수 없다고 본 원심을 지지하였다. -/
def «99두8107-1» : Facts := { date := 19931231, kind := some .realty, acquisitionValid := some false }

/-- 99두11738-1 (선고 20010413). 보험사업자가 총자산의 일정 비율 안에서 부동산을 보유하는 것은 보험업법이 정한 재산운용으로서 업무에 직접 사용하는 것이므로 제3항 제1호의 비업무용 부동산이 아니라고 본 원심 판단은 정당하다고 하였다. -/
def «99두11738-1» : Facts := { date := 19901231, kind := some .realty, ground := some .unused, directlyUsed := some true }

/-- 99두11738-2 (선고 20010413). 제2·3토지가 시행규칙 제18조 제3항 제2호·제4호 등에 해당하면 업무에 직접 사용하더라도 비업무용 부동산이 되는데 원심이 이를 심리하지 않았다고 하여 파기환송하였다(피고 상고 인용). -/
def «99두11738-2» : Facts := { date := 19901231, kind := some .realty, ground := some .listedType, directlyUsed := some true }

/-- 2000두4873-1 (선고 20010824). 부동산매출액에는 주택 등 건물 신축분양 매출액이 포함되므로 원고는 부동산매매업을 주업으로 하는 법인인데, 원심이 이를 제외하여 비업무용 부동산이라고 본 것은 법리오해라고 하여 파기환송하였다. 취득 후 2년 경과 여부는 판단하지 않았다(방향은 위법). -/
def «2000두4873-1» : Facts := { date := 19951231, kind := some .realty, ground := some .trading, mainBusiness := some true, realtySales3y := some 11967993095, totalRevenue3y := some 13538766591 }

/-- 99두4310-1 (선고 20011030). 임대아파트의 실제 부지만 비업무용 부동산에서 제외되고 나머지 토지는 비업무용 부동산이라고 본 원심의 사실인정과 판단을 지지하였다(원고 상고기각). -/
def «99두4310-1» : Facts := { date := 19941231, kind := some .realty, ground := some .unused, directlyUsed := some false }

/-- 99두4310-2 (선고 20011030). 유상승계취득의 취득시기는 원칙적으로 대금청산일이고 원고는 1996. 5. 9. 대금을 완납하였으므로 1991·1992 사업연도에는 비업무용 부동산이 될 수 없다고 하였다(피고 상고기각). -/
def «99두4310-2» : Facts := { date := 19911231, kind := some .realty, ground := some .trading, acquireDate := some 19960509 }

/-- 99두4310-3 (선고 20011030). 행정청이 건축허가를 일률적으로 통제하여 현실적으로 사용이 금지·제한된 경우도 법령에 의한 사용 금지·제한에 포함되고, 제한된 날부터 3년 안에 해제되어도 3년간은 비업무용 부동산에서 제외된다고 본 원심을 지지하였다(피고 상고기각). -/
def «99두4310-3» : Facts := { date := 19941231, kind := some .realty, ground := some .unused, restriction := some .administrative, directlyUsed := some false, restrictBlocks := some true }

/-- 2000두4989-1 (선고 20020510). 등기를 마쳐 실질적으로 사용·수익할 수 있었으므로 합의해제로 반환하기까지는 원고가 취득·보유한 부동산이고 공장입지 기준면적을 초과하는 토지로서 비업무용 부동산이 될 수 있다고 본 원심을 지지하였다(원고 상고기각). -/
def «2000두4989-1» : Facts := { date := 19981231, kind := some .realty, ground := some .listedType, acquisitionValid := some true, typeException := some false, acquireDate := some 19930820, disposedDate := some 19950921 }

/-- 2000두4989-2 (선고 20020510). 원고가 업무에 사용하려고 정상적인 노력을 하였고 합의해제로 사용 의무가 없어진 사정 등에 비추어 유예기간 안에 업무에 사용하지 못한 데 정당한 사유가 있다고 본 원심을 지지하였다(피고 상고기각). -/
def «2000두4989-2» : Facts := { date := 19941231, kind := some .realty, ground := some .unused, acquisitionValid := some true, directlyUsed := some false, justified := some true, acquireDate := some 19930820, disposedDate := some 19950921 }

/-- 2000두5968-1 (선고 20021210). 골프장업을 겸영한 것으로는 볼 수 있으나 부칙이 정한 구분경리 요건을 갖추지 못하여 골프장업을 주업으로 하는 법인으로 볼 수 없고, 법령상 의무 보유 최소면적 규정도 없어 제외사유에 해당하지 않는다고 하여 비업무용 부동산이라고 본 원심을 지지하였다. -/
def «2000두5968-1» : Facts := { date := 19981231, kind := some .realty, ground := some .listedType, typeException := some false, listedExclusion := some false }

/-- 2000두1416-1 (선고 20021226). 임대에 쓰는 부동산을 손금불산입 대상으로 정한 시행령·시행규칙은 위임 범위 안이고, 수입금액 비율이 일정 수준 이상이라는 사정은 제외사유가 아니라고 하여 처분이 적법하다고 본 원심을 지지하였다. -/
def «2000두1416-1» : Facts := { date := 19981231, kind := some .leverageRealty, listedUse := some true, useException := some false }

/-- 2002두4068-1 (선고 20030311). 업무무관 가지급금에는 적정한 이자를 받는 것도 포함되고 업무관련성은 법인의 목적사업·영업내용을 기준으로 객관적으로 판단하여야 하는데, 원고의 예치는 업무와 관련 없는 자금 대여라고 본 원심을 지지하였다. -/
def «2002두4068-1» : Facts := { date := 19981231, kind := some .loan, transaction := some .lending, relatedParty := some true, businessRelated := some false, interestCharged := some true }

/-- 2002두11479-1 (선고 20040213). 특수관계 회사에 대한 저리 대여금과, 수출대행을 하면서 그 회사가 지급하지 않은 수출대금을 대신 부담하여 생긴 채권은 대여금에 준하는 것으로서 업무무관 가지급금이라고 본 원심을 지지하였다. -/
def «2002두11479-1» : Facts := { date := 19981231, kind := some .loan, transaction := some .quasiLoan, relatedParty := some true, businessRelated := some false }

/-- 2002두11479-2 (선고 20040213). 공장용 부지는 착공신고만 하고 실제 착공은 1995. 4. 4.에야 하였고 사원아파트 부지도 1997. 1. 14.에야 착공하였는데, 주민 반대 등 주장 사정만으로는 유예기간 안에 사용하지 못한 데 정당한 사유가 없다고 본 원심을 지지하였다. -/
def «2002두11479-2» : Facts := { date := 19981231, kind := some .realty, ground := some .unused, directlyUsed := some false, justified := some false }

/-- 2003두7651-1 (선고 20060512). 특수관계자로부터 공사대금을 정당한 사유 없이 회수하지 않고 지연한 것은 실질적으로 그 금액을 대여한 것과 같으므로 회수하여야 할 날에 업무무관 가지급금을 지출한 것으로 본 원심을 지지하였다. 경정청구 부분은 각하하였다. -/
def «2003두7651-1» : Facts := { date := 19981231, kind := some .loan, transaction := some .delayedCollection, relatedParty := some true, businessRelated := some false, delayJustified := some false }

/-- 2004두8170-1 (선고 20060908). 법인이 사채업자로부터 차용한 돈으로 신주 인수 주주들의 인수대금을 대신 납입한 것은 주주들에 대한 가지급금이라고 보아 인정이자 익금산입과 지급이자 손금불산입이 적법하다고 한 원심을 지지하였다. -/
def «2004두8170-1» : Facts := { date := 19921231, kind := some .loan, transaction := some .quasiLoan, relatedParty := some true, businessRelated := some false }

/-- 2005두1558-1 (선고 20061026). 대금을 받지 않고 소유권을 넘겨준 뒤 약정기일을 넘겨 지연이자 없이 대금을 받은 것은 정당한 사유 없는 회수 지연으로 볼 여지가 있는데 원심이 이를 심리하지 않고 가지급금이 아니라고 단정하였다고 하여 파기환송하였다(방향은 적법). -/
def «2005두1558-1» : Facts := { date := 19981231, kind := some .loan, transaction := some .delayedCollection, relatedParty := some true, interestCharged := some false }

/-- 2005두9415-1 (선고 20070920). 금융업을 영위하지 않는 원고가 특수관계 회사의 유동성 지원을 위하여 그 발행 증권을 매입한 것은 실질적으로 자금 대여로서 이자율이 높더라도 업무무관 가지급금이라고 본 원심을 지지하였다. 1998 사업연도 인정이자(부당행위계산) 부분만 파기환송하였다. -/
def «2005두9415-1» : Facts := { date := 19971231, kind := some .loan, transaction := some .lending, relatedParty := some true, businessRelated := some false, interestCharged := some true }

/-- 2006두1647-1 (선고 20070920). 금융업을 영위하지 않는 원고가 특수관계 회사의 유동성 지원을 위하여 그 발행 증권을 매입한 것은 실질적으로 자금 대여로서 이자율이 높더라도 업무무관 가지급금이라고 본 원심을 지지하였다. 1998 사업연도 인정이자(부당행위계산) 부분만 파기환송하였다. -/
def «2006두1647-1» : Facts := { date := 19971231, kind := some .loan, transaction := some .lending, relatedParty := some true, businessRelated := some false, interestCharged := some true }

/-- 2005두9552-1 (선고 20071129). 무상주의 당초 장부가액은 0이지만 자산재평가법에 따른 재평가로 재평가액이 장부가액이 되었으므로 지급이자 손금불산입 대상인 다른 법인의 주식에 해당하는데 원심이 이를 부정한 것은 잘못이라고 하여 파기환송하였다(방향은 적법). -/
def «2005두9552-1» : Facts := { date := 19981231, kind := some .share, ownName := some true, beneficial := some true, bookValuePositive := some true }

/-- 2006두1098-1 (선고 20080710). 선급금 명목이지만 인쇄비로 대체되지 않고 장기간 회수되지 않아 실질은 장기 무상 대여이므로 업무무관 가지급금이라고 보아 지급이자 손금불산입과 인정이자 익금산입이 적법하다고 한 원심을 지지하였다. -/
def «2006두1098-1» : Facts := { date := 19981231, kind := some .loan, transaction := some .lending, relatedParty := some true, businessRelated := some false, interestCharged := some false }

/-- 2006두19037-1 (선고 20090423). 예금 예치와 은행의 대출은 별개의 법률행위이고 담보 제공은 특수관계자에게 직접 자금을 대여한 것도 그에 준하는 것도 아니므로 업무무관 가지급금이 아니라고 본 원심을 지지하였다(피고 상고기각). 부당행위계산 부분은 따로 판단하였다. -/
def «2006두19037-1» : Facts := { date := 19981231, kind := some .loan, transaction := some .collateral, relatedParty := some true }

/-- 2006두11224-1 (선고 20090514). 정기예금 담보 제공은 특수관계자에 대한 직접 대여가 아니므로 업무무관 가지급금으로 볼 수 없는데 원심이 이를 가지급금으로 본 것은 잘못이라고 하여 파기환송하였다(방향은 위법). -/
def «2006두11224-1» : Facts := { date := 19991231, kind := some .loan, transaction := some .collateral, relatedParty := some true }

/-- 2007두5646-1 (선고 20100114). 상대방이 처분 가능한 현금을 보유하였는데도 4년간 매출액의 대부분을 정당한 사유 없이 회수하지 않았으므로 약정기한이 지난 미회수 매매대금은 업무무관 가지급금이라고 보아 지급이자 손금불산입과 인정이자 익금산입이 적법하다고 한 원심을 지지하였다. -/
def «2007두5646-1» : Facts := { date := 19981231, kind := some .loan, transaction := some .delayedCollection, relatedParty := some true, interestCharged := some false, delayJustified := some false }

/-- 2007두18017-1 (선고 20100325). 업무와 관련하여 독립 사업자인 배달센터에 무상으로 사용하게 한 부분도 임대한 경우로서 법인이 직접 사용하지 않는 부동산에 포함된다고 보아 지급이자 손금불산입이 적법하다고 하였다. -/
def «2007두18017-1» : Facts := { date := 19981231, kind := some .leverageRealty, freeUse := some true }

/-- 2007두20867-1 (선고 20100325). 수신자금은 예금 수입이나 유가증권·채무증서 발행으로 불특정 다수인으로부터 채무를 부담하여 조달한 자금을 말하고, 특정 금융기관을 상대로 사모 발행한 사채 자금은 이에 해당하지 않아 차입금에서 제외되지 않는다고 본 원심을 지지하였다. -/
def «2007두20867-1» : Facts := { date := 20100325, kind := some .borrowing, financialInstitution := some true, fromPublic := some false }

/-- 2007두23309-1 (선고 20100527). 공사 수주 과정에서 대여한 것으로 볼 여지가 있어 대부업을 하지 않는다는 이유만으로 업무와 무관하다고 단정할 수 없다고 하여 원심을 파기환송하였다. -/
def «2007두23309-1» : Facts := { date := 20001231, kind := some .loan, transaction := some .lending, relatedParty := some true }

/-- 2007두23309-2 (선고 20100527). 시행사의 변제자력(분양수입)을 넘는 부분까지 정당한 사유 없이 회수를 지연하였다고 보기 어려우므로 미회수 공사대금 전액을 가지급금으로 본 원심은 잘못이라고 하여 파기환송하였다(변제자력 초과분의 방향은 위법). -/
def «2007두23309-2» : Facts := { date := 20001231, kind := some .loan, transaction := some .delayedCollection, relatedParty := some true, delayJustified := some true }

/-- 2010두19294-1 (선고 20121129). 교환사채 인수는 자산운용이 아니라 실질적으로 경영권 확보를 위한 자금을 대여한 것으로서 업무무관 가지급금에 해당하여 지급이자 손금불산입이 적법하다고 본 원심을 지지하였다. 인정이자·재조사 부분은 따로 판단하였다. -/
def «2010두19294-1» : Facts := { date := 20011231, kind := some .loan, transaction := some .lending, relatedParty := some true, businessRelated := some false, interestCharged := some true }

/-- 2012두27091-1 (선고 20130509). 주식소각(감자)을 위한 자기주식 취득으로 볼 여지가 있고 소각이 늦어졌다는 사정만으로 소각 목적이 없었다고 단정할 수 없는데 원심이 이를 심리하지 않고 취득이 무효여서 대금이 가지급금이라고 본 것은 잘못이라고 하여 파기환송하였다. -/
def «2012두27091-1» : Facts := { date := 20051231, kind := some .loan, transaction := some .payment, relatedParty := some true }

/-- 2011두16971-1 (선고 20130711). 실제 도급계약 체결을 인정하기 어렵고 업무관련성이나 상환기간·이자율 약정을 인정할 자료가 없으므로 업무무관 가지급금이라고 본 원심을 지지하였다. -/
def «2011두16971-1» : Facts := { date := 20021231, kind := some .loan, transaction := some .lending, relatedParty := some true, businessRelated := some false, interestCharged := some false }

/-- 2011두16971-2 (선고 20130711). 정관상 유동화증권 상환을 마친 뒤 배당금을 지급하도록 되어 있어 이행기를 장래의 일정한 사유 발생 시로 정한 데 정당한 사유가 있으므로 가지급금도 부당행위도 아니라고 본 원심을 지지하였다(피고 상고기각). -/
def «2011두16971-2» : Facts := { date := 20021231, kind := some .loan, transaction := some .delayedCollection, relatedParty := some true, delayJustified := some true }

/-- 2013두12645-1 (선고 20131128). 지급이자 손금불산입과 부당행위계산 규정은 비영리법인에는 수익사업에 관한 거래에만 적용되므로 고유목적사업을 위하여 특수관계자에게 무상 대여한 경우에는 적용할 수 없는데 원심이 이를 적용한 것은 잘못이라고 하여 파기환송하였다(방향은 위법). -/
def «2013두12645-1» : Facts := { date := 20051231, kind := some .loan, transaction := some .lending, nonprofitPurpose := some true, relatedParty := some true, interestCharged := some false }

/-- 2013두12324-1 (선고 20140227). 도시계획조례 변경과 용도지역 변경 고시가 있었으나 원고가 취득 당시 금지된 규모의 사옥을 지을 구체적 목적이나 진지한 노력이 없었으므로 취득 후 법령에 의한 사용 금지·제한이나 정당한 사유에 해당하지 않고, 건물 철거도 제외사유가 아니어서 업무무관 부동산이라고 본 원심을 지지하였다. 취득일은 면적 대부분인 제1토지 기준이다. -/
def «2013두12324-1» : Facts := { date := 20090520, kind := some .realty, ground := some .unused, graceClass := some .buildingSite, restriction := some .statute, acquisitionValid := some true, directlyUsed := some false, restrictBlocks := some false, listedExclusion := some false, justified := some false, acquireDate := some 20030902, disposedDate := some 20090107, restrictStart := some 20070201, graceMonths := some 60 }

/-- 2013두20127-1 (선고 20140410). 업무무관 가지급금 규정은 특수관계자에게 자금을 대여하거나 그에 준하는 행위를 한 경우에만 적용되고, 특수관계 없는 자와의 거래로 특수관계자가 간접적으로 편익을 얻었더라도 가장행위 등 특별한 사정이 없으면 적용할 수 없다고 하여 지급이자 손금불산입은 위법하다고 하였다. -/
def «2013두20127-1» : Facts := { date := 20071231, kind := some .loan, transaction := some .payment, relatedParty := some false }

theorem «98두13102-1_ok» : calibrated «98두13102-1» = lawful := by decide
theorem «98두6029-1_ok» : calibrated «98두6029-1» = unlawful := by decide
theorem «97누10154-1_ok» : calibrated «97누10154-1» = unlawful := by decide
theorem «99두4006-1_ok» : calibrated «99두4006-1» = lawful := by decide
theorem «97누18462-1_ok» : calibrated «97누18462-1» = lawful := by decide
theorem «98두7916-1_ok» : calibrated «98두7916-1» = lawful := by decide
theorem «99두8107-1_ok» : calibrated «99두8107-1» = unlawful := by decide
theorem «99두11738-1_ok» : calibrated «99두11738-1» = unlawful := by decide
theorem «99두11738-2_ok» : calibrated «99두11738-2» = undetermined := by decide
theorem «2000두4873-1_fail» : calibrated «2000두4873-1» ≠ unlawful := by decide
theorem «99두4310-1_ok» : calibrated «99두4310-1» = lawful := by decide
theorem «99두4310-2_ok» : calibrated «99두4310-2» = unlawful := by decide
theorem «99두4310-3_ok» : calibrated «99두4310-3» = unlawful := by decide
theorem «2000두4989-1_ok» : calibrated «2000두4989-1» = lawful := by decide
theorem «2000두4989-2_ok» : calibrated «2000두4989-2» = unlawful := by decide
theorem «2000두5968-1_ok» : calibrated «2000두5968-1» = lawful := by decide
theorem «2000두1416-1_ok» : calibrated «2000두1416-1» = lawful := by decide
theorem «2002두4068-1_ok» : calibrated «2002두4068-1» = lawful := by decide
theorem «2002두11479-1_ok» : calibrated «2002두11479-1» = lawful := by decide
theorem «2002두11479-2_ok» : calibrated «2002두11479-2» = lawful := by decide
theorem «2003두7651-1_ok» : calibrated «2003두7651-1» = lawful := by decide
theorem «2004두8170-1_ok» : calibrated «2004두8170-1» = lawful := by decide
theorem «2005두1558-1_ok» : calibrated «2005두1558-1» = undetermined := by decide
theorem «2005두9415-1_ok» : calibrated «2005두9415-1» = lawful := by decide
theorem «2006두1647-1_ok» : calibrated «2006두1647-1» = lawful := by decide
theorem «2005두9552-1_ok» : calibrated «2005두9552-1» = lawful := by decide
theorem «2006두1098-1_ok» : calibrated «2006두1098-1» = lawful := by decide
theorem «2006두19037-1_ok» : calibrated «2006두19037-1» = unlawful := by decide
theorem «2006두11224-1_ok» : calibrated «2006두11224-1» = unlawful := by decide
theorem «2007두5646-1_ok» : calibrated «2007두5646-1» = lawful := by decide
theorem «2007두18017-1_ok» : calibrated «2007두18017-1» = lawful := by decide
theorem «2007두20867-1_ok» : calibrated «2007두20867-1» = lawful := by decide
theorem «2007두23309-1_ok» : calibrated «2007두23309-1» = undetermined := by decide
theorem «2007두23309-2_ok» : calibrated «2007두23309-2» = unlawful := by decide
theorem «2010두19294-1_ok» : calibrated «2010두19294-1» = lawful := by decide
theorem «2012두27091-1_ok» : calibrated «2012두27091-1» = undetermined := by decide
theorem «2011두16971-1_ok» : calibrated «2011두16971-1» = lawful := by decide
theorem «2011두16971-2_ok» : calibrated «2011두16971-2» = unlawful := by decide
theorem «2013두12645-1_ok» : calibrated «2013두12645-1» = unlawful := by decide
theorem «2013두12324-1_ok» : calibrated «2013두12324-1» = lawful := by decide
theorem «2013두20127-1_ok» : calibrated «2013두20127-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두13102-1_literal_fails» : literal «98두13102-1» ≠ lawful := by decide
theorem «98두6029-1_literal_fails» : literal «98두6029-1» ≠ unlawful := by decide
theorem «97누10154-1_literal» : literal «97누10154-1» = unlawful := by decide
theorem «99두4006-1_literal» : literal «99두4006-1» = lawful := by decide
theorem «97누18462-1_literal» : literal «97누18462-1» = lawful := by decide
theorem «98두7916-1_literal» : literal «98두7916-1» = lawful := by decide
theorem «99두8107-1_literal_fails» : literal «99두8107-1» ≠ unlawful := by decide
theorem «99두11738-1_literal» : literal «99두11738-1» = unlawful := by decide
theorem «99두11738-2_literal» : literal «99두11738-2» = undetermined := by decide
theorem «2000두4873-1_literal_fails» : literal «2000두4873-1» ≠ unlawful := by decide
theorem «99두4310-1_literal» : literal «99두4310-1» = lawful := by decide
theorem «99두4310-2_literal» : literal «99두4310-2» = unlawful := by decide
theorem «99두4310-3_literal_fails» : literal «99두4310-3» ≠ unlawful := by decide
theorem «2000두4989-1_literal» : literal «2000두4989-1» = lawful := by decide
theorem «2000두4989-2_literal» : literal «2000두4989-2» = unlawful := by decide
theorem «2000두5968-1_literal» : literal «2000두5968-1» = lawful := by decide
theorem «2000두1416-1_literal» : literal «2000두1416-1» = lawful := by decide
theorem «2002두4068-1_literal» : literal «2002두4068-1» = lawful := by decide
theorem «2002두11479-1_literal_fails» : literal «2002두11479-1» ≠ lawful := by decide
theorem «2002두11479-2_literal» : literal «2002두11479-2» = lawful := by decide
theorem «2003두7651-1_literal_fails» : literal «2003두7651-1» ≠ lawful := by decide
theorem «2004두8170-1_literal_fails» : literal «2004두8170-1» ≠ lawful := by decide
theorem «2005두1558-1_literal_fails» : literal «2005두1558-1» ≠ undetermined := by decide
theorem «2005두9415-1_literal» : literal «2005두9415-1» = lawful := by decide
theorem «2006두1647-1_literal» : literal «2006두1647-1» = lawful := by decide
theorem «2005두9552-1_literal» : literal «2005두9552-1» = lawful := by decide
theorem «2006두1098-1_literal» : literal «2006두1098-1» = lawful := by decide
theorem «2006두19037-1_literal» : literal «2006두19037-1» = unlawful := by decide
theorem «2006두11224-1_literal» : literal «2006두11224-1» = unlawful := by decide
theorem «2007두5646-1_literal_fails» : literal «2007두5646-1» ≠ lawful := by decide
theorem «2007두18017-1_literal_fails» : literal «2007두18017-1» ≠ lawful := by decide
theorem «2007두20867-1_literal» : literal «2007두20867-1» = lawful := by decide
theorem «2007두23309-1_literal» : literal «2007두23309-1» = undetermined := by decide
theorem «2007두23309-2_literal» : literal «2007두23309-2» = unlawful := by decide
theorem «2010두19294-1_literal» : literal «2010두19294-1» = lawful := by decide
theorem «2012두27091-1_literal_fails» : literal «2012두27091-1» ≠ undetermined := by decide
theorem «2011두16971-1_literal» : literal «2011두16971-1» = lawful := by decide
theorem «2011두16971-2_literal» : literal «2011두16971-2» = unlawful := by decide
theorem «2013두12645-1_literal_fails» : literal «2013두12645-1» ≠ unlawful := by decide
theorem «2013두12324-1_literal_fails» : literal «2013두12324-1» ≠ lawful := by decide
theorem «2013두20127-1_literal» : literal «2013두20127-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두13102-1", «98두13102-1», lawful),
  ("98두6029-1", «98두6029-1», unlawful),
  ("97누10154-1", «97누10154-1», unlawful),
  ("99두4006-1", «99두4006-1», lawful),
  ("97누18462-1", «97누18462-1», lawful),
  ("98두7916-1", «98두7916-1», lawful),
  ("99두8107-1", «99두8107-1», unlawful),
  ("99두11738-1", «99두11738-1», unlawful),
  ("99두11738-2", «99두11738-2», undetermined),
  ("2000두4873-1", «2000두4873-1», unlawful),
  ("99두4310-1", «99두4310-1», lawful),
  ("99두4310-2", «99두4310-2», unlawful),
  ("99두4310-3", «99두4310-3», unlawful),
  ("2000두4989-1", «2000두4989-1», lawful),
  ("2000두4989-2", «2000두4989-2», unlawful),
  ("2000두5968-1", «2000두5968-1», lawful),
  ("2000두1416-1", «2000두1416-1», lawful),
  ("2002두4068-1", «2002두4068-1», lawful),
  ("2002두11479-1", «2002두11479-1», lawful),
  ("2002두11479-2", «2002두11479-2», lawful),
  ("2003두7651-1", «2003두7651-1», lawful),
  ("2004두8170-1", «2004두8170-1», lawful),
  ("2005두1558-1", «2005두1558-1», undetermined),
  ("2005두9415-1", «2005두9415-1», lawful),
  ("2006두1647-1", «2006두1647-1», lawful),
  ("2005두9552-1", «2005두9552-1», lawful),
  ("2006두1098-1", «2006두1098-1», lawful),
  ("2006두19037-1", «2006두19037-1», unlawful),
  ("2006두11224-1", «2006두11224-1», unlawful),
  ("2007두5646-1", «2007두5646-1», lawful),
  ("2007두18017-1", «2007두18017-1», lawful),
  ("2007두20867-1", «2007두20867-1», lawful),
  ("2007두23309-1", «2007두23309-1», undetermined),
  ("2007두23309-2", «2007두23309-2», unlawful),
  ("2010두19294-1", «2010두19294-1», lawful),
  ("2012두27091-1", «2012두27091-1», undetermined),
  ("2011두16971-1", «2011두16971-1», lawful),
  ("2011두16971-2", «2011두16971-2», unlawful),
  ("2013두12645-1", «2013두12645-1», unlawful),
  ("2013두12324-1", «2013두12324-1», lawful),
  ("2013두20127-1", «2013두20127-1», unlawful)
]

end VJK.CIT.Interest.Calibration
