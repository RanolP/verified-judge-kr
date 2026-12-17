import VerifiedJudgeKr.VAT.Exempt

/-!
# 면세 보정용 판례 (2000~2014년 선고)

`scripts/vat26/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.Exempt.Calibration

open Verdict

/-- 98두2119-1 (선고 20000211). 원고 주장의 학력·경력자는 과세기간 종료일 당시 법령상 기술사 또는 그와 동급 이상의 자격이 인정되지 않아 (다)목의 자에 해당하지 않는다. 특급기술자 인정 규정은 과세기간 이후인 1997. 7. 21. 시행이라 적용되지 않는다. 원심 판단 지지. -/
def «98두2119-1» : Facts := { date := 19940630, category := some .personalService, licensed := some false }

/-- 98두2119-2 (선고 20000211). 이 사건 용역은 고도의 과학기술을 응용한 용역이라고 인정되지 않아 기술용역 또는 기술지도용역에 해당하지 않는다는 원심 판단을 지지했다. -/
def «98두2119-2» : Facts := { date := 19940630, category := some .personalService, inScope := some false }

/-- 98두2119-3 (선고 20000211). 상고심에서 처음 한 새로운 주장이라 적법한 상고이유가 아니고, 이 사건 용역은 학술·기술의 연구결과를 단순히 이용하는 것에 지나지 않아 학술연구용역 또는 기술연구용역에 해당하지 않는다. -/
def «98두2119-3» : Facts := { date := 19940630, category := some .personalService, inScope := some false }

/-- 98두9301-2 (선고 20000704). 원고는 공영주차장 관리운영, 불법 주·정차 차량 견인·관리를 통해 사회 일반의 복리증진을 고유의 직접목적으로 하는 단체이고, 이 사건 용역은 고유의 목적사업을 위하여 실비로 공급한 것이므로 법 제12조 제1항 제16호, 구 시행령 제37조 제1호의 면세 대상이다. 같은 취지의 원심 판단 지지. -/
def «98두9301-2» : Facts := { date := 19951231, category := some .public, inScope := some true }

/-- 98두2713-1 (선고 20000818). 이 사건 용역은 과세대상인 재화의 공급에 부수되는 업무지원에 불과하여, 기술사업 또는 프로그램개발용역을 독립된 사업으로 영위하면서 과세사업에 부수되지 아니하는 경우에 해당하지 않는다. 과세사업에 부수된 공급이라 면세되지 않는다는 원심 판단 지지. -/
def «98두2713-1» : Facts := { date := 20000818, category := some .personalService, inScope := some false, incidental := some true }

/-- 99두6460-1 (선고 20001128). 원고는 시행령 제30조 소정의 교육시설에 대한 정부의 허가·인가를 받은 적이 없다. 월회비는 주로 PC통신 교육의 대가이고 문제지 제공은 이에 부수한 재화 공급이므로, 전체적으로 교육서비스업 용역의 공급으로서 과세대상이라는 원심 판단을 지지했다. -/
def «99두6460-1» : Facts := { date := 20001128, category := some .education, licensed := some false, incidental := some true }

/-- 98두1192-1 (선고 20001226). 면세 대상 '보험업'은 보험의 본질적 요소가 포함된 본래 의미의 보험업만을 지칭한다. 그 관련업무인 조사업무를 주된 사업으로 하는 원고는 보험업을 하는 자가 아니고, 부수 업무를 제3자가 독립적으로 영위하는 경우라 제33조 제2항의 면세 대상도 아니다. 면세로 본 원심을 파기환송했다. -/
def «98두1192-1» : Facts := { date := 19941231, category := some .finance, inScope := some false, incidental := some false }

/-- 98두10158-2 (선고 20010119). 법 제12조 제2항 제5호는 외국으로부터 국가·지방자치단체 등에 기증되는 재화의 수입만 면제하므로, 외국에서 유상으로 구입하여 도착한 물품을 수입 전에 기증받아 수입한 것은 면제대상이 아니라는 원심 판단을 지지했다. -/
def «98두10158-2» : Facts := { date := 20010119, category := some .public, inScope := some false }

/-- 99두10810-1 (선고 20010209). 쌀겨는 농업에 의하여 생산된 식용에 공하지 아니하는 농산물이고, 벼에서 쌀·왕겨·쌀겨를 분리하는 정도의 가공은 본래의 성상이 변하지 아니하는 원시가공이므로 국내산 쌀겨의 공급은 면세된다. 이를 부정한 원심을 파기환송했다. -/
def «99두10810-1» : Facts := { date := 20010209, category := some .food, inScope := some true }

/-- 2000두7131-1 (선고 20010315). 법 제12조 제3항의 면세 부수재화 범위는 주된 면세 재화를 공급하면서 부수 재화를 공급하는 사업자 자신의 거래로 국한된다. 밀기울 공급은 곡물가공업체의 공급 단계에서만 면세이고 중간수집판매상의 전매 단계에서는 면세되지 않는다. 원심 판단 지지, 85누954 등 종전 판결은 저촉 범위에서 변경(전원합의체). -/
def «2000두7131-1» : Facts := { date := 20010315, category := some .food, incidental := some false }

/-- 99두10131-1 (선고 20011127). 각 용역은 빌딩전산화시스템 구축과 관련한 과세대상 재화의 공급에 부수되는 공급에 불과하여, 기술사업 또는 프로그램개발용역을 독립된 사업으로 영위하면서 과세사업에 부수되지 아니하는 용역을 공급하는 경우가 아니므로 면세되지 않는다는 원심 판단을 지지했다. -/
def «99두10131-1» : Facts := { date := 20011127, category := some .personalService, inScope := some false, incidental := some true }

/-- 2000두4330-1 (선고 20020517). 대실료를 받고 책상 등 가구가 비치된 방을 제공하여 숙박하게 하고 부수하여 식사 편의도 제공하는 고시원 영업은 전체로서 숙박업이고 도서관 입장 용역이 아니라는 원심 판단을 지지했다. -/
def «2000두4330-1» : Facts := { date := 20020517, category := some .culture, inScope := some false }

/-- 2001두9370-1 (선고 20020904). 환송판결 취지대로, 보험의 본질적 요소가 포함된 본래 의미의 보험업만 면세 대상이고 그 부수 업무를 제3자가 독립적으로 영위하는 보험조사용역은 시행령 제33조 제1항 제10호·제2항의 면세 대상이 아니라는 원심 판단을 지지했다. -/
def «2001두9370-1» : Facts := { date := 20020904, category := some .finance, inScope := some false, incidental := some false }

/-- 2001두4849-2 (선고 20021108). 부수 재화·용역 면세 범위는 주된 면세 공급을 하는 사업자 자신의 거래에 국한된다. 원고는 의료원과 독립하여 자신의 계산하에 상당한 대가를 받고 급식을 제공했고 식대 수입 대부분을 차지했으므로, 의료원의 용역과 별개의 독립된 공급이어서 의료보건용역에 필수적으로 부수되는 공급이 아니라는 원심 판단을 지지했다. -/
def «2001두4849-2» : Facts := { date := 20021108, category := some .medical, incidental := some false, separate := some true }

/-- 2001두9745-1 (선고 20030311). 계약 체결 경위, 계약서 기재, 위임관계 증빙 부재, 사용료 액수 차이 등에 비추어 번역출판계약은 원고와 일본 출판법인 사이에 체결되었고 사용료도 그 법인에 귀속되었으므로, 저작권 사용이 순수하게 저작권자 개인으로부터 제공된 인적용역이 아니다. 면세로 본 원심을 채증법칙 위배·법리오해로 파기환송했다. -/
def «2001두9745-1» : Facts := { date := 20030311, category := some .personalService, inScope := some false }

/-- 2001두10011-1 (선고 20030408). 면세 제외사유의 자동차운송겸용여객선은 카페리선 형태의 선박을 가리키고, 차량 탑재구역이 상시 개방되고 가까운 섬 주민의 육지 왕래 수단인 차도선형여객선은 이에 해당하지 않으므로 이 사건 여객운송용역은 면세된다. 1998. 12. 31. 개정 시행령 제31조 제3호는 이 법리를 확인한 것에 불과하다. 같은 취지의 원심 지지. -/
def «2001두10011-1» : Facts := { date := 20030408, category := some .other, inScope := some true }

/-- 2001두4795-1 (선고 20030530). 대법원은 이 용역이 면세되는 인적용역에 해당하지 않는다는 원심의 전제를 수긍했다(판시사항에도 명시). 면세 여부 자체에 대한 별도 상고이유 판단은 없고 비과세관행 판단의 전제로 다루어졌다. -/
def «2001두4795-1» : Facts := { date := 20030530, category := some .personalService, inScope := some false }

/-- 2002두10391-1 (선고 20040129). 복권판매 관련 사항에 재단의 협의·승인이 필요하고, 담보 제공이 없으며, 미판매복권 반품이 사실상 무제한 허용되어 판매책임을 지지 않는 점 등에 비추어 실질적으로 원고는 과세대상인 복권판매대행용역을 공급하고 액면가와 인수가액의 차액을 수수료로 받은 것이라는 원심 판단을 지지했다. -/
def «2002두10391-1» : Facts := { date := 20040129, category := some .other, inScope := some false }

/-- 2002두10384-1 (선고 20040213). 면세 대상 은행업에는 예금 수입·자금 대출·환업무 등 본래 의미의 은행업무와 그에 필수적으로 부수되는 업무만 포함되고, 복권판매대행용역은 그 성질상 이에 해당하지 않는다는 원심 판단을 지지했다. -/
def «2002두10384-1» : Facts := { date := 20040213, category := some .finance, inScope := some false, incidental := some false }

/-- 2002두12144-1 (선고 20040213). 기술금융이 판매업무를 주도하고, 원고는 계약서 문언과 달리 미판매복권을 반품하여 판매 위험을 전혀 부담하지 않았으며, 판매량에 비례한 대가는 대행수수료와 다르지 않고, 원고가 기술금융의 자회사로서 소매인 관리 등 업무도 수행한 점 등에 비추어 과세대상인 복권판매대행용역을 공급하고 매매차익 형식으로 수수료를 받은 것이라는 원심 판단을 지지했다. -/
def «2002두12144-1» : Facts := { date := 20040213, category := some .other, inScope := some false }

/-- 2003두13632-2 (선고 20050127). 국민주택기금 조성·관리 업무는 금융용역이므로 주택은행이 스스로 주체가 되어 주택복권을 발행했다면 면세대상이지만, 법 개정 후의 업무는 건교부장관을 위한 발행 대행에 불과하여 면세 금융용역에 포함되지 않는다는 원심 판단을 지지했다. -/
def «2003두13632-2» : Facts := { date := 20050127, category := some .finance, inScope := some false }

/-- 2003두13632-3 (선고 20050127). 발행 대행 업무는 위탁받은 복권발행업무 수행이라는 용역의 공급이지 복권이라는 재화의 공급이 아니므로 '복권의 공급'에 해당하지 않는다는 원심 판단을 지지했다. -/
def «2003두13632-3» : Facts := { date := 20050127, category := some .other, inScope := some false }

/-- 2007두23255-1 (선고 20080612). 원고가 민법 제32조에 따라 주무관청의 허가를 받아 설립된 비영리법인이더라도 교육시설관련법에 따른 허가나 인가를 받지 않은 이상 이 사건 용역은 면세 교육용역이 아니라는 원심 판단을 지지했다. -/
def «2007두23255-1» : Facts := { date := 20080612, category := some .education, licensed := some false }

/-- 2007두23255-2 (선고 20080612). 분사무소가 일반인 준회원에게 용역을 제공하고 회비·교재비·교육비 등을 받은 점에 비추어 원고가 공익 목적 단체라거나 고유 사업목적을 위하여 실비로 제공했다고 볼 수 없다는 원심 판단을 지지했다. -/
def «2007두23255-2» : Facts := { date := 20080612, category := some .public, inScope := some false }

/-- 2008두11594-1 (선고 20081009). 피부관리사는 의료법상 의료인이 아니고, 의사의 지도·감독하에 이루어졌더라도 주된 목적이 미용적 효과에 있으며, 일반 피부관리실에서도 행해지는 것으로 의료보건용역에 반드시 부수되어야 하는 것도 아니므로 면세 의료보건용역이나 필수 부수용역이 아니라는 원심 판단을 지지했다. 처분은 진료부분을 제외한 피부관리사 용역 대가 부분에 국한된 것으로 보았다. -/
def «2008두11594-1» : Facts := { date := 20081009, category := some .medical, inScope := some false, licensed := some false, incidental := some false }

/-- 2007두15926-1 (선고 20090820). 영업인가 취소 시 해산하므로 청산 목적범위 내 업무는 인가 당시부터 예정되어 있고, 여신전문금융업법 제60조의 취지 등을 종합하면 취소 전 체결된 계약에 따른 시설대여 용역 공급·리스료 수령은 당초 등록의 효력범위 내로서 면세 여신전문금융업에 해당한다. 같은 취지의 원심 지지(피고 상고 기각). -/
def «2007두15926-1» : Facts := { date := 20090820, category := some .finance, inScope := some true, licensed := some true }

/-- 2007두24333-1 (선고 20091015). 이 사건 용역은 은행이 본래 고객에게 제공하는 서비스를 보조하고 수수료를 받은 것에 불과하여 수납·지급대행용역과 동일 또는 유사한 용역(시행령 제33조 제2항)이 아니라는 원심 판단을 지지했다. -/
def «2007두24333-1» : Facts := { date := 20091015, category := some .finance, inScope := some false }

/-- 2007두14190-2 (선고 20100128). 시험 용역은 학원 수강생의 성취도 평가용 모의시험 등과 구별되는 것으로 '지식·기술 등을 가르치는 것'이 아니고, 원고가 개설한 IT 교육과정에 필수적으로 부수되는 용역도 아니므로 과세대상이다. -/
def «2007두14190-2» : Facts := { date := 20011231, category := some .education, inScope := some false, incidental := some false }

/-- 2008두12986-2 (선고 20110513). 대법원은 사업장폐기물 처리용역의 제공은 부가가치세 면제대상이 아니라는 원심 판단을 가산세 쟁점의 전제로 수긍했으나, 면세 여부에 대한 독자적 이유는 판결에 적혀 있지 않다(참조조문: 구법 제12조 제1항 제4호·제17호, 구 시행령 제29조 제11호, 제38조). -/
def «2008두12986-2» : Facts := { date := 20110513, category := some .other, inScope := some false }

/-- 2010두3527-1 (선고 20121025). 원고는 국가로부터 국립공원시설 관리 등을 위탁받아 자신의 명의와 계산으로 용역을 공급한 것이고 국가의 명의와 계산으로 공급한 것이 아니므로 면제 대상이 아니라는 원심 판단을 지지했다. -/
def «2010두3527-1» : Facts := { date := 20121025, category := some .public, inScope := some false }

/-- 2010두3527-2 (선고 20121025). 시행규칙 조항([별표 10] 제25호)이 상위법령에 위배되어 무효라는 원심 이유는 부적절하나, 해당 업무는 시행령 본문·시행규칙에 따라 일단 면세사업 범위에 포함되었다가 시행령 단서 제7호(주차장운영업)로 제외되어 면세사업이 아니라는 결론은 정당하다. 단서의 '주차장운영업'은 영리 목적인 경우에 한정되지 않는다. -/
def «2010두3527-2» : Facts := { date := 20121025, category := some .public, inScope := some false }

/-- 2011두3913-1 (선고 20121213). 면세 범위를 '새로운 학술·기술 개발을 위한 연구용역'에 한정한 원심 법리는 잘못이나, 이 사건 용역은 원고의 기존 연구결과(개발된 검사기법)를 단순히 응용·이용하여 공급한 용역에 불과하여 면세 대상이 아니라는 결론은 정당하다. -/
def «2011두3913-1» : Facts := { date := 20051231, category := some .public, inScope := some false }

/-- 2011두5834-1 (선고 20130509). 원고 1은 의료법상 안마사가 아니고, 안마사가 아닌 자는 안마사와 공동으로도 안마시술소를 개설할 수 없으므로, 안마사를 고용하여 제공했더라도 면세 대상이 아니다. 공급사업자와 무관하게 안마사가 수행한 안마용역은 면세라고 본 원심을 법리오해로 파기환송했다. -/
def «2011두5834-1» : Facts := { date := 20130509, category := some .medical, licensed := some false }

/-- 2013두1225-1 (선고 20130613). 최종 소비자의 실제 용도를 기준으로 보면, 7일 이하 투숙객 비율이 가장 높고 대부분 1년 미만 사용, 침구·청소 등 생활편의서비스와 부대시설 제공으로 숙박업에 가깝고, 대가도 통상의 주택 임대료로 보기 어려워 원고가 공급받은 용역은 면세 주택임대용역이 아니라는 원심 판단을 지지했다. -/
def «2013두1225-1» : Facts := { date := 20130613, category := some .housing, inScope := some false }

/-- 2013두932-3 (선고 20130628). 음식물 제공용역이 장의용역 자체는 아니지만, 부수성의 핵심은 거래 관행상 장의용역 공급 과정에서 누구에 의해서건 음식물 제공이 부수되어 이루어지는지에 있고, 다수 장례식장의 관행과 특정 조문객 대상·빈소 옆 제한된 장소라는 점에 비추어 장의용역에 통상적으로 부수된다는 원심 판단을 지지했다(피고 상고 기각). -/
def «2013두932-3» : Facts := { date := 20091231, category := some .medical, inScope := some false, incidental := some true }

/-- 2014두2089-1 (선고 20140529). 사업자등록 종목이 인력공급이었고, 계산서 공급가액에 수수료와 임금 전체를 기재했으며, 임금을 포함한 금액을 받아 근로자에게 지급한 점, 다른 거래에서 인력공급 세금계산서를 발행한 점 등에 비추어 면세 직업소개용역이 아니라 과세 인력공급용역이라는 원심 판단을 지지했다. -/
def «2014두2089-1» : Facts := { date := 20061231, category := some .personalService, inScope := some false }

theorem «98두2119-1_ok» : calibrated «98두2119-1» = taxable := by decide
theorem «98두2119-2_ok» : calibrated «98두2119-2» = taxable := by decide
theorem «98두2119-3_ok» : calibrated «98두2119-3» = taxable := by decide
theorem «98두9301-2_ok» : calibrated «98두9301-2» = exempt := by decide
theorem «98두2713-1_ok» : calibrated «98두2713-1» = taxable := by decide
theorem «99두6460-1_ok» : calibrated «99두6460-1» = taxable := by decide
theorem «98두1192-1_ok» : calibrated «98두1192-1» = taxable := by decide
theorem «98두10158-2_ok» : calibrated «98두10158-2» = taxable := by decide
theorem «99두10810-1_ok» : calibrated «99두10810-1» = exempt := by decide
theorem «2000두7131-1_ok» : calibrated «2000두7131-1» = taxable := by decide
theorem «99두10131-1_ok» : calibrated «99두10131-1» = taxable := by decide
theorem «2000두4330-1_ok» : calibrated «2000두4330-1» = taxable := by decide
theorem «2001두9370-1_ok» : calibrated «2001두9370-1» = taxable := by decide
theorem «2001두4849-2_ok» : calibrated «2001두4849-2» = taxable := by decide
theorem «2001두9745-1_ok» : calibrated «2001두9745-1» = taxable := by decide
theorem «2001두10011-1_ok» : calibrated «2001두10011-1» = exempt := by decide
theorem «2001두4795-1_ok» : calibrated «2001두4795-1» = taxable := by decide
theorem «2002두10391-1_ok» : calibrated «2002두10391-1» = taxable := by decide
theorem «2002두10384-1_ok» : calibrated «2002두10384-1» = taxable := by decide
theorem «2002두12144-1_ok» : calibrated «2002두12144-1» = taxable := by decide
theorem «2003두13632-2_ok» : calibrated «2003두13632-2» = taxable := by decide
theorem «2003두13632-3_ok» : calibrated «2003두13632-3» = taxable := by decide
theorem «2007두23255-1_ok» : calibrated «2007두23255-1» = taxable := by decide
theorem «2007두23255-2_ok» : calibrated «2007두23255-2» = taxable := by decide
theorem «2008두11594-1_ok» : calibrated «2008두11594-1» = taxable := by decide
theorem «2007두15926-1_ok» : calibrated «2007두15926-1» = exempt := by decide
theorem «2007두24333-1_ok» : calibrated «2007두24333-1» = taxable := by decide
theorem «2007두14190-2_ok» : calibrated «2007두14190-2» = taxable := by decide
theorem «2008두12986-2_ok» : calibrated «2008두12986-2» = taxable := by decide
theorem «2010두3527-1_ok» : calibrated «2010두3527-1» = taxable := by decide
theorem «2010두3527-2_ok» : calibrated «2010두3527-2» = taxable := by decide
theorem «2011두3913-1_ok» : calibrated «2011두3913-1» = taxable := by decide
theorem «2011두5834-1_ok» : calibrated «2011두5834-1» = taxable := by decide
theorem «2013두1225-1_ok» : calibrated «2013두1225-1» = taxable := by decide
theorem «2013두932-3_fail» : calibrated «2013두932-3» ≠ exempt := by decide
theorem «2014두2089-1_ok» : calibrated «2014두2089-1» = taxable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두2119-1_literal» : literal «98두2119-1» = taxable := by decide
theorem «98두2119-2_literal» : literal «98두2119-2» = taxable := by decide
theorem «98두2119-3_literal» : literal «98두2119-3» = taxable := by decide
theorem «98두9301-2_literal» : literal «98두9301-2» = exempt := by decide
theorem «98두2713-1_literal» : literal «98두2713-1» = taxable := by decide
theorem «99두6460-1_literal» : literal «99두6460-1» = taxable := by decide
theorem «98두1192-1_literal» : literal «98두1192-1» = taxable := by decide
theorem «98두10158-2_literal» : literal «98두10158-2» = taxable := by decide
theorem «99두10810-1_literal» : literal «99두10810-1» = exempt := by decide
theorem «2000두7131-1_literal_fails» : literal «2000두7131-1» ≠ taxable := by decide
theorem «99두10131-1_literal» : literal «99두10131-1» = taxable := by decide
theorem «2000두4330-1_literal» : literal «2000두4330-1» = taxable := by decide
theorem «2001두9370-1_literal» : literal «2001두9370-1» = taxable := by decide
theorem «2001두4849-2_literal» : literal «2001두4849-2» = taxable := by decide
theorem «2001두9745-1_literal» : literal «2001두9745-1» = taxable := by decide
theorem «2001두10011-1_literal» : literal «2001두10011-1» = exempt := by decide
theorem «2001두4795-1_literal» : literal «2001두4795-1» = taxable := by decide
theorem «2002두10391-1_literal» : literal «2002두10391-1» = taxable := by decide
theorem «2002두10384-1_literal» : literal «2002두10384-1» = taxable := by decide
theorem «2002두12144-1_literal» : literal «2002두12144-1» = taxable := by decide
theorem «2003두13632-2_literal» : literal «2003두13632-2» = taxable := by decide
theorem «2003두13632-3_literal» : literal «2003두13632-3» = taxable := by decide
theorem «2007두23255-1_literal» : literal «2007두23255-1» = taxable := by decide
theorem «2007두23255-2_literal» : literal «2007두23255-2» = taxable := by decide
theorem «2008두11594-1_literal» : literal «2008두11594-1» = taxable := by decide
theorem «2007두15926-1_literal» : literal «2007두15926-1» = exempt := by decide
theorem «2007두24333-1_literal» : literal «2007두24333-1» = taxable := by decide
theorem «2007두14190-2_literal» : literal «2007두14190-2» = taxable := by decide
theorem «2008두12986-2_literal» : literal «2008두12986-2» = taxable := by decide
theorem «2010두3527-1_literal» : literal «2010두3527-1» = taxable := by decide
theorem «2010두3527-2_literal» : literal «2010두3527-2» = taxable := by decide
theorem «2011두3913-1_literal» : literal «2011두3913-1» = taxable := by decide
theorem «2011두5834-1_literal» : literal «2011두5834-1» = taxable := by decide
theorem «2013두1225-1_literal» : literal «2013두1225-1» = taxable := by decide
theorem «2013두932-3_literal_fails» : literal «2013두932-3» ≠ exempt := by decide
theorem «2014두2089-1_literal» : literal «2014두2089-1» = taxable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두2119-1", «98두2119-1», taxable),
  ("98두2119-2", «98두2119-2», taxable),
  ("98두2119-3", «98두2119-3», taxable),
  ("98두9301-2", «98두9301-2», exempt),
  ("98두2713-1", «98두2713-1», taxable),
  ("99두6460-1", «99두6460-1», taxable),
  ("98두1192-1", «98두1192-1», taxable),
  ("98두10158-2", «98두10158-2», taxable),
  ("99두10810-1", «99두10810-1», exempt),
  ("2000두7131-1", «2000두7131-1», taxable),
  ("99두10131-1", «99두10131-1», taxable),
  ("2000두4330-1", «2000두4330-1», taxable),
  ("2001두9370-1", «2001두9370-1», taxable),
  ("2001두4849-2", «2001두4849-2», taxable),
  ("2001두9745-1", «2001두9745-1», taxable),
  ("2001두10011-1", «2001두10011-1», exempt),
  ("2001두4795-1", «2001두4795-1», taxable),
  ("2002두10391-1", «2002두10391-1», taxable),
  ("2002두10384-1", «2002두10384-1», taxable),
  ("2002두12144-1", «2002두12144-1», taxable),
  ("2003두13632-2", «2003두13632-2», taxable),
  ("2003두13632-3", «2003두13632-3», taxable),
  ("2007두23255-1", «2007두23255-1», taxable),
  ("2007두23255-2", «2007두23255-2», taxable),
  ("2008두11594-1", «2008두11594-1», taxable),
  ("2007두15926-1", «2007두15926-1», exempt),
  ("2007두24333-1", «2007두24333-1», taxable),
  ("2007두14190-2", «2007두14190-2», taxable),
  ("2008두12986-2", «2008두12986-2», taxable),
  ("2010두3527-1", «2010두3527-1», taxable),
  ("2010두3527-2", «2010두3527-2», taxable),
  ("2011두3913-1", «2011두3913-1», taxable),
  ("2011두5834-1", «2011두5834-1», taxable),
  ("2013두1225-1", «2013두1225-1», taxable),
  ("2013두932-3", «2013두932-3», exempt),
  ("2014두2089-1", «2014두2089-1», taxable)
]

end VJK.VAT.Exempt.Calibration
