import VerifiedJudgeKr.CIT.Interest

/-!
# 지급이자 손금불산입(업무무관 자산·가지급금) hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/cit28/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.Interest.Holdout

open Verdict

/-- 85누933-1 (선고 19861223). 대법원은 유산스 수입대전에 포함된 이자는 국제무역거래에서 물품매입에 따른 부대비용이고, 물품대금과 그 이자는 법인세법 제18조의3 제1항의 차입금과 그 이자에 해당하지 않는다고 하여 같은 취지의 원심을 정당하다고 하고 피고의 상고를 기각하였다. 원고는 밀가루를 생산하는 제분회사(금융기관 아님)이다. 이 쟁점의 사업연도는 판결문에 특정되어 있지 않다(다른 쟁 -/
def «85누933-1» : Facts := { date := 19861223, kind := some .borrowing, financialInstitution := some false }

/-- 91누1950-1 (선고 19920225). 대법원은 '임대에 쓰이고 있는 건축물이 없는 토지'란 당해 법인의 임대에 쓰이고 있는 토지로서 그 지상에 건축물이 없는 토지를 뜻하고, 그 건축물이 토지 소유 법인의 소유건축물에 한정되지 않는다고 하여, 같은 취지의 원심(원고 승소)을 정당하다고 하고 피고의 상고를 기각하였다. 판결문에는 토지의 구체적 사실관계(취득일, 사업연도, 지상 건축물 소유자 등)가 -/
def «91누1950-1» : Facts := { date := 19901231, kind := some .realty, ground := some .listedType }

/-- 91누11643-1 (선고 19921027). 파기환송. 원심은 골프장용 부동산을 수입금액만으로 비업무용으로 판정하게 한 시행규칙 제18조 제3항 제8호·제5항 제2호가 모법에 위배되어 무효이거나 행정규칙에 불과하다고 보아 처분을 취소하였으나, 대법원은 위 규정이 위임범위를 벗어난 무효의 규정이 아니고 법규성이 있다고 하여 원심을 파기하였다(지급이자 손금불산입이 적법하다는 방향). 원심 인정 사실: 원 -/
def «91누11643-1» : Facts := { date := 19901231, kind := some .realty, ground := some .listedType }

/-- 91누11643-2 (선고 19921027). 대법원은 유지관리비 손금불산입은 법 제16조 제7호, 시행령 제30조 제1호만으로 따로 판단하여야 하고, 과세요건 발생 당시인 1988년도에는 시행령 제30조 제1호의 '업무에 관련이 없는 자산'의 범위에 시행규칙 제18조 제3항 제8호와 같은 규정이 없었다고 하였다(1990.4.4. 재무부령 제1818호로 시행규칙 제11조가 개정되면서 비로소 포함). 골 -/
def «91누11643-2» : Facts := { date := 19901231, kind := some .realty, ground := some .listedType, directlyUsed := some true }

/-- 91누8302-1 (선고 19921110). 파기환송. 원심은 대여가 은행들의 구제금융조치와 기업지도반의 자금관리지도에 따른 것이고 원고의 존속·소생을 위하여 필요한 대여여서 업무와 직접 관련이 있다고 보아 처분을 위법하다고 하였다. 대법원은 순수한 운전자금 대여라면 원고의 목적사업·영업내용에 비추어 업무와 관련없이 지급한 가지급금에 해당하고, 기업지도반의 지도·승인이 있었다거나 원고의 존속·소생을  -/
def «91누8302-1» : Facts := { date := 19901231, kind := some .loan, transaction := some .lending, relatedParty := some true, businessRelated := some false }

/-- 91누8302-2 (선고 19921110). 파기환송. 대법원은 조선견직의 부채를 대위변제함으로써 발생한 채권도 원고의 목적사업·영업내용에 비추어 업무와 관련없이 지급한 가지급금에 해당하고, 기업지도반의 지도·승인이나 원고의 존속·소생 목적이 있었다 하여 결론을 달리할 것이 아니라고 하여, 업무와 직접 관련이 있다고 본 원심을 파기하였다(손금불산입이 적법하다는 방향). 판결은 대여금과 대위변제 채권을 -/
def «91누8302-2» : Facts := { date := 19901231, kind := some .loan, transaction := some .quasiLoan, relatedParty := some true, businessRelated := some false }

/-- 92누3854-1 (선고 19921110). 대법원은 행정관청으로부터 인·허가를 받은 업무는 법인의 업무에 포함되고, 재개발사업 시행의 일환으로 토지를 추가 취득하고 지상 건축물을 철거하며 미취득 토지의 매수협의를 계속한 일련의 준비작업도 재개발사업의 업무범위에 속하므로, 적어도 사업시행인가기간 내에는 건축공사에 착공하지 못하였다는 사유만으로 업무에 직접 사용하지 아니하는 부동산이라고 단정할 수 없다 -/
def «92누3854-1» : Facts := { date := 19901231, kind := some .realty, ground := some .unused, acquisitionValid := some true, directlyUsed := some true }

/-- 92누5416-1 (선고 19921110). 대법원은 상호신용금고가 상호신용금고법 제11조 제1항의 업무(상호신용계·신용부금 등)와 관련하여 지급하는 이자는 영업비용으로서 전부 손금산입되지만, 업무로서 수신한 자금이 아닌 타금융기관으로부터 빌린 일반차입금의 이자는 구 법인세법 제18조의3 제1항 및 시행령 제43조의2의 '차입금의 지급이자'에 해당한다고 하여, 같은 취지의 원심을 정당하다고 하고 원고 -/
def «92누5416-1» : Facts := { date := 19901231, kind := some .borrowing, financialInstitution := some true, fromPublic := some false }

/-- 92누12131-1 (선고 19930223). 파기환송. 원심은 무상주에 대한 적용 배제 규정이 없고 법령 개정으로 보유까지 규제하게 되었다는 이유로 무상주도 '다른 법인의 주식'에 포함된다고 보았다(피고는 액면가액 상당을 자산의 합계액에 포함). 대법원은 입법취지상 기업의 실제 자금운용 기준으로 해석하여야 하고, 자산의 합계액 중 다른 법인의 주식가액은 주식을 취득하기 위하여 실제 지급하였거나 지급할 -/
def «92누12131-1» : Facts := { date := 19901231, kind := some .share, beneficial := some true, excludedShare := some false, bookValuePositive := some false }

/-- 94누3889-1 (선고 19941014). 대법원은 유예기간 산정의 기준인 취득시기에 관하여 구 법인세법 제18조의3, 시행령 제43조의2, 시행규칙 제18조에 따로 정한 바 없고, 지급이자 손금부인과 양도차익 과세는 입법목적이 달라 조세법률주의상 특별부가세의 취득시기 규정을 비업무용 부동산 판정에 그대로 적용할 수 없다고 하였다. 원고는 1986.4.10. 한국토지개발공사로부터 토지를 매수(잔대금 -/
def «94누3889-1» : Facts := { date := 19901231, kind := some .realty, ground := some .unused, acquireDate := some 19900711 }

/-- 94누2619-1 (선고 19941125). 파기환송. 원심은 이 부동산이 법인세법 제18조의3 제1항 제1호의 부동산이 아니므로 법 제16조 제7호, 시행령 제30조 제1호로 손금불산입할 수 없다고 하였다. 대법원은 제18조의3은 지급이자에 관한 규정이어서 적용 여지가 없고(원심이 든 제1항 제1호는 1990.12.31. 법률 제4282호로 개정된 것으로 1991.1.1. 이후 최초 개시 사업연도분 -/
def «94누2619-1» : Facts := { date := 19910331, kind := some .realty, ground := some .listedType, directlyUsed := some true }

/-- 95누1026-1 (선고 19950613). 대법원은 '법령의 규정에 의하여 사용이 금지 또는 제한된 부동산'에는 법령 규정 자체로 직접 금지·제한된 경우뿐 아니라 행정청이 행정작용의 일환으로 건축허가를 일체 하여 주지 않아 현실적으로 사용이 금지·제한된 경우도 포함된다고 하였다. 원고는 1990.1.22.부터 1990.7.18.까지 4회에 걸쳐 토지 10필을 주택건설용으로 취득하여 아파트 건축 설계 -/
def «95누1026-1» : Facts := { date := 19950613, kind := some .realty, ground := some .unused, graceClass := some .specialSite, restriction := some .administrative, acquisitionValid := some true, directlyUsed := some false, restrictBlocks := some true, restrictStart := some 19901110 }

/-- 96누4886-1 (선고 19970211). 대법원은 법인이 목적사업에 관한 행정관청의 허가 등을 받기 위하여 법령이나 행정관청이 정한 기준을 갖추려면 의무적으로 확보하여야 하는 범위 내의 토지는 목적사업 수행을 위하여 반드시 보유하여야 하는 것이므로 시행규칙 제18조 제3항 제2호의 규정에 불구하고 그 전부가 비업무용 부동산에 해당하지 않는다고 하여, 같은 취지의 원심을 정당하다고 하고 피고 상고를 -/
def «96누4886-1» : Facts := { date := 19901231, kind := some .realty, acquisitionValid := some true, listedExclusion := some true }

/-- 96누19215-1 (선고 19970627). 대법원은 주차장업을 주업으로 하는 법인이 허가를 받아 노외주차장을 설치·운영하면서 주차요금을 주차장법에 기한 조례와 관리규정에 따라 받도록 되어 있다고 하여 '법령의 규정에 의하여 사용이 금지 또는 제한된 부동산'에 해당한다고 볼 수 없다고 하고, 비업무용 부동산에서 제외되지 않는다고 본 원심을 정당하다고 하였다. 또 자산가액을 취득가액·장부가액·기준시가  -/
def «96누19215-1» : Facts := { date := 19931231, kind := some .realty, ground := some .listedType, restriction := some .notRestricted, directlyUsed := some true, typeException := some false }

/-- 96누19215-2 (선고 19970627). 대법원은 구 시행령 제30조 제1호는 법 제16조 제7호의 '직접 그 업무에 관련이 없다고 정부가 인정한 금액'의 의미를 구체화한 것에 지나지 않아 모법의 위임을 벗어난 것이 아니고, 그 비용은 전액을 손금에 산입하지 않는 것이지 수입금액 비율 미달로 비업무용 부동산이 된 경우라 하여 실제 수입금액에 상응하는 비용만큼을 손금에 산입할 수는 없다고 하여, 같 -/
def «96누19215-2» : Facts := { date := 19931231, kind := some .realty, ground := some .listedType, restriction := some .notRestricted, directlyUsed := some true, typeException := some false }

/-- 96누3821-1 (선고 19970708). 대법원은 원고가 1984.3.15. 차고지를 이전한 후 토지를 업무에 사용하지 않고 나대지로 보유하였으므로 시행규칙 제18조 제3항 제1호의 업무에 직접 사용되지 아니하는 부동산에 해당하고 유예기간(1990.4.4. 개정 전 취득 후 2년, 개정 후 1년)이 도과하였음이 역수상 명백하다고 하였다. 시행규칙 제18조 제3항 각 호의 어느 하나에 해당하면 바로 -/
def «96누3821-1» : Facts := { date := 19900531, kind := some .realty, ground := some .unused, graceClass := some .bareLand, restriction := some .notRestricted, directlyUsed := some false, restrictBlocks := some false, graceMonths := some 24 }

/-- 97누1280-1 (선고 19980213). 취득 전부터 시흥군수의 공동주택 건설사업계획 승인 보류 방침(1986. 9. 11. 공고, 1987. 6. 5. 재공고)과 1978. 12. 22. 이후의 계획도로 예정으로 행정작용에 의한 사용 금지·제한이 이미 있었으므로 '취득 후' 사용이 금지·제한된 토지가 아니라고 본 원심을 지지. 정당한 사유는 일반적 예외사유가 아니라고 하여 상고기각(법원은 정당한 -/
def «97누1280-1» : Facts := { date := 19901231, kind := some .realty, ground := some .unused, graceClass := some .specialSite, restriction := some .administrative, acquisitionValid := some true, directlyUsed := some false, restrictBlocks := some false, justified := some false, acquireDate := some 19880212, disposedDate := some 19920824, restrictStart := some 19781222, graceMonths := some 24 }

/-- 96누17011-1 (선고 19980227). 원고가 1981. 8. 22. 이래 4회에 걸쳐 이익잉여금 자본전입에 따른 무상주를 취득·보유 중인데, 그 액면금액은 의제배당으로 익금산입되므로 세무상 장부가액이 되어 다른 법인 주식의 가액에 포함된다고 보아 이를 포함시켜 손금불산입 지급이자를 산출한 처분이 적법하다고 한 원심을 지지. 기업회계기준상 수익으로 인식하지 않는다거나 구 서식이 '주식취득자금'이 -/
def «96누17011-1» : Facts := { date := 19901231, kind := some .share, beneficial := some true, bookValuePositive := some true }

/-- 97누2641-1 (선고 19980313). 이 사건 토지 일대에는 취득(1988. 8. 4. 잔대금 지급) 전인 1987. 5. 2. 아파트지구 지정고시가 있어 취득 당시 이미 사용이 제한되어 있었으므로 '취득 후' 사용이 금지·제한된 토지가 아니고, 개발기본계획 미신청으로 지구지정 효력이 상실된 것은 제한의 해제일 뿐 새로운 제한이 아니라고 하여 원심을 지지. 정당한 사유는 일반적 예외사유가 아니 -/
def «97누2641-1» : Facts := { date := 19980313, kind := some .realty, ground := some .trading, graceClass := some .specialSite, restriction := some .statute, acquisitionValid := some true, restrictBlocks := some false, justified := some false, acquireDate := some 19880804, restrictStart := some 19870502 }

/-- 96누3906-1 (선고 19980424). 파기환송. 원심은 가건물을 지어 공사기간 동안 사용하였더라도 고유업무에 사용한 것이 아니라고 하였으나, 대법원은 원심이 확정한 대로 토지 일부를 현장사무실·인부숙소용 가건물의 부속토지로 사용하였다면 시행규칙 제18조 제3항 제2호 소정의 기준면적은 건축물에 직접 사용하는 부속토지로서 비업무용 부동산에서 제외된다고 하였다(기준면적 초과 부분만 비업무용). 면 -/
def «96누3906-1» : Facts := { date := 19881231, kind := some .realty, ground := some .unused, graceClass := some .buildingSite, restriction := some .statute, acquisitionValid := some true, directlyUsed := some true, restrictBlocks := some false, useStartDate := some 19860417, graceMonths := some 6 }

/-- 96누3906-2 (선고 19980424). 파기환송. 원심은 야적장 사용 주장 사실을 심리하지 않은 채 야적장으로 사용하였더라도 고유업무 사용이 아니라고 하였으나, 대법원은 토목·건축을 목적사업으로 하는 법인이 토지를 건축자재 야적장으로 사용하는 것은 고유업무에 직접 사용하는 것이므로 원고 주장대로 사용하였다면 1988·1989 사업연도에는 '업무에 직접 사용하지 아니하는 부동산'에 해당하지 않는다 -/
def «96누3906-2» : Facts := { date := 19881231, kind := some .realty, ground := some .unused, graceClass := some .buildingSite, restriction := some .statute, acquisitionValid := some true, restrictBlocks := some false, graceMonths := some 6 }

/-- 96누3906-3 (선고 19980424). 파기환송. 원고는 1984. 7. 25. 이사회 결의로 재개발 후 취득할 건물을 사옥으로 정하고 1986. 12. 1. 건물신축공사에 착공하여 공사를 계속하다가 완공 전에 토지를 양도하였다. 대법원은 1990. 4. 4. 신설된 시행규칙 제18조 제6항(업무용으로 사용하기 위하여 건설에 착공한 때에는 업무에 직접 사용한 것으로 봄)이 적용되는 1990·19 -/
def «96누3906-3» : Facts := { date := 19901231, kind := some .realty, ground := some .unused, graceClass := some .buildingSite, restriction := some .statute, acquisitionValid := some true, directlyUsed := some true, restrictBlocks := some false, useStartDate := some 19861201, graceMonths := some 6 }

/-- 96누3906-4 (선고 19980424). 나머지 상고 기각 부분. 재개발사업시행 인가를 받지 않았고 목적사업에 재개발구역 내 토지 취득·보유가 없는 원고가 재개발공사 수급을 위해 토지를 취득·보유하여 조합원이 되었거나 토지가 재개발사업에 제공되었다는 것만으로는 고유업무에 직접 사용한 것이 아니고, 취득 전에 이미 재개발구역으로 지정고시되어 '취득 후' 사용제한이 아니며, 원고가 주장하는 사유는 시 -/
def «96누3906-4» : Facts := { date := 19901231, kind := some .realty, ground := some .unused, restriction := some .statute, acquisitionValid := some true, directlyUsed := some false, restrictBlocks := some false, justified := some false, graceMonths := some 6 }

/-- 97누4036-1 (선고 19980529). 원고 상고 기각. 면허 또는 인가에서 정한 정류장 규모 범위 내의 토지만 (마)목의 정류장용 토지로서 비업무용 부동산에서 제외되고, 규모변경 인가로 정류장 면적에서 제외된 이 사건 토지는 이에 해당하지 않는다고 본 원심을 지지. 토지의 실제 사용 여부에 관한 상고이유는 원심의 부가적 판단에 관한 것이라 하여 판단하지 않았다. 사업연도·취득일·규모변경일은 판 -/
def «97누4036-1» : Facts := { date := 19901231, kind := some .realty, ground := some .listedType, typeException := some false, listedExclusion := some false }

/-- 97누4036-2 (선고 19980529). 피고 상고 기각. 정류장 규모변경은 사업의 일부 폐업에 다름없으므로 제18조 제4항 제3호를 적용하여 규모변경일로부터 2년간은 비업무용 부동산으로 볼 수 없다고 한 원심을 지지. 제4항은 제3항에 '불구하고' 비업무용으로 보지 않는다는 것이므로 그 2년 동안 임대용으로 사용되었더라도 결론이 달라지지 않는다고 하였다. 날짜는 판결문에 없다. -/
def «97누4036-2» : Facts := { date := 19901231, kind := some .realty, ground := some .listedType, typeException := some false, listedExclusion := some true }

/-- 98두2539-1 (선고 19980821). 파기환송. 원심은 공장·창고·기숙사 전체(3,941.94㎡)를 하나로 보아 임대 전용 부동산이라 하였으나, 대법원은 기숙사 건물이 필지를 달리하는 토지에 별도로 축조되어 블록 담으로 경계가 지워져 있고 전혀 임대된 바 없으므로 별개의 건물로 보아 그 자체만으로 판단하여야 하고, 임대에 제공된 바 없는 이상 임대 전용 부동산이 아니라고 하였다. 원고가 차입금 -/
def «98두2539-1» : Facts := { date := 19941231, kind := some .leverageRealty, excessBorrowing := some true, listedUse := some false }

/-- 98두2539-2 (선고 19980821). 대법원은 공장 및 창고 건물은 공장 이전(1991. 3. 18.경) 후 모두 임대에 제공하거나 일시 빈 공간으로 남겨져 있었다고 보고 '이 사건 부동산 중 임대 전용 부동산에 해당하는 부분은 실제로 임대에 제공된 공장 및 창고 건물에 한한다'고 하였다. 원심판결 전부가 파기환송되었으나 이 부분에 대한 대법원의 방향은 임대 전용 부동산 해당이다. 공장 462 -/
def «98두2539-2» : Facts := { date := 19941231, kind := some .leverageRealty, excessBorrowing := some true, listedUse := some true }

/-- 97누3736-2 (선고 19980908). 위 부칙은 차입금 과다법인 지급이자 손금불산입 규정이 신설된 1989. 12. 30. 이전에 이미 제2항 제3호의 부동산을 취득한 법인을 위한 유예규정이므로, 1989. 12. 31. 이전에 취득하였더라도 취득 당시 그 규정의 부동산이 아니었다면 적용되지 않는다고 하여 부칙을 적용하지 않은 원심을 지지. 부동산의 구체적 용도, 차입금·자기자본, 사업연도는  -/
def «97누3736-2» : Facts := { date := 19901231, kind := some .leverageRealty, listedUse := some true }

/-- 97누12068-1 (선고 19981110). 파기환송(피고 패소 부분). 대법원은 1990. 5. 15. 서울특별시장의 상업용 건물 건축허가제한 조치가 '법령의 규정에 의한 사용 금지·제한'에 포함된다는 원심 판단은 지지하였으나, 이 토지는 1983. 2. 4. 유원지로 결정되고 세부시설에 관광호텔이 포함되어 있지 않아(1996. 4. 10. 변경결정에도 불포함) 특별한 사정이 없는 한 취득 전에 이 -/
def «97누12068-1» : Facts := { date := 19981110, kind := some .realty, ground := some .unused, graceClass := some .buildingSite, restriction := some .administrative, acquisitionValid := some true, restrictBlocks := some false, acquireDate := some 19890511, restrictStart := some 19900515 }

/-- 97누11812-2 (선고 19981223). 원심이 1992. 12. 31. 대통령령 제13803호로 개정된 시행령 제43조의2 제8항이 원고의 1992 사업연도에 적용되지 않는다고 본 것은 잘못이나(부칙상 시행 후 최초 신고분부터 적용), 수신자금은 예금 수입, 유가증권·채무증서 발행으로 불특정 다수인으로부터 채무를 부담하여 획득한 자금을 말하고 콜머니 자금은 이에 해당하지 않으며 열거된 개별 차입 -/
def «97누11812-2» : Facts := { date := 19921231, kind := some .borrowing, financialInstitution := some true, fromPublic := some false }

/-- 97누14163-1 (선고 19990409). 원고가 1992. 12. 29. 근저당권 실행으로 토지 및 지상 건물을 취득하여 업무에 직접 사용하지 않다가 1994. 3. 9. 성업공사에 매각을 위임하였다. 시행규칙 제18조 제4항 제11호 (가)목으로 취득일부터 1년간, (나)목으로 매각 위임 이후 기간은 제외되나, 비업무용 부동산 해당 여부는 사업연도 단위로 판정하는 것이 아니므로 그 사이 69일간 -/
def «97누14163-1» : Facts := { date := 19940630, kind := some .realty, ground := some .unused, graceClass := some .other, acquisitionValid := some true, directlyUsed := some false, listedExclusion := some false, justified := some false, acquireDate := some 19921229 }

/-- 98두1482-1 (선고 19990525). 유상승계취득의 취득시기는 원칙적으로 대금을 청산한 날이고 양도인으로부터 사용을 승낙받은 날이 아니라는 원심을 지지. 원심이 1994. 3. 12. 개정 시행규칙(정당한 사유 참작)이 적용되는 것처럼 정당한 사유 주장에 나아가 판단하여 배척한 것은 적절하지 않으나(피고가 비업무용으로 본 기간은 1993. 12. 27.까지여서 개정 규정은 1994. 1. 1. -/
def «98두1482-1» : Facts := { date := 19990525, kind := some .realty, ground := some .unused, acquisitionValid := some true, directlyUsed := some false, justified := some false }

/-- 97누14194-1 (선고 19990625). 피고 상고 기각. 원고 은행이 1990. 11. 26. 건물신축용으로 토지를 취득한 뒤 건축허가신청을 하였으나 1991. 5. 6.부터 1992. 12. 31.까지 계속된 구 건축법 제44조 제2항의 건축허가제한조치로 허가를 받지 못하여 사용하지 못한 것은 법령의 규정에 의한 사용 금지·제한에 해당한다는 원심을 지지. 취득 당시(1990. 6. 5.~199 -/
def «97누14194-1» : Facts := { date := 19931231, kind := some .realty, ground := some .unused, graceClass := some .buildingSite, restriction := some .administrative, acquisitionValid := some true, directlyUsed := some false, restrictBlocks := some true, acquireDate := some 19901126, restrictStart := some 19910506, restrictEnd := some 19921231 }

/-- 97누7219-1 (선고 19990709). 콩크리트제품 제조·판매업 법인인 원고가 1990. 5. 7.부터 1992. 2. 12.까지 사이에 토지거래허가지역 내 토지 17필지를 매수하여 그 무렵 잔금을 청산하고 인도받은 뒤 1993. 3. 26.~1994. 3. 28. 사이에 허가를 받고 1993. 5. 18.~1994. 5. 11. 사이에 등기하였으나 업무에 직접 사용하지 않았다. 유동적 무효 상 -/
def «97누7219-1» : Facts := { date := 19921231, kind := some .realty, ground := some .unused, graceClass := some .bareLand, acquisitionValid := some true, directlyUsed := some false, justified := some false, graceMonths := some 12 }

/-- 99두3379-1 (선고 19990820). 가·나·다동과 창고·소각장이 한 울타리 안에 있고 하나의 등기부·건축물대장에 등재되어 있으나 용도가 구분되고 상당한 거리를 두며 연결통로가 없고 가·나동은 후문으로 출입하는 등 각각 독립적으로 이용하기에 부족함이 없으므로 건물별로 판정하여야 한다고 보아 과세처분이 적법하다고 한 원심을 지지. 위 규정에 근거한 처분이 영업활동을 과도하게 제한하는 위법한 것이 -/
def «99두3379-1» : Facts := { date := 19941231, kind := some .leverageRealty, listedUse := some true }

theorem «85누933-1_fail» : calibrated «85누933-1» ≠ unlawful := by decide
theorem «91누1950-1_fail» : calibrated «91누1950-1» ≠ unlawful := by decide
theorem «91누11643-1_fail» : calibrated «91누11643-1» ≠ lawful := by decide
theorem «91누11643-2_fail» : calibrated «91누11643-2» ≠ unlawful := by decide
theorem «91누8302-1_ok» : calibrated «91누8302-1» = lawful := by decide
theorem «91누8302-2_ok» : calibrated «91누8302-2» = lawful := by decide
theorem «92누3854-1_ok» : calibrated «92누3854-1» = unlawful := by decide
theorem «92누5416-1_ok» : calibrated «92누5416-1» = lawful := by decide
theorem «92누12131-1_ok» : calibrated «92누12131-1» = unlawful := by decide
theorem «94누3889-1_fail» : calibrated «94누3889-1» ≠ unlawful := by decide
theorem «94누2619-1_ok» : calibrated «94누2619-1» = undetermined := by decide
theorem «95누1026-1_ok» : calibrated «95누1026-1» = unlawful := by decide
theorem «96누4886-1_ok» : calibrated «96누4886-1» = unlawful := by decide
theorem «96누19215-1_ok» : calibrated «96누19215-1» = lawful := by decide
theorem «96누19215-2_ok» : calibrated «96누19215-2» = lawful := by decide
theorem «96누3821-1_ok» : calibrated «96누3821-1» = lawful := by decide
theorem «97누1280-1_ok» : calibrated «97누1280-1» = lawful := by decide
theorem «96누17011-1_ok» : calibrated «96누17011-1» = lawful := by decide
theorem «97누2641-1_fail» : calibrated «97누2641-1» ≠ lawful := by decide
theorem «96누3906-1_ok» : calibrated «96누3906-1» = unlawful := by decide
theorem «96누3906-2_fail» : calibrated «96누3906-2» ≠ undetermined := by decide
theorem «96누3906-3_ok» : calibrated «96누3906-3» = unlawful := by decide
theorem «96누3906-4_ok» : calibrated «96누3906-4» = lawful := by decide
theorem «97누4036-1_ok» : calibrated «97누4036-1» = lawful := by decide
theorem «97누4036-2_ok» : calibrated «97누4036-2» = unlawful := by decide
theorem «98두2539-1_ok» : calibrated «98두2539-1» = unlawful := by decide
theorem «98두2539-2_ok» : calibrated «98두2539-2» = lawful := by decide
theorem «97누3736-2_fail» : calibrated «97누3736-2» ≠ lawful := by decide
theorem «97누12068-1_ok» : calibrated «97누12068-1» = lawful := by decide
theorem «97누11812-2_ok» : calibrated «97누11812-2» = lawful := by decide
theorem «97누14163-1_ok» : calibrated «97누14163-1» = lawful := by decide
theorem «98두1482-1_ok» : calibrated «98두1482-1» = lawful := by decide
theorem «97누14194-1_ok» : calibrated «97누14194-1» = unlawful := by decide
theorem «97누7219-1_ok» : calibrated «97누7219-1» = lawful := by decide
theorem «99두3379-1_ok» : calibrated «99두3379-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «85누933-1_literal_fails» : literal «85누933-1» ≠ unlawful := by decide
theorem «91누1950-1_literal_fails» : literal «91누1950-1» ≠ unlawful := by decide
theorem «91누11643-1_literal_fails» : literal «91누11643-1» ≠ lawful := by decide
theorem «91누11643-2_literal_fails» : literal «91누11643-2» ≠ unlawful := by decide
theorem «91누8302-1_literal» : literal «91누8302-1» = lawful := by decide
theorem «91누8302-2_literal_fails» : literal «91누8302-2» ≠ lawful := by decide
theorem «92누3854-1_literal» : literal «92누3854-1» = unlawful := by decide
theorem «92누5416-1_literal» : literal «92누5416-1» = lawful := by decide
theorem «92누12131-1_literal» : literal «92누12131-1» = unlawful := by decide
theorem «94누3889-1_literal_fails» : literal «94누3889-1» ≠ unlawful := by decide
theorem «94누2619-1_literal» : literal «94누2619-1» = undetermined := by decide
theorem «95누1026-1_literal_fails» : literal «95누1026-1» ≠ unlawful := by decide
theorem «96누4886-1_literal» : literal «96누4886-1» = unlawful := by decide
theorem «96누19215-1_literal» : literal «96누19215-1» = lawful := by decide
theorem «96누19215-2_literal» : literal «96누19215-2» = lawful := by decide
theorem «96누3821-1_literal» : literal «96누3821-1» = lawful := by decide
theorem «97누1280-1_literal» : literal «97누1280-1» = lawful := by decide
theorem «96누17011-1_literal» : literal «96누17011-1» = lawful := by decide
theorem «97누2641-1_literal_fails» : literal «97누2641-1» ≠ lawful := by decide
theorem «96누3906-1_literal» : literal «96누3906-1» = unlawful := by decide
theorem «96누3906-2_literal_fails» : literal «96누3906-2» ≠ undetermined := by decide
theorem «96누3906-3_literal» : literal «96누3906-3» = unlawful := by decide
theorem «96누3906-4_literal_fails» : literal «96누3906-4» ≠ lawful := by decide
theorem «97누4036-1_literal» : literal «97누4036-1» = lawful := by decide
theorem «97누4036-2_literal» : literal «97누4036-2» = unlawful := by decide
theorem «98두2539-1_literal» : literal «98두2539-1» = unlawful := by decide
theorem «98두2539-2_literal» : literal «98두2539-2» = lawful := by decide
theorem «97누3736-2_literal_fails» : literal «97누3736-2» ≠ lawful := by decide
theorem «97누12068-1_literal» : literal «97누12068-1» = lawful := by decide
theorem «97누11812-2_literal» : literal «97누11812-2» = lawful := by decide
theorem «97누14163-1_literal» : literal «97누14163-1» = lawful := by decide
theorem «98두1482-1_literal» : literal «98두1482-1» = lawful := by decide
theorem «97누14194-1_literal_fails» : literal «97누14194-1» ≠ unlawful := by decide
theorem «97누7219-1_literal» : literal «97누7219-1» = lawful := by decide
theorem «99두3379-1_literal» : literal «99두3379-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("85누933-1", «85누933-1», unlawful),
  ("91누1950-1", «91누1950-1», unlawful),
  ("91누11643-1", «91누11643-1», lawful),
  ("91누11643-2", «91누11643-2», unlawful),
  ("91누8302-1", «91누8302-1», lawful),
  ("91누8302-2", «91누8302-2», lawful),
  ("92누3854-1", «92누3854-1», unlawful),
  ("92누5416-1", «92누5416-1», lawful),
  ("92누12131-1", «92누12131-1», unlawful),
  ("94누3889-1", «94누3889-1», unlawful),
  ("94누2619-1", «94누2619-1», undetermined),
  ("95누1026-1", «95누1026-1», unlawful),
  ("96누4886-1", «96누4886-1», unlawful),
  ("96누19215-1", «96누19215-1», lawful),
  ("96누19215-2", «96누19215-2», lawful),
  ("96누3821-1", «96누3821-1», lawful),
  ("97누1280-1", «97누1280-1», lawful),
  ("96누17011-1", «96누17011-1», lawful),
  ("97누2641-1", «97누2641-1», lawful),
  ("96누3906-1", «96누3906-1», unlawful),
  ("96누3906-2", «96누3906-2», undetermined),
  ("96누3906-3", «96누3906-3», unlawful),
  ("96누3906-4", «96누3906-4», lawful),
  ("97누4036-1", «97누4036-1», lawful),
  ("97누4036-2", «97누4036-2», unlawful),
  ("98두2539-1", «98두2539-1», unlawful),
  ("98두2539-2", «98두2539-2», lawful),
  ("97누3736-2", «97누3736-2», lawful),
  ("97누12068-1", «97누12068-1», lawful),
  ("97누11812-2", «97누11812-2», lawful),
  ("97누14163-1", «97누14163-1», lawful),
  ("98두1482-1", «98두1482-1», lawful),
  ("97누14194-1", «97누14194-1», unlawful),
  ("97누7219-1", «97누7219-1», lawful),
  ("99두3379-1", «99두3379-1», lawful)
]

end VJK.CIT.Interest.Holdout
