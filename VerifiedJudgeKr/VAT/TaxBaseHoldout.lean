import VerifiedJudgeKr.VAT.TaxBase

/-!
# 부가가치세 과세표준(공급가액) hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/vat29/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.TaxBase.Holdout

open Verdict

/-- 82누451-1 (선고 19831213). 원심은 원고들이 1상자당 2,260원의 판매계산서·세금계산서를 발행하고 그 금액만 입금받았으며 배달원들이 원고들 모르게 팁·수수료 명목의 웃돈(1상자당 2,800원 이상 수령)을 받아 임의 소비한 사실을 인정하였다. 대법원은 그 초과 금전은 원고들이 재화 공급의 대가로 수령한 금전이 아니므로 공급가액은 2,260원을 기초로 산출하여야 한다는 원심을 지지하였 -/
def «82누451-1» : Facts := { date := 19831213, kind := some .consideration, nature := some .price, received := some false }

/-- 81누412-1 (선고 19840313). 원심은 계약보증금이 기준가격에 묶인 물품대금을 관세환급금 상당액만큼 더 받은 것으로서 실질상 물품대금의 일부라고 보았으나, 대법원은 매수업체 중 상당수가 수출하여 보증금을 찾아간 사실 등에 비추어 그렇게 보기 어렵고, 계약보증금은 명목 여하에 불구하고 연강선재 공급과 대가관계에 있는 대금의 일부가 아니라고 하여 파기환송하였다. 임의처리 시기는 1978년 하 -/
def «81누412-1» : Facts := { date := 19780701, kind := some .consideration, nature := some .damages, inExchange := some false }

/-- 82누465-1 (선고 19840529). 원심은 납품 후 15~20일 뒤 견적서에 의한 단가 타협으로 가격이 정해지는 거래에서, 매수인이 견적가격 과다를 이유로 도색비용 상당액을 삭감하여 원고가 나머지 대금에만 세금계산서를 발행하고 도색비용은 가매출로 기장하였다가 1978년 결산 시 결손처분한 사실을 인정하고, 그 금액은 공급가액에 포함된 것이 아니라고 하였으며 대법원이 이를 지지하였다. 납품 시 -/
def «82누465-1» : Facts := { date := 19770101, kind := some .reduction, reduction := some .priceCut, afterSupply := some true, taxPeriod := some 19771 }

/-- 84누264-1 (선고 19850723). 대법원은 수출업자가 정부로부터 환급받아 원고에게 지급한 관세환급금은 원고가 공급한 수출품의 원자재 원가에 포함된 것으로서 공급재화의 대가를 구성하는 일부이므로 과세표준에 포함되고(영세율 적용), 내국신용장 대금액에 포함되지 않은 것은 환급액을 미리 확정할 수 없었기 때문일 뿐이라고 하여 같은 취지의 원심을 지지하였다. 과세기간은 판결문에 없다. 이중 산입  -/
def «84누264-1» : Facts := { date := 19850723, kind := some .consideration, nature := some .price, received := some true }

/-- 85누514-1 (선고 19851210). 피고는 다른 거래처 판매가 9,739,000원과의 차액 3,299,000원에 과세하였으나, 원심은 매수인이 최종소비자가 아니어서 대리점이 아닌 업자에게 판매하는 가격인 6,440,000원(부가가치세 별도)으로 팔았고 매수인은 이를 실수요자에게 8,854,090원에 납품한 사실을 인정하고, 그 가격이 시가보다 현저하게 낮은 대가라고 인정할 자료가 없다고 하였 -/
def «85누514-1» : Facts := { date := 19820217, kind := some .lowPrice, method := some .comparable, goods := some true, related := some true, gratuitous := some false, undulyLow := some false }

/-- 86누10-1 (선고 19860708). 원심은 수정계약상 원고가 받을 수입금을 도급금액에서 상대방 공급 자재대금 178,574,385원을 뺀 66,425,615원으로 확정하고, 공사 완공(1981. 6. 하순)을 공급시기로 보아 1981년 제1기 조세채무가 성립하였으며 그 뒤 소송에서 일부 화해로 공사대금이 감액되었더라도 이미 성립한 조세채권에 영향이 없다고 하였고 대법원이 이를 지지하였다. 화 -/
def «86누10-1» : Facts := { date := 19810101, kind := some .reduction, reduction := some .priceCut, afterSupply := some true, taxPeriod := some 19811 }

/-- 86누229-1 (선고 19861125). 분양계약서에 토지평수 및 공급가액이 따로 표시되어 있어 총대금 중 건물공급가액과 토지공급가액의 구분이 분명하고 그 가액은 실지거래가액으로 인정되므로, 시행령 제48조의2 제3항 단서의 안분계산을 적용한 처분은 추계결정 요건을 결여하여 위법하다고 한 원심을 대법원이 지지하였다. 공급시기와 신고·안분 금액은 판결문에 없다. -/
def «86누229-1» : Facts := { date := 19861125, kind := some .landBuilding, splitStated := some true }

/-- 84누465-1 (선고 19870210). 대법원은 원고가 건물을 완공하여 준공검사를 받고 재단법인 명의로 보존등기까지 마쳐 준 것은 용역의 공급이고 그 대가로 건물 일부의 사용권을 취득하였으므로 법 제13조 제1항 제2호에 따라 용역의 시가 즉 공사비 총액 1,749,194,813원이 과세표준이 된다고 하여, 공사비 총액을 과세표준으로 한 처분을 적법하다고 본 원심을 지지하였다. 임대보증금 14억 -/
def «84누465-1» : Facts := { date := 19870210, kind := some .nonMonetary, method := some .cost, goods := some false, valuationSound := some true, reclamation := some false }

/-- 86누532-1 (선고 19870310). 원심은 원고가 받은 보증금 및 임대료가 국세청 예규(1984. 12. 20.자 부가 1265-15018, 특수관계자에게 무상 제공한 토지용역의 과세표준 산식)로 산출한 임대료 시가에 비추어 낮다는 이유만으로는 조세 부담을 부당하게 감소시킬 것으로 인정되는 시가보다 현저하게 낮은 대가를 받았다고 할 수 없다고 하여 처분을 위법하다고 하였고 대법원이 이를 지지 -/
def «86누532-1» : Facts := { date := 19870310, kind := some .lowPrice, method := some .other, goods := some false, related := some true, gratuitous := some false, undulyLow := some false }

/-- 86누647-1 (선고 19870512). 원심은 추계결정 요건이 될 자료가 없고, 분양계약서에 토지평수 및 공급가액이 따로 표시되어 건물공급가액과 토지공급가액의 구분이 분명하며 그 가액은 실지거래가액으로 인정된다고 하여, 시행령 제48조의2 제3항 단서를 적용한 처분은 과세표준 산정방법을 그르쳐 위법하다고 하였고 대법원이 이를 지지하였다. 공급시기와 신고·안분 금액은 판결문에 없다. -/
def «86누647-1» : Facts := { date := 19870512, kind := some .landBuilding, splitStated := some true }

/-- 86누863-1 (선고 19870512). 피고는 1979년도부터 1984년 1기분까지 토지 임대료 상당액을 '점포 총임대료 × 토지 시가표준액 ÷ (토지 시가표준액 + 점포 시가표준액)'으로 계산하였으나, 대법원은 토지 임대료와 지상건물 임대료가 반드시 정비례하지 않고 건물 자체 요인에 좌우되는 건물 시가표준액까지 기초로 삼게 되어 부당함이 명백하므로 합리적인 방법이 아니라고 하여, 처분을 위법하 -/
def «86누863-1» : Facts := { date := 19790101, kind := some .lowPrice, method := some .other, goods := some false, related := some true, gratuitous := some true, realEstateLease := some true, valuationSound := some false }

/-- 86누874-1 (선고 19870512). 원고(삼성전자 대리점)가 신용판매 시 출고가격과 대리점 이익을 합한 소비자가격에 수금수수료를 가산한 금액으로 판매하고 수금은 본사가 대행한 사실을 전제로, 수금수수료도 원고의 과세표준에 포함된다고 본 원심을 정당하다고 하였다. 본사가 수금수수료를 자기 수입으로 하는 것은 본사가 대리점에 수금이라는 별개 용역을 제공하고 대리점이 대가를 지급하는 것일 뿐이라고 -/
def «86누874-1» : Facts := { date := 19870512, kind := some .consideration, nature := some .price, received := some true }

/-- 86누510-2 (선고 19871028). 원심은 가정판단으로, 피고가 법적 구속력도 합리성도 없는 국세청 업무지시·예규 지시공문만에 의하여 토지 위에 건축한 건물을 타에 임대하여 얻은 총임대료를 기준으로 삼은 것은 정상적인 거래에 의하여 형성되는 가격이라고 볼 수 없다고 하여 과세처분 취소를 명하였고, 대법원은 이를 정당하다고 하였다. 임대료가 실제로 현저히 낮은지, 유사 거래 실례가 있는지는 판 -/
def «86누510-2» : Facts := { date := 19871028, kind := some .lowPrice, method := some .other, goods := some false, related := some true, gratuitous := some false, valuationSound := some false }

/-- 87누718-1 (선고 19871110). 원고가 특수관계 있는 합명회사에 토지를 임대하고 받은 전세보증금 가격이 국세청 예규(특수관계자에게 무상으로 제공한 토지용역의 과세표준 산식)로 산출한 임대료 시가에 비추어 낮다는 이유만으로는 조세부담을 부당하게 감소시킬 것으로 인정되는 시가보다 현저하게 낮은 대가를 받았다고 할 수 없다고 하여, 그 산식에 따른 과세처분을 위법하다고 한 원심을 정당하다고 하 -/
def «87누718-1» : Facts := { date := 19871110, kind := some .lowPrice, method := some .other, goods := some false, related := some true, gratuitous := some false, undulyLow := some false }

/-- 86누801-1 (선고 19871124). 피고가 국세청 업무지시 산식으로 산정한 토지 임대료 시가는 특수관계 회사가 토지 위에 건축한 건물의 총임대료를 기준으로 하여 건물 면적에 따라 토지 임대료가 증감되는 부당한 결과가 되므로 특수관계 없는 자와의 정상적인 거래에서 형성되는 임대가격이라고 볼 수 없다고 하여 과세처분을 위법하다고 한 원심을 정당하다고 하였다. 또한 원고가 받은 임대료는 인근 토지 -/
def «86누801-1» : Facts := { date := 19871124, kind := some .lowPrice, method := some .other, goods := some false, related := some true, gratuitous := some false, undulyLow := some false, comparableExists := some true, valuationSound := some false }

/-- 87누628-1 (선고 19871222). 원고가 받은 임대료가 국세청 예규(84.12.15.자 부가 1265.2-2667) 산식으로 산출된 가격에 비추어 낮다는 이유만으로 부당하게 낮은 대가를 받은 것으로 보고 그 산출가격을 과세표준으로 한 과세처분은 정상적인 거래가격을 기준으로 한 것이 아니어서 위법하다고 한 원심을 정당하다고 하였다(이 부분 피고 상고 기각). 처분 대상은 1983년 1기~19 -/
def «87누628-1» : Facts := { date := 19830101, kind := some .lowPrice, method := some .other, goods := some false, related := some true, gratuitous := some false, valuationSound := some false }

/-- 87누181-1 (선고 19880913). 피고가 정상거래 가격 기준 또는 토지의 지목·위치·주위환경·이용상황·유사토지 적정거래가능가격 등을 참작하는 방법에 의하지 않고 법적 구속력도 합리성도 없는 국세청 예규 지시공문만을 따라 산정한 것은 정상적인 거래에 의하여 형성되는 가격이라고 볼 수 없다고 한 원심을 정당하다고 하였다. 판결문에는 임차인과의 구체적 관계, 받은 임대료, 과세기간이 나오지 않고 -/
def «87누181-1» : Facts := { date := 19880913, kind := some .lowPrice, method := some .other, goods := some false, related := some true, valuationSound := some false }

/-- 88누1417-2 (선고 19891010). 관리비 납부를 지체하면 10분의 1의 연체료를 가산 징수하기로 한 것은 관리비 지급을 제때 하지 않은 데 대한 사적 제재로서 위약벌의 성격을 가지고, 이러한 연체료는 상가점포 관리용역의 공급과 대가관계에 있는 금전이 아니어서 과세표준에 포함되지 않는다고 한 원심을 정당하다고 하였다. 관리비는 1980.1.18. 총회에서 정해졌고 관리업무는 1980.10.3 -/
def «88누1417-2» : Facts := { date := 19891010, kind := some .consideration, nature := some .lateInterest }

/-- 89누2332-1 (선고 19891212). 피고가 누락으로 인정한 ① 주기관 공급가액 차액 10,151,670원(1979.3.2. 판매), ② 크레인 대금 중 기장누락 22,700,000원(1979.6.18.), ③ 추가공사비 10,000,000원(1979.7.9. 수령), ④ 주기관·보조기관 공급가액 16,328,600원, ⑤ 주기관 2대 26,000,000원 및 부품 3,290,450원, ⑥ 주 -/
def «89누2332-1» : Facts := { date := 19790302, kind := some .consideration, nature := some .price, received := some false }

/-- 89누2332-2 (선고 19891212). 원고가 100톤급 저인망 어선 2척 건조계약(1978.9.20.)의 대가 일부로 해체선 2척을 해체한 고철을 인도받고(1978.12.22.경 전량 해체) 기장누락한 사안에서, 해체선 선체가액은 선체로서의 가격이 아니라 시중 고철 거래단가에 따라 5,995,000원(109,000kg×55원)으로 평가하여야 하고 이를 관세감정가액 14,339,070원으로 평가 -/
def «89누2332-2» : Facts := { date := 19891212, kind := some .nonMonetary, method := some .receivedValue, goods := some true, valuationSound := some false, reclamation := some false }

/-- 89누2332-3 (선고 19891212). 원심은 피고 주장에 부합하는 증거를 배척하였으나, 대법원은 원고 회사에서 발견된 메모·장부 등에 의하더라도 기장한 20,000,000원을 훨씬 초과하는 수입이 있었음이 인정된다고 하면서 원심이 해체작업에 따른 수입을 더 심리하여 밝혔어야 한다고 하여 이 부분을 파기환송하였다(1979년 2기, 1980년 1·2기, 1981년 2기 부가가치세 및 1979·19 -/
def «89누2332-3» : Facts := { date := 19790925, kind := some .consideration, nature := some .price }

/-- 89누2332-4 (선고 19891212). 원고가 한진상운으로부터 도급받은 선박을 건조하면서 한진상운이 수입하여 공급한 외자재를 사용하였고 그 가액 상당 323,535,962원을 총 선박건조계약대금에서 공제하기로 합의한 사실을 전제로, 그 외자재 가액은 과세표준에 포함할 것이 아니라고 한 원심을 정당하다고 하였다. 공급시기는 판결문에 없다. -/
def «89누2332-4» : Facts := { date := 19891212, kind := some .consideration, nature := some .price, received := some false }

/-- 89누169-1 (선고 19891226). 피고 소속 공무원들이 수분양자들을 상대로 실지조사하여 얻은 자료는 그 성립·내용의 진정함을 인정할 수 있어 과세근거자료로 삼을 수 있고, 이에 의하면 원고 제출 장부 등의 기재는 허위여서 경정사유에 해당한다고 하여, 제1형 점포에 관하여 확인된 가액을 실지거래가액으로 본 원심을 정당하다고 하였다. 분양은 1984.4.경부터 1985. 사이에 이루어졌고 신고 -/
def «89누169-1» : Facts := { date := 19840101, kind := some .consideration, nature := some .price, received := some true }

/-- 89누169-2 (선고 19891226). 제1형 점포는 원고 제출 장부·증빙서류의 기재가 허위여서 경정사유에 해당하고, 이 경우 토지 공급가액과 건물가액은 시행령 제48조의2 제3항의 적용대상이 된다고 하여, 과세시가표준액에 의한 안분계산을 정당하다고 본 원심을 지지하였다(원고 나머지 상고 기각). 감정평가나 금액은 판결문에 없다. -/
def «89누169-2» : Facts := { date := 19840101, kind := some .landBuilding, splitStated := some false }

/-- 89누169-3 (선고 19891226). 제3형 점포는 원고가 토지 공급가액과 건물가액을 구분하여 세금계산서를 발행하고 장부에 기장하였고 그 기재가 허위라고 볼 자료가 없으며 피고도 그 분양가액을 실지거래가액으로 인정하면서 구분 기재만 무시한 것이므로, 시행령 제48조의2 제3항의 적용대상이 아니고 경정사유에도 해당하지 않는다고 하였다. 안분계산이 적법하다고 본 원심(구분에 부합하는 증거를 믿지  -/
def «89누169-3» : Facts := { date := 19840101, kind := some .landBuilding, splitStated := some true }

/-- 89누169-4 (선고 19891226). 제2형 점포와 권형점포는 위치·구조·면적이 반드시 같지 않고 사용목적도 판이하며 분양시기도 차이가 있으므로 권형점포의 거래가액을 제2형 점포의 시가로 삼을 수 없다고 한 원심을 정당하다고 하였다(피고 상고 기각). 제2형 점포의 실제 분양대가와 그 대가가 현저히 낮은지에 관한 판단은 판결문에 없다. 법인세 부당행위계산과 공통된 쟁점이다. -/
def «89누169-4» : Facts := { date := 19840101, kind := some .lowPrice, method := some .comparable, goods := some true, related := some true, comparableExists := some false, valuationSound := some false }

/-- 89누3267-1 (선고 19900309). 피고는 계약서상 매매대금 1,889,000,000원 외에 매수인이 인수한 채무 504,655,520원도 매매대금의 일부라고 보아 총액을 2,393,655,520원으로 인정하였고 원심도 같았다. 대법원은 인수채무는 원래 병원설립위원회의 채무로서 원고와 무관하고, 원고와 한인의료재단 사이의 매매대금은 1,889,000,000원이며 채무인수금은 매매대금과 별도로 -/
def «89누3267-1» : Facts := { date := 19841217, kind := some .consideration, nature := some .price, received := some false }

/-- 89누3656-2 (선고 19900327). 원고는 건설용역 제공의 대가로 금전이 아니라 사용료 총액이 휴게소 건물 감정평가액에 달할 때까지의 무상사용권을 취득한 것이므로 과세표준은 법 제13조 제1항 제2호에 의하여 용역의 시가, 즉 공사비 총액(1,528,172,203원)이 된다고 한 원심을 정당하다고 하였다. 판결문에 공급시기라는 표시는 없고, event_date는 준공검사일(1986.8.1.) -/
def «89누3656-2» : Facts := { date := 19860801, kind := some .nonMonetary, method := some .cost, goods := some false, valuationSound := some true, reclamation := some false }

/-- 90누2017-2 (선고 19900525). 원고는 캐노피 공급대가로 금전이 아니라 사용료 총액이 기부가액에 달할 때까지의 무상사용권을 취득하였으므로 과세표준은 법 제13조 제1항에 의하여 그 재화의 시가가 되고 사용료 상당액 중 1년분을 과세표준으로 할 것은 아니라고 한 원심을 정당하다고 하였다. 피고가 시가를 구체적으로 어떤 금액·방법으로 산정하였는지와 그 합리성에 관한 판단은 판결문에 없다(va -/
def «90누2017-2» : Facts := { date := 19880208, kind := some .nonMonetary, goods := some true, reclamation := some false }

/-- 90누9339-1 (선고 19910423). 원고가 임차인으로부터 받은 임대분양금을 임대분양기간 월수로 나누어 매월 균등 공제처리하여 기간 종료 후 반환할 필요가 없도록 하고 매월 공제액에 대한 부가가치세는 임차인이 부담하기로 약정하였다면, 매월 공제하는 월세 상당액은 과세대상이 되고, 점용허가를 받아 임대하고 임대보증금을 받은 경우가 아니어서 건설비 상당액을 임대보증금으로 보지 않는다는 시행령 조항 -/
def «90누9339-1» : Facts := { date := 19910423, kind := some .consideration, nature := some .price, received := some true }

/-- 91누8104-1 (선고 19920428). 원심은 캐디가 원고와 고용관계 없이 독립적으로 용역을 공급하고 원고는 봉사료를 대신 받아 전달할 뿐이라고 보아 봉사료를 과세표준에 포함시킨 처분을 위법하다고 하였다. 대법원은 원고가 동업자 간 협의로 봉사료 금액을 정하고 정액 봉사료를 회비에 가산하여 시설이용료와 구분 없이 일괄 납부받았으며 영수증에 봉사료를 별도로 기재하지 않은 사실이 인정되고, 캐디 서 -/
def «91누8104-1» : Facts := { date := 19920428, kind := some .consideration, nature := some .tip, tipStated := some false, tipPaid := some true, tipBooked := some false, tipIsWage := some true }

/-- 92누9715-3 (선고 19930727). 보세구역 내에서 재화를 공급하고 공급받은 자가 이를 수입하여 공급과 수입이 모두 과세대상이 되는 경우 공급의 과세표준은 수입 과세표준 금액을 제외한 나머지가 되므로, 원고의 국내조달 기자재 공급 과세표준에서 소외회사의 외국조달 부품 수입 과세표준 상당액은 제외되어야 하고 이는 그 수입에 부가가치세가 면제되는지와 상관없다고 하여 피고의 상고를 기각하였다. 원 -/
def «92누9715-3» : Facts := { date := 19930727, kind := some .consideration, nature := some .importBase }

/-- 96누13-1 (선고 19961206). 임대사업자가 임차인으로부터 월 임료 등과 구분하여 편의상 함께 수령하는 관리비 명목의 전기료·수도료·냉난방료·청소비·경비비 등은 공공요금 등의 납입 대행이거나 다른 용역의 대가여서 임대용역의 과세표준에 포함되지 않는다고 하여, 순수 임대용역의 시가 산정에서 관리비가 포함되지 않는다고 본 원심을 정당하다고 하였다(피고 상고 기각). 이 사건에서는 저가 임대의 -/
def «96누13-1» : Facts := { date := 19880701, kind := some .consideration, nature := some .costPass, separatelyCollected := some true }

/-- 96누13-2 (선고 19961206). 원고는 1988.10. 원고와 가족을 주주로 한 소외 1 회사를 설립하여 부동산 전체를 보증금 3억 원(1992.1.1. 6억 원)에 임대하고 소외 1 회사는 종전 임차인들에게 전대하였다. 원심은 소외 1 회사가 수령한 임대료가 특수관계 없는 자와의 정상적인 거래에서 형성된 가격으로서 시가이고, 원고가 받은 임대료는 그 20~30%에 불과하여 현저하게 낮으 -/
def «96누13-2» : Facts := { date := 19880701, kind := some .lowPrice, method := some .comparable, goods := some false, related := some true, gratuitous := some false, undulyLow := some true, comparableExists := some true, valuationSound := some true }

/-- 97누15722-1 (선고 19971209). 아파트 분양업체가 수분양자들이 중도금과 잔금을 약정기일에 지급하지 않으면 지체된 금액에 대하여 지체 기간 동안 일정 연체요율에 의한 연체료를 가산하여 받기로 약정하고 그에 따라 대금과 연체료를 받아 온 경우, 그 연체료는 아파트 공급과 대가관계에 있는 금전이 아니어서 과세표준에 포함되지 않는다고 한 원심을 판례에 따른 것으로 정당하다고 하였다(환급거절처분  -/
def «97누15722-1» : Facts := { date := 19971209, kind := some .consideration, nature := some .lateInterest }

/-- 97누14927-2 (선고 19990709). 원고가 회원들로부터 받은 식대 및 회비 등(탈퇴 시 반환되지 않는 가입비, 기여금, 최저부담금, 월회비)은 식당·운동시설 등을 사용하게 하는 용역과 경제적 대가관계가 있으므로, 과세표준에는 이미 신고·납부한 식대뿐 아니라 회비 등도 포함된다고 하여 과세처분이 적법하다고 본 원심의 결론을 정당하다고 하였다. 탈퇴 시 반환되는 정회원 가입비는 제외된다(판결요지 -/
def «97누14927-2» : Facts := { date := 19990709, kind := some .consideration, nature := some .price, received := some true }

theorem «82누451-1_ok» : calibrated «82누451-1» = unlawful := by decide
theorem «81누412-1_ok» : calibrated «81누412-1» = unlawful := by decide
theorem «82누465-1_ok» : calibrated «82누465-1» = unlawful := by decide
theorem «84누264-1_ok» : calibrated «84누264-1» = lawful := by decide
theorem «85누514-1_ok» : calibrated «85누514-1» = unlawful := by decide
theorem «86누10-1_fail» : calibrated «86누10-1» ≠ lawful := by decide
theorem «86누229-1_ok» : calibrated «86누229-1» = unlawful := by decide
theorem «84누465-1_fail» : calibrated «84누465-1» ≠ lawful := by decide
theorem «86누532-1_ok» : calibrated «86누532-1» = unlawful := by decide
theorem «86누647-1_ok» : calibrated «86누647-1» = unlawful := by decide
theorem «86누863-1_ok» : calibrated «86누863-1» = unlawful := by decide
theorem «86누874-1_ok» : calibrated «86누874-1» = lawful := by decide
theorem «86누510-2_ok» : calibrated «86누510-2» = unlawful := by decide
theorem «87누718-1_ok» : calibrated «87누718-1» = unlawful := by decide
theorem «86누801-1_ok» : calibrated «86누801-1» = unlawful := by decide
theorem «87누628-1_ok» : calibrated «87누628-1» = unlawful := by decide
theorem «87누181-1_ok» : calibrated «87누181-1» = unlawful := by decide
theorem «88누1417-2_ok» : calibrated «88누1417-2» = unlawful := by decide
theorem «89누2332-1_ok» : calibrated «89누2332-1» = unlawful := by decide
theorem «89누2332-2_ok» : calibrated «89누2332-2» = unlawful := by decide
theorem «89누2332-3_ok» : calibrated «89누2332-3» = undetermined := by decide
theorem «89누2332-4_ok» : calibrated «89누2332-4» = unlawful := by decide
theorem «89누169-1_ok» : calibrated «89누169-1» = lawful := by decide
theorem «89누169-2_ok» : calibrated «89누169-2» = lawful := by decide
theorem «89누169-3_ok» : calibrated «89누169-3» = unlawful := by decide
theorem «89누169-4_ok» : calibrated «89누169-4» = unlawful := by decide
theorem «89누3267-1_ok» : calibrated «89누3267-1» = unlawful := by decide
theorem «89누3656-2_fail» : calibrated «89누3656-2» ≠ lawful := by decide
theorem «90누2017-2_fail» : calibrated «90누2017-2» ≠ lawful := by decide
theorem «90누9339-1_ok» : calibrated «90누9339-1» = lawful := by decide
theorem «91누8104-1_ok» : calibrated «91누8104-1» = lawful := by decide
theorem «92누9715-3_ok» : calibrated «92누9715-3» = unlawful := by decide
theorem «96누13-1_fail» : calibrated «96누13-1» ≠ unlawful := by decide
theorem «96누13-2_ok» : calibrated «96누13-2» = lawful := by decide
theorem «97누15722-1_ok» : calibrated «97누15722-1» = unlawful := by decide
theorem «97누14927-2_ok» : calibrated «97누14927-2» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «82누451-1_literal» : literal «82누451-1» = unlawful := by decide
theorem «81누412-1_literal» : literal «81누412-1» = unlawful := by decide
theorem «82누465-1_literal_fails» : literal «82누465-1» ≠ unlawful := by decide
theorem «84누264-1_literal» : literal «84누264-1» = lawful := by decide
theorem «85누514-1_literal» : literal «85누514-1» = unlawful := by decide
theorem «86누10-1_literal» : literal «86누10-1» = lawful := by decide
theorem «86누229-1_literal» : literal «86누229-1» = unlawful := by decide
theorem «84누465-1_literal_fails» : literal «84누465-1» ≠ lawful := by decide
theorem «86누532-1_literal» : literal «86누532-1» = unlawful := by decide
theorem «86누647-1_literal» : literal «86누647-1» = unlawful := by decide
theorem «86누863-1_literal» : literal «86누863-1» = unlawful := by decide
theorem «86누874-1_literal» : literal «86누874-1» = lawful := by decide
theorem «86누510-2_literal» : literal «86누510-2» = unlawful := by decide
theorem «87누718-1_literal» : literal «87누718-1» = unlawful := by decide
theorem «86누801-1_literal» : literal «86누801-1» = unlawful := by decide
theorem «87누628-1_literal» : literal «87누628-1» = unlawful := by decide
theorem «87누181-1_literal» : literal «87누181-1» = unlawful := by decide
theorem «88누1417-2_literal_fails» : literal «88누1417-2» ≠ unlawful := by decide
theorem «89누2332-1_literal» : literal «89누2332-1» = unlawful := by decide
theorem «89누2332-2_literal» : literal «89누2332-2» = unlawful := by decide
theorem «89누2332-3_literal_fails» : literal «89누2332-3» ≠ undetermined := by decide
theorem «89누2332-4_literal» : literal «89누2332-4» = unlawful := by decide
theorem «89누169-1_literal» : literal «89누169-1» = lawful := by decide
theorem «89누169-2_literal» : literal «89누169-2» = lawful := by decide
theorem «89누169-3_literal» : literal «89누169-3» = unlawful := by decide
theorem «89누169-4_literal» : literal «89누169-4» = unlawful := by decide
theorem «89누3267-1_literal» : literal «89누3267-1» = unlawful := by decide
theorem «89누3656-2_literal_fails» : literal «89누3656-2» ≠ lawful := by decide
theorem «90누2017-2_literal_fails» : literal «90누2017-2» ≠ lawful := by decide
theorem «90누9339-1_literal» : literal «90누9339-1» = lawful := by decide
theorem «91누8104-1_literal» : literal «91누8104-1» = lawful := by decide
theorem «92누9715-3_literal» : literal «92누9715-3» = unlawful := by decide
theorem «96누13-1_literal_fails» : literal «96누13-1» ≠ unlawful := by decide
theorem «96누13-2_literal» : literal «96누13-2» = lawful := by decide
theorem «97누15722-1_literal_fails» : literal «97누15722-1» ≠ unlawful := by decide
theorem «97누14927-2_literal» : literal «97누14927-2» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("82누451-1", «82누451-1», unlawful),
  ("81누412-1", «81누412-1», unlawful),
  ("82누465-1", «82누465-1», unlawful),
  ("84누264-1", «84누264-1», lawful),
  ("85누514-1", «85누514-1», unlawful),
  ("86누10-1", «86누10-1», lawful),
  ("86누229-1", «86누229-1», unlawful),
  ("84누465-1", «84누465-1», lawful),
  ("86누532-1", «86누532-1», unlawful),
  ("86누647-1", «86누647-1», unlawful),
  ("86누863-1", «86누863-1», unlawful),
  ("86누874-1", «86누874-1», lawful),
  ("86누510-2", «86누510-2», unlawful),
  ("87누718-1", «87누718-1», unlawful),
  ("86누801-1", «86누801-1», unlawful),
  ("87누628-1", «87누628-1», unlawful),
  ("87누181-1", «87누181-1», unlawful),
  ("88누1417-2", «88누1417-2», unlawful),
  ("89누2332-1", «89누2332-1», unlawful),
  ("89누2332-2", «89누2332-2», unlawful),
  ("89누2332-3", «89누2332-3», undetermined),
  ("89누2332-4", «89누2332-4», unlawful),
  ("89누169-1", «89누169-1», lawful),
  ("89누169-2", «89누169-2», lawful),
  ("89누169-3", «89누169-3», unlawful),
  ("89누169-4", «89누169-4», unlawful),
  ("89누3267-1", «89누3267-1», unlawful),
  ("89누3656-2", «89누3656-2», lawful),
  ("90누2017-2", «90누2017-2», lawful),
  ("90누9339-1", «90누9339-1», lawful),
  ("91누8104-1", «91누8104-1», lawful),
  ("92누9715-3", «92누9715-3», unlawful),
  ("96누13-1", «96누13-1», unlawful),
  ("96누13-2", «96누13-2», lawful),
  ("97누15722-1", «97누15722-1», unlawful),
  ("97누14927-2", «97누14927-2», lawful)
]

end VJK.VAT.TaxBase.Holdout
