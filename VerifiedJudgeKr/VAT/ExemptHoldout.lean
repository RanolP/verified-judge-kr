import VerifiedJudgeKr.VAT.Exempt

/-!
# 면세 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/vat26/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.Exempt.Holdout

open Verdict

/-- 80누597-1 (선고 19820209). 타피오카는 식용작물인 서류의 지하경근으로, 원고는 절간·포장 등 1차 가공만 거친 상태로 수입하였고 시행규칙 별표 1의 관세율표 0706호에 해당하므로 제12조 제2항 제1호의 가공되지 아니한 식료품으로서 면세라는 원심을 지지했다. 통관 후 전분 제조 등 용도는 고려하지 않는다. -/
def «80누597-1» : Facts := { date := 19820209, category := some .food, inScope := some true }

/-- 82누400-1 (선고 19821123). 수증기로 3~4분 찌는 것은 껍질을 쉽게 벗기기 위한 방법에 지나지 않아 속껍질의 본래 성상에 변화가 없으므로, 삼아피는 제12조 제1항 제1호의 '우리나라에서 생산된 식용에 공하지 아니하는 임산물'이자 시행령 제28조 제2항의 원시가공을 거친 임산물로서 면세라는 원심을 지지했다. -/
def «82누400-1» : Facts := { date := 19821123, category := some .food, inScope := some true }

/-- 82누103-1 (선고 19830614). 원고는 교역사를 위해 타인으로부터 상품 구매신청을 받아주고 일의 성과에 따라 일시적 대가를 지급받은 자유직업에 종사한 것이므로 그 수입은 구 영업세법 시행령 제2조 제3호 (아) 및 부가가치세법 제12조 제1항 제13호, 시행령 제35조 제1호 (타)의 면세대상이라는 원심을 지지하고 피고 상고를 기각했다. -/
def «82누103-1» : Facts := { date := 19830614, category := some .personalService, inScope := some true }

/-- 82누108-1 (선고 19830628). 허리우드 다이아먼드 교역사 한국지사와 업무계약을 맺고 주문성과에 따라 매월 수당을 받은 원고는 일의 성과에 따라 일시적 대가를 계속 지급받는 자유직업에 종사한 것이므로 영업세·부가가치세 면세대상이라는 원심을 지지했다(82누103 참조). -/
def «82누108-1» : Facts := { date := 19830628, category := some .personalService, inScope := some true }

/-- 82누312-1 (선고 19830628). 시행령 제35조 제1호 (타)목의 용역은 개인이 독립된 자격으로 공급하는, 기계시설 등 물적 용역과 관계없는 순수한 노동용역이다. 원고가 1977년부터 1980년까지 자기 계산·책임으로 양수시설을 갖추고 기술과 인력을 동원해 농업용수를 공급한 것은 순수한 노동용역이 아니므로, 이를 면세 용역으로 본 원심을 법리오해로 파기환송했다. -/
def «82누312-1» : Facts := { date := 19830628, category := some .personalService, inScope := some false }

/-- 82누139-1 (선고 19830726). 원고는 한국지사 경영자가 대여한 활동장비와 견본책자를 사용해 자기 경비로 기지촌을 돌며 구입주문서를 받아오고, 교역사가 송금한 계약금액의 17~23% 중 3~6%를 공제한 나머지를 지급받았다. 이는 일의 성과에 따라 일시적 대가를 받는 자유직업이므로 면세대상이라는 원심을 지지했다(개인영업세 부과처분 사건). -/
def «82누139-1» : Facts := { date := 19830726, category := some .personalService, inScope := some true }

/-- 82누111-1 (선고 19830823). 허리우드 다이아먼드교역사 한국지사와 업무계약을 맺고 주한미군 등에게 장신구 매수를 권유해 주문성과에 상응한 수당을 받은 원고는 자유직업에 종사한 것이므로, 그 수입은 발생 당시 시행되던 구 영업세법 시행령 제2조 제3호 (아), 부가가치세법 제12조 제1항 제13호, 시행령(1976. 12. 31. 대통령령 제8409호) 제35조 등의 면세대상이라는 원심을 -/
def «82누111-1» : Facts := { date := 19830823, category := some .personalService, inScope := some true }

/-- 82누310-1 (선고 19830823). 세척·분쇄·삶기·여과·압착을 거친 앙금 원료는 원생산물의 본래 성질이 변경된 것이어서 시행령 제28조 제1항의 미가공식료품이 아니고, 시행규칙 별표 1 분류표상 두분 또는 전분으로 볼 근거도 없다는 원심을 지지했다. -/
def «82누310-1» : Facts := { date := 19830823, category := some .food, inScope := some false }

/-- 83누297-1 (선고 19831227). 원고가 면세사업인 묘지임대업과 별도로 묘지관리업을 경영하며 그 대가(관리비)를 받아 왔으므로, 묘지관리업은 묘지임대업의 부수용역이 아니어서 면세되지 않는다는 원심을 지지하고 부수공급 법리오해 주장을 배척했다. -/
def «83누297-1» : Facts := { date := 19831227, category := some .other, inScope := some false, incidental := some false, separate := some true }

/-- 83누590-1 (선고 19831227). 시행령 제38조 제5호는 정부업무 대행단체로 인삼경작조합과 그 연합회만 열거하는데, 원고는 인삼사업법 제19조 제3항에 의한 제조업자 동업자조합으로서 이와 별개 단체이다. 검사업무가 정부업무 성질을 띠거나 연합회의 검사업무와 동일하더라도 면세 대상이 아니며 달리 보는 것은 금지된 유추해석이라는 원심을 지지했다. -/
def «83누590-1» : Facts := { date := 19831227, category := some .public, inScope := some false }

/-- 84누100-1 (선고 19840626). 원고는 농수산부장관 허가로 설립된 특수공법인으로, 예산 수립·집행이 정부 승인하에 이루어지고 정부 보조금 등을 재원으로 이익 없이 국가가 정한 실비기준으로 사업을 수행하며 1981년 상·하반기에 실비 상당 수수료를 받았다. 이는 공익단체가 고유 목적사업을 위해 실비로 공급한 용역으로서 제12조 제1항 제16호, 구 시행령 제37조에 따라 면세라는 원심을 지 -/
def «84누100-1» : Facts := { date := 19811231, category := some .public, inScope := some true, licensed := some true }

/-- 84누478-1 (선고 19850226). 원고가 국내무역업자에게 납품하면서 한 포장은 운반을 위한 것이고, 구입 회사들이 수입국에서 소분해 완전포장 후 소비자에게 판매하므로, 원생산물 성질이 변하지 않는 1차 가공에 불과하여 면세라는 원심을 지지했다. 면세범위 확장해석이라는 피고 주장을 배척했다. -/
def «84누478-1» : Facts := { date := 19850226, category := some .food, inScope := some true }

/-- 83누399-2 (선고 19850409). 사단법인은 농수산부장관 허가로 설립되어 환지업무 정부업무 대행자로 지정받고, 정부 직접·간접 보조금을 재원으로 이익 없이 실비로 환지사업을 수행하며 예산이 정부 승인하에 집행되었으므로, 그 환지용역은 공익단체가 고유 목적사업을 위해 실비로 공급한 용역으로서 제12조 제1항 제16호, 구 시행령 제37조에 따라 면세라는 원심을 지지했다. -/
def «83누399-2» : Facts := { date := 19780424, category := some .public, inScope := some true, licensed := some true }

/-- 84누391-1 (선고 19850910). 원고는 5~8명의 강사를 채용해 수강생에게 하루 2시간씩 6개월간 유연성 운동·에어로빅댄싱 등의 이론과 실습을 교습하므로 주된 사업은 교육용역이다. 개정 사설강습소법(1981. 4. 13. 법률 제3433호) 제3조의2 제2호상 체육 강습소는 등록만으로 설립 가능하므로 1981. 11. 18. 등록을 마친 원고의 교육용역은 제12조 제1항 제5호, 시행령  -/
def «84누391-1» : Facts := { date := 19850910, category := some .education, inScope := some true, licensed := some true }

/-- 84누391-2 (선고 19850910). 30여 종의 운동기구와 샤워시설은 수강생들에게 미용체조 교육과 관련하여 부수적으로 이용하게 한 것이므로 주된 교육용역의 부수용역으로서 제12조 제3항에 따라 면세된다. 이를 독립된 시설이용 사업으로 본 원심을 배척했다. -/
def «84누391-2» : Facts := { date := 19850910, category := some .education, incidental := some true, separate := some false }

/-- 83누616-1 (선고 19851022). 제12조 제1항 제8호의 공중전화 용역은 체신부가 이용자에게 직접 공급하는 사용(통화)용역만을 뜻하고, 그 전단계에서 체신부가 제3자로부터 공급받는 관리용역은 포함되지 않는다. 관리용역은 통화용역과 내용과 공급주체가 달라 시행령 제3조의 어느 부수용역에도 해당하지 않는다. 관리용역도 면세이거나 부수용역이라고 본 원심을 파기환송했다(1980년 제1기~1981 -/
def «83누616-1» : Facts := { date := 19811231, category := some .other, inScope := some false, incidental := some false, separate := some true }

/-- 83누172-1 (선고 19851112). 도서는 재화로 공급하는 경우에만 면세되고 인쇄제책 노무 제공은 과세되나, 인쇄·제책하여 판매하는 출판은 출판업 사업자등록 유무와 관계없이 면세된다. 대동보편찬위원회는 형식적 존재이고 위원장인 원고 개인이 대동보를 편집·인쇄·제책해 문중에 판매했으므로 1980년 제2기 매출 375,644,620원은 도서 공급가액으로 면세라고 보아, 원고가 인쇄·제책만 했다고 -/
def «83누172-1» : Facts := { date := 19801231, category := some .culture, inScope := some true, separate := some false }

/-- 84누614-1 (선고 19851112). 면세 '공중전화'는 이용자가 요금을 지급하고 공급받는 통화용역 자체를 의미하고, 원고의 전화기·통화실 설치·유지·보수·순회점검·집금 등 관리용역은 체신관서가 최종소비자로서 공급받는 용역이며 그 대가는 통화용역 원가에 계상될 필요경비이므로 공중전화 용역에 포함되지 않는다. 내용과 공급주체가 달라 시행령 제3조의 부수용역에도 해당하지 않는다. 면세라고 본 원심 -/
def «84누614-1» : Facts := { date := 19851112, category := some .other, inScope := some false, incidental := some false, separate := some true }

/-- 85누757-3 (선고 19860923). 면세 공중전화 용역은 체신부가 이용자에게 직접 공급하는 사용용역만을 뜻하고, 체신부가 전단계에서 제3자로부터 공급받는 관리용역은 포함되지 않으며 제12조 제3항의 부수용역에도 해당하지 않아 과세대상이라고 하여, 면세를 전제로 한 원고 주장을 배척했다(83누616 참조). -/
def «85누757-3» : Facts := { date := 19860923, category := some .other, inScope := some false, incidental := some false, separate := some true }

/-- 86누707-1 (선고 19870224). 원고(축산업협동조합중앙회)는 배합사료 제조판매에 부수하여 신용사업을 겸하면서, 외상판매대금이 어음 지급기일에 지급되지 않으면 이를 대여한 것으로 하여 연 13.5%의 이자를 받기로 약정하고 이자를 받았다. 이는 준소비대차에 기한 이자로서 제12조 제1항 제10호에 의해 면세되므로, 이를 재화 공급가액에 합산한 처분(1984년 제1기~1985년 제1기)이 위 -/
def «86누707-1» : Facts := { date := 19850630, category := some .finance, inScope := some true, separate := some true }

/-- 85누998-1 (선고 19870818). 미국 텍사스주법에 따라 설립된 연구소가 검사계획 검토, 초음파탐상 시험편 제작, 원자로 배관·용기 결함 검사 판정, 최종보고서 검토 등을 제공한 것은 고도의 과학기술을 응용하여 시설물을 검사하는 기술용역육성법상 기술용역으로서 제12조 제1항 제13호, 시행령 제35조 제2호 (다)목, 시행규칙 제11조의3에 따라 과세대상이 아니므로 대리납부 처분이 위법하다 -/
def «85누998-1» : Facts := { date := 19840220, category := some .personalService, inScope := some true }

/-- 87누617-1 (선고 19870929). 원고는 광고대행업자로 사업자등록을 하고 주식회사 국전에 광고를 모집하고 광고료를 수금·납부해 주는 일을 하며 실적에 따른 약정비율의 수수료를 그때그때 받아 왔다. 이는 일의 성과에 따라 일시적으로 수당 또는 유사한 대가를 받는 용역으로서 면세라는 원심을 지지했다(82누103 참조). -/
def «87누617-1» : Facts := { date := 19870929, category := some .personalService, inScope := some true }

/-- 87누307-1 (선고 19871208). 원고는 광고모집업자로 사업자등록을 하고 주식회사 국전에 광고를 모집하며 광고료를 수금·납부하고 실적에 따른 광고유치 수수료를 그때그때 받아 왔다. 이는 일의 성과에 따라 일시적으로 수당 또는 유사한 대가를 받는 용역으로서 면세라는 원심을 지지했다. -/
def «87누307-1» : Facts := { date := 19871208, category := some .personalService, inScope := some true }

/-- 87누416-1 (선고 19880322). 원고가 주식회사 국전에 광고를 모집해 주거나 광고료를 수금·납부해 주고 실적에 따른 약정비율의 수수료를 그때그때 받아 온 것은 일의 성과에 따라 일시적으로 수당 또는 유사한 대가를 받는 용역으로서 면세라는 원심을 지지했다(87누617 참조). -/
def «87누416-1» : Facts := { date := 19880322, category := some .personalService, inScope := some true }

/-- 89누4123-1 (선고 19891212). 외국법인들이 각 해당국가 법률로 설립된 기술분야 법인이고 원고가 과학기술처장관 승인을 얻어 기술용역을 제공받았다면 기술사업 또는 유사한 업을 영위하는 자의 인적용역으로서 면세다. 개정 전 시행규칙 제11조의3은 기술사 및 그 단체를 예시한 것일 뿐 다른 자를 배제하지 않으므로 유사한 외국단체도 포함되며, 이는 개정 규칙의 소급적용이 아닌 합리적 해석이라는  -/
def «89누4123-1» : Facts := { date := 19891212, category := some .personalService, inScope := some true, licensed := some true }

/-- 89누4123-2 (선고 19891212). 외국인 정윤이 원고와 고용관계가 없다면 그 용역은 시행령 제35조 제1호 (차)목의 고용관계 없는 자가 다수인에게 강연을 하고 강연료·강사료 등을 받는 인적용역에 해당한다는 원심을 지지했다. -/
def «89누4123-2» : Facts := { date := 19891212, category := some .personalService, inScope := some true }

/-- 89누1612-1 (선고 19900125). 시시력표·색각검사표는 원고의 다년간 연구에 따른 학문적 성과를 기초로 하고 도서의 일반적 형식을 갖추었으며 출판사및인쇄소의등록에관한법률과 저작권법상 규제와 보장을 받으므로 제12조 제1항 제7호의 도서에 해당하고, 약사법상 의료용구 기능을 가졌다고 도서가 아니라 할 수 없다는 원심을 지지했다. -/
def «89누1612-1» : Facts := { date := 19900125, category := some .culture, inScope := some true }

/-- 89누7863-1 (선고 19900410). 원고가 1986년과 1987년 김포 등 비행장에 여객청사 등을 신축해 기부채납하고 관리청이 매년 기부재산가액 5% 상당 사용료를 그 합계가 기부재산가액에 달할 때까지 면제하는 사용수익허가를 하였다. 기부와 무상사용수익권 취득은 경제적 대가관계에 있고, 일부분만 사용허가를 받았더라도 재화 전체 공급의 대가이므로 유상공급으로서 제12조 제1항 제18호의 면세  -/
def «89누7863-1» : Facts := { date := 19900410, category := some .public, inScope := some false }

/-- 89누3496-1 (선고 19900413). 원심은 소유권이 도시계획법 제83조에 따라 마산시에 원시귀속되어 재화의 공급이 아니고, 재화의 공급이라도 지자체에 대한 무상공급으로 면세라고 보아 처분을 취소하였다. 대법원은 원시귀속이라도 건설자재를 부담한 건설용역의 공급에 해당하고 기부채납과 무상사용권 취득은 경제적 대가관계에 있어 과세대상이라며 원심을 파기환송하였다(대법원 법리 방향은 과세). -/
def «89누3496-1» : Facts := { date := 19870528, category := some .public, inScope := some false }

/-- 89누596-1 (선고 19900427). 원심은 기부채납을 건설용역의 공급으로 보고 무상사용허가와 경제적 대가관계가 있어 과세처분이 적법하다고 판단하였다. 대법원은 무상사용이 별개 법령·처분으로 허가되고 취소될 수 있다는 사정만으로 대가관계를 부정할 수 없다며 원심을 지지하였다. -/
def «89누596-1» : Facts := { date := 19831229, category := some .public, inScope := some false }

/-- 89누5201-1 (선고 19900608). 원심은 시행령 제35조 제2호가 면세대상을 내국인·내국법인으로 한정하지 않고, 개정 전 시행규칙 제11조의3은 예시규정에 불과하므로 원고의 기술용역이 같은 호 다목의 기술용역에 해당하는 한 과세대상이 아니라고 보아 처분을 위법하다고 하였다. 대법원은 이를 정당하다고 지지하였다. 용역 제공은 1982.12.1.부터 계속된 것으로 특정 공급일은 없다. -/
def «89누5201-1» : Facts := { date := 19900608, category := some .personalService, inScope := some true }

/-- 90누6842-1 (선고 19901221). 원심은 재화의 공급으로 보아 과세처분을 적법하다고 판단하였다. 대법원은 용역의 공급에 해당하고 무상사용권 취득과 경제적 대가관계가 있어 지자체에 대한 무상공급 면세에 해당하지 않는다며 결론을 지지하였다. -/
def «90누6842-1» : Facts := { date := 19871019, category := some .public, inScope := some false }

/-- 90누6972-1 (선고 19910312). 원고는 지자체 무상공급 면세를 이유로 환급을 구하는 수정신고를 하였으나 거부되었다. 원심은 재화의 공급으로 보아 거부처분을 적법하다고 하였고, 대법원은 원시귀속된 공공시설이므로 용역의 공급이라는 점에서 원심 이유는 잘못이나 결론에 영향이 없으며 면세 대상이 아니라고 하였다. 기부채납은 1989.3.(일자 불명)이다. -/
def «90누6972-1» : Facts := { date := 19910312, category := some .public, inScope := some false }

/-- 90누7227-1 (선고 19910312). 원심은 원시귀속이라도 원고 비용으로 축조·기부한 이상 건설용역의 공급이고, 무상사용권과 경제적 대가관계가 있으며 도로점용허가라는 별도 처분에 수반된다고 대가성이 부정되지 않아 면세 대상이 아니라고 하였다. 대법원은 이를 정당하다고 지지하였다. -/
def «90누7227-1» : Facts := { date := 19850824, category := some .public, inScope := some false }

/-- 90누7357-1 (선고 19910322). 원심은 보수공사 시행·공급을 과세대상 용역의 공급으로 보고, 재화의 공급으로 본 처분의 잘못은 취소사유가 아니며, 보수공사부분 기부채납과 도로점용료·시설사용료 면제는 경제적 대가관계에 있다고 판단하였다. 대법원은 법률상 무상귀속이나 선급금 성질 주장으로 달리 볼 수 없다며 원심을 지지하였다. -/
def «90누7357-1» : Facts := { date := 19850930, category := some .public, inScope := some false }

/-- 90누7272-2 (선고 19910426). 국가가 편의상 국유재산법 제9조의 재화 기부채납 절차를 밟았더라도 거래의 실질이 무상공급으로 바뀌지 않고, 축조·기부채납과 무상사용권 취득은 경제적·실질적 대가관계에 있다는 원심을 지지하였다. -/
def «90누7272-2» : Facts := { date := 19860130, category := some .public, inScope := some false }

/-- 90누7272-3 (선고 19910426). 항만시설 축조·기부채납을 용역의 공급으로 보는 이상 면세되는 토지의 공급으로 볼 수 없다는 원심 판단을 정당하다고 하였다. -/
def «90누7272-3» : Facts := { date := 19860130, category := some .land, inScope := some false, separate := some true }

/-- 90누9247-1 (선고 19910827). 원심은 시설물 설치를 무상사용권을 대가로 하는 용역의 공급으로 보아 지자체에 대한 무상공급이므로 면세라는 원고 주장 등을 배척하였고, 대법원은 이를 정당하다고 하여 원고 상고를 기각하였다. 준공은 1983.3.경(일자 불명), 무상사용은 1983.4.15.부터이다. -/
def «90누9247-1» : Facts := { date := 19910827, category := some .public, inScope := some false }

/-- 90누9247-3 (선고 19910827). 원심은 설계용역료에 부가가치세 포함 여부가 불명하다고 보았으나, 대법원은 그 설계용역이 면세용역이라는 법리를 간과한 것이라고 하여 파기하였다. 과세표준 산정 맥락에서 원고가 제공받은 설계용역의 면세성을 판단한 것이다. -/
def «90누9247-3» : Facts := { date := 19910827, category := some .personalService, inScope := some true }

/-- 91누2786-3 (선고 19911108). 원심은 대회 주관 등이 면세 문화행사에 해당하지 않는다고 배척하였으나, 대법원은 원고가 문화공보부장관 허가 아래 설립된 비영리 문화단체로서 바둑대회 개최·후원을 고유사업으로 하므로 대회 주관은 영리를 목적으로 하지 않는 문화행사라며 원심을 파기환송하였다. 급수인허(인적용역 주장)·특별대국실 이용의 면세 여부는 따로 판단하지 않았다. -/
def «91누2786-3» : Facts := { date := 19911108, category := some .culture, inScope := some true }

/-- 91누12707-1 (선고 19920724). 원심은 등기부상 용도가 공동주택이고 원고가 주거용으로 믿고 임대하였다는 이유로 면세 주택임대로 보아 처분을 취소하였다. 대법원은 임차인의 실제 사용 용도를 기준으로 상시주거용 여부를 판단해야 하고 임차인이 사업용으로 사용했다면 사업용 건물 임대라며 원심을 파기환송하였다(대법원 법리 방향은 과세). -/
def «91누12707-1» : Facts := { date := 19920724, category := some .housing, inScope := some false }

/-- 93누12503-1 (선고 19931210). 원심은 가설역사 기부채납도 철도용지 점용권 부여와 대가관계에 있어 과세거래이고 국가에 대한 무상공급 면세에 해당하지 않는다고 하였다. 대법원은 일반요율 점용료를 납부하더라도 점용권의 경제적 가치를 파악하여 기부채납한 것이고, 가설역사 공사비를 민자역사 공사비에 계상했거나 가설역사가 철거되었다 하여 달리 볼 것이 아니라며 원심을 지지하였다. 기부채납일은 판결 -/
def «93누12503-1» : Facts := { date := 19931210, category := some .public, inScope := some false }

/-- 93누17744-1 (선고 19931224). 원심은 테이프에 부수하여 해설도서를 공급한 것이지 면세대상인 '도서에 부수하여 음반 또는 녹음테이프를 첨부한 도서의 공급'이 아니라고 보아 면세주장을 배척하였고, 대법원은 이를 지지하였다. 주된 재화 판단에서 구성재화의 가격을 참작한 것도 정당하며, 모든 음반·테이프가 항상 도서의 부수공급이라는 주장은 독자적 주장이라 하였다. -/
def «93누17744-1» : Facts := { date := 19931224, category := some .culture, inScope := some false, incidental := some false }

/-- 93누22258-1 (선고 19941025). 원심은 테이프에 부수하여 해설도서를 공급한 것이지 면세대상인 '도서에 부수하여 음반 또는 녹음테이프를 첨부한 도서의 공급'이 아니라고 보아 면세주장을 배척하였고, 대법원은 이를 지지하였다. 주된 재화 판단에서 구성재화의 가격을 참작한 것도 정당하며, 모든 음반·테이프가 항상 도서의 부수공급이라는 주장은 독자적 주장이라 하였다. -/
def «93누22258-1» : Facts := { date := 19941025, category := some .culture, inScope := some false, incidental := some false }

/-- 94누11750-1 (선고 19950203). 원심은 음반에 부수하여 해설도서 등을 판매한 것이지 면세대상 도서의 공급이 아니라고 보았고, 해설서 등은 주된 거래재화인 음반 공급에 부수하여 그에 포함된다고 판단하였다. 대법원은 이를 정당하다고 지지하였다. -/
def «94누11750-1» : Facts := { date := 19950203, category := some .culture, inScope := some false, incidental := some false }

/-- 94누13381-1 (선고 19950214). 원심은 김치 가공용역이 면세재화인 김치에 흡수되고 형평·입법취지에 비추어 면세대상이라며 처분을 취소하였다. 대법원은 면세 규정은 제한적 열거이고 김치 가공용역을 면세로 하는 규정이 없으며, 면세재화에 부수하여 동시에 공급되는 경우가 아니라 별도로 공급되는 용역이므로 면세로 해석할 수 없다며 원심을 파기환송하였다(대법원 법리 방향은 과세). 공급기간은 199 -/
def «94누13381-1» : Facts := { date := 19950214, category := some .food, inScope := some false, incidental := some false, separate := some true }

/-- 95누7376-1 (선고 19950929). 원심은 제35조 제2호 다목은 법률상 요구되는 자격·기능을 적법하게 취득한 자(또는 그들이 설립한 단체)가 그 자격에 기해 전문 인적용역을 독립된 사업으로 공급하는 경우에 한하므로 무자격으로 공급한 토목설계용역은 면세대상이 아니라고 판단하였다. 대법원은 이를 정당하다고 지지하였다. -/
def «95누7376-1» : Facts := { date := 19950929, category := some .personalService, inScope := some false, licensed := some false }

/-- 95누9815-1 (선고 19951012). 원심은 자격 없이 건축설계업무 일부를 하도급받아 수행한 것에 불과하여 제35조 제2호 다목의 면세 인적용역이 아니라고 하였다. 대법원은 '독립된 용역이 아니다'라는 표현은 부적절하나 면세 설계용역이 아니라 자격 없이 제공한 일종의 보조용역이라는 취지로서 정당하고, 같은 이유로 제1호 다목에도 해당하지 않는다고 하였다(제1호 다목 주장은 상고심의 새로운 주장 -/
def «95누9815-1» : Facts := { date := 19951012, category := some .personalService, inScope := some false, licensed := some false }

/-- 95누9877-1 (선고 19951013). 원심은 법률상 자격이 있어야 한다는 특별한 사정이 없는 이상 다른 사업에 부수되거나 타인에 종속되지 않은 기계설계용역은 자격이 없어도 제35조 제1호 다목의 기술용역 등에 해당하여 면세라고 판단하였고, 대법원은 이를 정당하다고 지지하였다. 원고는 자격이 없었으나 해당 용역에 법률상 자격 요건이 요구되지 않아 면세가 인정되었다. -/
def «95누9877-1» : Facts := { date := 19951013, category := some .personalService, inScope := some true, licensed := some false }

/-- 95누15575-1 (선고 19960126). 원심은 원고가 설계 자격 없이 전문기술업체로부터 하도급을 받아 금형설계용역을 제공하였으므로 제35조 제2호 다목의 면세 인적용역에 해당하지 않는다고 판단하였고, 대법원은 관계 법령과 면세제도 취지에 비추어 옳다고 하였다. -/
def «95누15575-1» : Facts := { date := 19960126, category := some .personalService, inScope := some false, licensed := some false }

/-- 95누14428-2 (선고 19960614). 공익단체는 사회일반의 복리증진을 고유의 직접목적으로 하는 단체를 말하고, 음악저작권자의 권익 보호를 위해 신탁관리를 목적으로 설립된 협회는 이에 해당하지 않으며, 주무부장관 승인 요율에 따른 실비정산 방식이라도 달리 볼 수 없다는 원심을 지지하였다. -/
def «95누14428-2» : Facts := { date := 19960614, category := some .public, inScope := some false }

/-- 95누17793-1 (선고 19960823). 원심은 용역을 제35조 제2호 다목의 인적용역으로 단정하고 원고에게 자격이 없으므로 면세가 아니라고 하였다. 대법원은 제2호 다목은 자격을 요하나 제1호 다목 설계용역은 특별한 사정이 없는 한 자격을 요하지 않으므로, 원고 주장대로 제1호 다목 용역에 해당하는지 심리하지 않은 것은 심리미진·판단유탈이라며 파기환송하였다. -/
def «95누17793-1» : Facts := { date := 19960823, category := some .personalService, licensed := some false }

/-- 95누1071-4 (선고 19961122). 법인의 인적용역은 독립된 사업(과세사업에 필수적으로 부수되지 아니하는 용역의 독립 공급 포함)으로 공급하는 경우에만 면세되는데, 원고가 플랜트공급계약에 따라 기자재를 공급하면서 기술감독 등을 함께 공급한 것은 독립 사업으로서 과세사업에 부수되지 않는 용역을 공급한 경우가 아니므로 제35조 각 호 요건을 더 볼 필요 없이 면세가 아니라는 원심을 지지하였다.  -/
def «95누1071-4» : Facts := { date := 19961122, category := some .personalService, inScope := some false, incidental := some false }

/-- 96누17769-2 (선고 19970826). 원심은 원고가 1964.7.6. 보사부장관 허가로 설립된 비영리사단법인으로 1992.7.20. 작업환경측정기관 지정을 받아 인건비·감가상각비·관리비를 고려한 수수료로 용역을 공급한 것은 공익단체가 고유 사업목적으로 실비로 공급하는 용역이어서 면세라고 판단하였고, 대법원은 이를 정당하다고 하여 피고 상고를 기각하였다. 과세처분은 1992년부터 1994년까지  -/
def «96누17769-2» : Facts := { date := 19970826, category := some .public, inScope := some true }

/-- 96누3463-1 (선고 19971010). 원심은 원고가 협찬품 전달을 매개할 뿐이고 대가성 있는 유상 광고방송이라고 단정하기 부족하다며 처분을 취소하였다. 대법원은 협찬품 고지방송에 광고효과가 있고 협찬업체가 그 반대급부로 협찬품을 제공하며 원고가 제작비 절감·전용 가능 등 이익을 얻으므로 실질적·경제적 대가관계가 있는 유상 광고용역이고, 방송법상 광고방송에 해당하지 않아도 부가가치세법상 실질에  -/
def «96누3463-1» : Facts := { date := 19921231, category := some .culture, inScope := some false }

theorem «80누597-1_ok» : calibrated «80누597-1» = exempt := by decide
theorem «82누400-1_ok» : calibrated «82누400-1» = exempt := by decide
theorem «82누103-1_ok» : calibrated «82누103-1» = exempt := by decide
theorem «82누108-1_ok» : calibrated «82누108-1» = exempt := by decide
theorem «82누312-1_ok» : calibrated «82누312-1» = taxable := by decide
theorem «82누139-1_ok» : calibrated «82누139-1» = exempt := by decide
theorem «82누111-1_ok» : calibrated «82누111-1» = exempt := by decide
theorem «82누310-1_ok» : calibrated «82누310-1» = taxable := by decide
theorem «83누297-1_ok» : calibrated «83누297-1» = taxable := by decide
theorem «83누590-1_ok» : calibrated «83누590-1» = taxable := by decide
theorem «84누100-1_ok» : calibrated «84누100-1» = exempt := by decide
theorem «84누478-1_ok» : calibrated «84누478-1» = exempt := by decide
theorem «83누399-2_ok» : calibrated «83누399-2» = exempt := by decide
theorem «84누391-1_ok» : calibrated «84누391-1» = exempt := by decide
theorem «84누391-2_ok» : calibrated «84누391-2» = exempt := by decide
theorem «83누616-1_ok» : calibrated «83누616-1» = taxable := by decide
theorem «83누172-1_ok» : calibrated «83누172-1» = exempt := by decide
theorem «84누614-1_ok» : calibrated «84누614-1» = taxable := by decide
theorem «85누757-3_ok» : calibrated «85누757-3» = taxable := by decide
theorem «86누707-1_fail» : calibrated «86누707-1» ≠ exempt := by decide
theorem «85누998-1_ok» : calibrated «85누998-1» = exempt := by decide
theorem «87누617-1_ok» : calibrated «87누617-1» = exempt := by decide
theorem «87누307-1_ok» : calibrated «87누307-1» = exempt := by decide
theorem «87누416-1_ok» : calibrated «87누416-1» = exempt := by decide
theorem «89누4123-1_ok» : calibrated «89누4123-1» = exempt := by decide
theorem «89누4123-2_ok» : calibrated «89누4123-2» = exempt := by decide
theorem «89누1612-1_ok» : calibrated «89누1612-1» = exempt := by decide
theorem «89누7863-1_ok» : calibrated «89누7863-1» = taxable := by decide
theorem «89누3496-1_ok» : calibrated «89누3496-1» = taxable := by decide
theorem «89누596-1_ok» : calibrated «89누596-1» = taxable := by decide
theorem «89누5201-1_ok» : calibrated «89누5201-1» = exempt := by decide
theorem «90누6842-1_ok» : calibrated «90누6842-1» = taxable := by decide
theorem «90누6972-1_ok» : calibrated «90누6972-1» = taxable := by decide
theorem «90누7227-1_ok» : calibrated «90누7227-1» = taxable := by decide
theorem «90누7357-1_ok» : calibrated «90누7357-1» = taxable := by decide
theorem «90누7272-2_ok» : calibrated «90누7272-2» = taxable := by decide
theorem «90누7272-3_ok» : calibrated «90누7272-3» = taxable := by decide
theorem «90누9247-1_ok» : calibrated «90누9247-1» = taxable := by decide
theorem «90누9247-3_ok» : calibrated «90누9247-3» = exempt := by decide
theorem «91누2786-3_ok» : calibrated «91누2786-3» = exempt := by decide
theorem «91누12707-1_ok» : calibrated «91누12707-1» = taxable := by decide
theorem «93누12503-1_ok» : calibrated «93누12503-1» = taxable := by decide
theorem «93누17744-1_ok» : calibrated «93누17744-1» = taxable := by decide
theorem «93누22258-1_ok» : calibrated «93누22258-1» = taxable := by decide
theorem «94누11750-1_ok» : calibrated «94누11750-1» = taxable := by decide
theorem «94누13381-1_ok» : calibrated «94누13381-1» = taxable := by decide
theorem «95누7376-1_ok» : calibrated «95누7376-1» = taxable := by decide
theorem «95누9815-1_ok» : calibrated «95누9815-1» = taxable := by decide
theorem «95누9877-1_fail» : calibrated «95누9877-1» ≠ exempt := by decide
theorem «95누15575-1_ok» : calibrated «95누15575-1» = taxable := by decide
theorem «95누14428-2_ok» : calibrated «95누14428-2» = taxable := by decide
theorem «95누17793-1_fail» : calibrated «95누17793-1» ≠ undetermined := by decide
theorem «95누1071-4_ok» : calibrated «95누1071-4» = taxable := by decide
theorem «96누17769-2_ok» : calibrated «96누17769-2» = exempt := by decide
theorem «96누3463-1_ok» : calibrated «96누3463-1» = taxable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «80누597-1_literal» : literal «80누597-1» = exempt := by decide
theorem «82누400-1_literal» : literal «82누400-1» = exempt := by decide
theorem «82누103-1_literal» : literal «82누103-1» = exempt := by decide
theorem «82누108-1_literal» : literal «82누108-1» = exempt := by decide
theorem «82누312-1_literal» : literal «82누312-1» = taxable := by decide
theorem «82누139-1_literal» : literal «82누139-1» = exempt := by decide
theorem «82누111-1_literal» : literal «82누111-1» = exempt := by decide
theorem «82누310-1_literal» : literal «82누310-1» = taxable := by decide
theorem «83누297-1_literal» : literal «83누297-1» = taxable := by decide
theorem «83누590-1_literal» : literal «83누590-1» = taxable := by decide
theorem «84누100-1_literal» : literal «84누100-1» = exempt := by decide
theorem «84누478-1_literal» : literal «84누478-1» = exempt := by decide
theorem «83누399-2_literal» : literal «83누399-2» = exempt := by decide
theorem «84누391-1_literal» : literal «84누391-1» = exempt := by decide
theorem «84누391-2_literal» : literal «84누391-2» = exempt := by decide
theorem «83누616-1_literal» : literal «83누616-1» = taxable := by decide
theorem «83누172-1_literal» : literal «83누172-1» = exempt := by decide
theorem «84누614-1_literal» : literal «84누614-1» = taxable := by decide
theorem «85누757-3_literal» : literal «85누757-3» = taxable := by decide
theorem «86누707-1_literal_fails» : literal «86누707-1» ≠ exempt := by decide
theorem «85누998-1_literal» : literal «85누998-1» = exempt := by decide
theorem «87누617-1_literal» : literal «87누617-1» = exempt := by decide
theorem «87누307-1_literal» : literal «87누307-1» = exempt := by decide
theorem «87누416-1_literal» : literal «87누416-1» = exempt := by decide
theorem «89누4123-1_literal» : literal «89누4123-1» = exempt := by decide
theorem «89누4123-2_literal» : literal «89누4123-2» = exempt := by decide
theorem «89누1612-1_literal» : literal «89누1612-1» = exempt := by decide
theorem «89누7863-1_literal» : literal «89누7863-1» = taxable := by decide
theorem «89누3496-1_literal» : literal «89누3496-1» = taxable := by decide
theorem «89누596-1_literal» : literal «89누596-1» = taxable := by decide
theorem «89누5201-1_literal» : literal «89누5201-1» = exempt := by decide
theorem «90누6842-1_literal» : literal «90누6842-1» = taxable := by decide
theorem «90누6972-1_literal» : literal «90누6972-1» = taxable := by decide
theorem «90누7227-1_literal» : literal «90누7227-1» = taxable := by decide
theorem «90누7357-1_literal» : literal «90누7357-1» = taxable := by decide
theorem «90누7272-2_literal» : literal «90누7272-2» = taxable := by decide
theorem «90누7272-3_literal» : literal «90누7272-3» = taxable := by decide
theorem «90누9247-1_literal» : literal «90누9247-1» = taxable := by decide
theorem «90누9247-3_literal» : literal «90누9247-3» = exempt := by decide
theorem «91누2786-3_literal» : literal «91누2786-3» = exempt := by decide
theorem «91누12707-1_literal» : literal «91누12707-1» = taxable := by decide
theorem «93누12503-1_literal» : literal «93누12503-1» = taxable := by decide
theorem «93누17744-1_literal» : literal «93누17744-1» = taxable := by decide
theorem «93누22258-1_literal» : literal «93누22258-1» = taxable := by decide
theorem «94누11750-1_literal» : literal «94누11750-1» = taxable := by decide
theorem «94누13381-1_literal» : literal «94누13381-1» = taxable := by decide
theorem «95누7376-1_literal» : literal «95누7376-1» = taxable := by decide
theorem «95누9815-1_literal» : literal «95누9815-1» = taxable := by decide
theorem «95누9877-1_literal_fails» : literal «95누9877-1» ≠ exempt := by decide
theorem «95누15575-1_literal» : literal «95누15575-1» = taxable := by decide
theorem «95누14428-2_literal» : literal «95누14428-2» = taxable := by decide
theorem «95누17793-1_literal_fails» : literal «95누17793-1» ≠ undetermined := by decide
theorem «95누1071-4_literal» : literal «95누1071-4» = taxable := by decide
theorem «96누17769-2_literal» : literal «96누17769-2» = exempt := by decide
theorem «96누3463-1_literal» : literal «96누3463-1» = taxable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("80누597-1", «80누597-1», exempt),
  ("82누400-1", «82누400-1», exempt),
  ("82누103-1", «82누103-1», exempt),
  ("82누108-1", «82누108-1», exempt),
  ("82누312-1", «82누312-1», taxable),
  ("82누139-1", «82누139-1», exempt),
  ("82누111-1", «82누111-1», exempt),
  ("82누310-1", «82누310-1», taxable),
  ("83누297-1", «83누297-1», taxable),
  ("83누590-1", «83누590-1», taxable),
  ("84누100-1", «84누100-1», exempt),
  ("84누478-1", «84누478-1», exempt),
  ("83누399-2", «83누399-2», exempt),
  ("84누391-1", «84누391-1», exempt),
  ("84누391-2", «84누391-2», exempt),
  ("83누616-1", «83누616-1», taxable),
  ("83누172-1", «83누172-1», exempt),
  ("84누614-1", «84누614-1», taxable),
  ("85누757-3", «85누757-3», taxable),
  ("86누707-1", «86누707-1», exempt),
  ("85누998-1", «85누998-1», exempt),
  ("87누617-1", «87누617-1», exempt),
  ("87누307-1", «87누307-1», exempt),
  ("87누416-1", «87누416-1», exempt),
  ("89누4123-1", «89누4123-1», exempt),
  ("89누4123-2", «89누4123-2», exempt),
  ("89누1612-1", «89누1612-1», exempt),
  ("89누7863-1", «89누7863-1», taxable),
  ("89누3496-1", «89누3496-1», taxable),
  ("89누596-1", «89누596-1», taxable),
  ("89누5201-1", «89누5201-1», exempt),
  ("90누6842-1", «90누6842-1», taxable),
  ("90누6972-1", «90누6972-1», taxable),
  ("90누7227-1", «90누7227-1», taxable),
  ("90누7357-1", «90누7357-1», taxable),
  ("90누7272-2", «90누7272-2», taxable),
  ("90누7272-3", «90누7272-3», taxable),
  ("90누9247-1", «90누9247-1», taxable),
  ("90누9247-3", «90누9247-3», exempt),
  ("91누2786-3", «91누2786-3», exempt),
  ("91누12707-1", «91누12707-1», taxable),
  ("93누12503-1", «93누12503-1», taxable),
  ("93누17744-1", «93누17744-1», taxable),
  ("93누22258-1", «93누22258-1», taxable),
  ("94누11750-1", «94누11750-1», taxable),
  ("94누13381-1", «94누13381-1», taxable),
  ("95누7376-1", «95누7376-1», taxable),
  ("95누9815-1", «95누9815-1», taxable),
  ("95누9877-1", «95누9877-1», exempt),
  ("95누15575-1", «95누15575-1», taxable),
  ("95누14428-2", «95누14428-2», taxable),
  ("95누17793-1", «95누17793-1», undetermined),
  ("95누1071-4", «95누1071-4», taxable),
  ("96누17769-2", «96누17769-2», exempt),
  ("96누3463-1", «96누3463-1», taxable)
]

end VJK.VAT.Exempt.Holdout
