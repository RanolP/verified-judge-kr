import VerifiedJudgeKr.LocalTax.Metro

/-!
# 대도시 법인 중과 보정용 판례 (2000~2014년 선고)

`scripts/metro13/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.Metro.Calibration

open Verdict

/-- 99두1618-1 (선고 20010410). 건물 소유권보존등기 1995. 11. 24., 토지 소유권이전등기 1996. 6. 14., 지점설치등기 1996. 1. 16. 원고는 부동산을 분양 목적으로 취득했고, 분양이 무산된 목욕장을 유지하려고 한시적으로 지점을 설치했으므로 취득과 지점 설치 사이에 관련성이 없다고 본 원심을 대법원이 지지하고 피고의 상고를 기각했다. -/
def «99두1618-1» : Facts := { date := 19951124, tax := some .registration, trigger := some .branch, recognized := some true, dormant := some false, related := some false }

/-- 2000두7803-1 (선고 20010424). 원고가 이 사건 임대 부분에 노상주차장을 설치한 뒤 소외인(1998. 9. 3. 이후에는 그가 설립한 회사)에게 임대해 운영하게 했으므로, 임대업에 사용한 것이지 노상주차장업에 직접 사용한 것이 아니라고 보았다. 중과 제외대상이라는 원고 주장을 배척한 원심을 지지하고 상고를 기각했다. excluded_industry는 노상주차장업이 제외 업종(사회간접자본시 -/
def «2000두7803-1» : Facts := { date := 20010424, tax := some .registration, trigger := some .branch, excludedIndustry := some true, directUse := some false }

/-- 2000두222-1 (선고 20011023). 제112조 제3항은 인구유입과 산업집중을 유발하는 본점·주사무소의 신설·증설을 억제하려는 규정이므로, 본점 사무소에 함께 설치된 영업장소와 그 부대시설은 중과대상이 아니다. 건물 1, 2층 중 영업장과 탕비실·창고 등 부대시설 부분을 중과대상에서 뺀 원심을 지지하고 피고의 상고를 기각했다. 판결은 신축·증축이 아니라 '본점 사무소로 사용하는 부동산의 취득' -/
def «2000두222-1» : Facts := { date := 20011023, tax := some .acquisition, trigger := some .headOfficeBuild, related := some false }

/-- 2001두3280-1 (선고 20020927). 원고는 1995년 부동산을 취득한 후 대부분 임대했고, 이미 다른 곳에 가발공장을 가동 중이었다. 1997. 2.경부터 사무실·사택으로 일부 사용했고 공장 용도변경신청도 없었다. 그래서 도시형업종 공장 신·증설 목적의 취득으로 보기 어렵다는 원심을 지지했다. 1년 내 불사용·정당한 사유 부재에 관한 원심의 가정적 판단(시행령 제101조 제2항 적용)은 부적 -/
def «2001두3280-1» : Facts := { date := 20020927, tax := some .registration, trigger := some .other, excludedIndustry := some false, directUse := some false, justifiable := some false }

/-- 2001두10974-1 (선고 20030819). 원고는 1991. 1. 29. 서울에서 설립되어 1998. 11. 3. 고양시로, 1999. 10. 2. 서울로 본점을 이전했고, 2000. 6. 9.경 고양시 부동산을 취득했다. 서울 이외 과밀억제권역에서 서울로의 이전은 전입으로 간주되지만, 중과대상 등기는 새로 전입한 서울에 있는 부동산에 한정된다. 그래서 고양시 부동산에도 중과된다고 본 원심을 파기했 -/
def «2001두10974-1» : Facts := { date := 20000609, tax := some .registration, trigger := some .relocation, inMetro := some true, recognized := some true, dormant := some false, within5y := some true, related := some false }

/-- 2003두6566-1 (선고 20040903). 소외 3 회사의 직영 주유소(1988. 8. 1.부터 영업)는 1994. 10. 31. 흡수합병으로 소외 4 회사의 것이 되었고, 1994. 11. 1.부터 소외 4 회사의 지점으로 영업했다. 그 후 1996. 3. 7.과 1998. 3. 27.에 인접 대도시 내 부동산을 합병과 무관하게 취득·등기했다. 기존 지점을 소속만 바꿔 유지·존속한 것도 지점 설치 -/
def «2003두6566-1» : Facts := { date := 19960307, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true, dormant := some false, within5y := some true, merger := some false }

/-- 2003두7293-1 (선고 20040924). 원고는 2000. 3. 25. 광주에서 서울로 본점을 이전하고 2000. 5. 1. 소외 회사(1973. 5.경 서울에서 설립)를 흡수합병했다. 이어 본점사옥용 부동산을 취득해 2001. 2. 20. 이전등기했다. 피합병법인의 자산비율(합병 당시 자산평가액 기준) 부분은 새 인구유입·경제력 집중을 유발하지 않으므로 중과할 수 없다는 원심을 지지하고 피고의  -/
def «2003두7293-1» : Facts := { date := 20010220, tax := some .registration, trigger := some .relocation, inMetro := some true, recognized := some true, dormant := some false, within5y := some true, related := some true, merger := some true }

/-- 2004두7634-2 (선고 20050819). 원고는 1990. 3. 2. 일산지점을 신설했고, 1995. 11. 27. 일산지점의 설비 일부를 옮겨 상호·소재지 변경 형식으로 고양지점을 개설했다. 이는 내인가 설치기한과 영업소 정수 제한을 피하려는 것이었고, 법인등기부에는 고양지점 신설로 등기했으며, 일산지점은 출장소로 축소되었다가 1996. 8. 7. 지점으로 재승격했다. 따라서 실질적으로 새 지점 -/
def «2004두7634-2» : Facts := { date := 20050819, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true, dormant := some false, within5y := some true }

/-- 2005두166-1 (선고 20051208). 시행령 제101조 제1항 제3호의 사회간접자본시설사업에는 가스공급시설의 신설·증설·개량뿐 아니라 운영에 관한 사업도 포함된다. 원고의 일반도시가스사업은 이에 해당하고, 원고가 토지·건물 중 직접 사용분을 경기지점 사무실(도시가스사업용)로 쓰고 있으므로 그 부분에 중과 면제규정이 적용된다는 원심을 지지하고 피고의 상고를 기각했다. -/
def «2005두166-1» : Facts := { date := 20051208, tax := some .registration, trigger := some .branch, excludedIndustry := some true, directUse := some true }

/-- 2003두7620-1 (선고 20060427). 토지 등기는 1996. 8. 10. 이루어졌다. 일산지점 기준으로는 지점 설치 이후 5년 이내 취득이므로 중과대상이고, 토지가 본점과 일산지점 모두에 관계되어 취득되었으므로 일산지점이 관계되는 부분만 중과대상이라는 원심을 지지했다. 판결문에 지점 설치일은 적혀 있지 않다. -/
def «2003두7620-1» : Facts := { date := 19960810, tax := some .registration, trigger := some .branch, recognized := some true, within5y := some true, related := some true }

/-- 2003두7620-2 (선고 20060427). 원고 법인(본점) 기준으로는 설립 이후 5년이 지나 취득한 부동산등기이므로 중과대상에서 제외된다고 본 원심을 지지했다. 일산지점 기준의 5년 이내 요건을 다른 관계 부분에까지 넓혀 중과해야 한다는 피고의 상고를 배척했다. 법인 설립일은 판결문에 없다. -/
def «2003두7620-2» : Facts := { date := 19960810, tax := some .registration, trigger := some .establishment, recognized := some true, within5y := some false, related := some true }

/-- 2006두2503-1 (선고 20060615). 정부출자법인은 국가·지방자치단체가 납입자본금의 20% 이상을 직접 출자한 법인에 한한다. 출자는 회사설립·주식인수를 위한 자본 납입인데 원고의 법인등기부에는 출자방법이 '없음'이므로 정부출자법인이 아니라는 원심을 지지했다. -/
def «2006두2503-1» : Facts := { date := 20060615, tax := some .registration, trigger := some .relocation, inMetro := some true, recognized := some true, dormant := some false, related := some true, excludedIndustry := some false }

/-- 2006두2503-2 (선고 20060615). 중과 예외를 받으려면 해당 단체가 부동산에서 설립목적 사업을 직접 영위해야 하고 임대하면 적용되지 않는다(2000두7803 인용). 건물 1~8층 임대는 목적사업이 아니고, 정관에 부동산임대를 목적사업으로 둔 것은 내부 규약에 불과하다는 원심을 지지했다. 원고가 제31호 단체에 해당하는지는 따로 판단하지 않았다. -/
def «2006두2503-2» : Facts := { date := 20060615, tax := some .registration, trigger := some .relocation, inMetro := some true, recognized := some true, dormant := some false, related := some true, directUse := some false }

/-- 2006두2503-3 (선고 20060615). 직원 240명 중 21명만 등기부상 본점 소재지 용인에서 근무하고(총무부만 있음), 219명과 대외활동 관련 부서는 이 사건 건물에 있으므로 이 건물로 실질적 본점 전입이 이루어졌다는 원심을 지지했다. 중과 대상 등기에는 전입등기가 없어도 실질적으로 대도시 외에서 대도시 내로 본점을 전입한 법인이 그 전입과 관련해 취득한 부동산등기도 포함된다고 했다. in -/
def «2006두2503-3» : Facts := { date := 20060615, tax := some .registration, trigger := some .relocation, inMetro := some true, recognized := some true, dormant := some false, related := some true }

/-- 2005두4205-1 (선고 20060908). 원고는 영등포구 부동산을 취득해 이전등기를 마친 뒤 전 소유자(하이마트)에게 임대했고, 그 뒤 본점은 이 부동산이 아닌 마포구 건물로 전입했다. 이 부동산 하나를 사업장소재지로 부동산임대업 사업자등록을 한 사실만으로는 본점 전입과의 관련성을 인정하기 어렵다는 원심을 지지하고 피고의 상고를 기각했다. -/
def «2005두4205-1» : Facts := { date := 20060908, tax := some .registration, trigger := some .relocation, recognized := some true, dormant := some false, related := some false }

/-- 2005두6546-1 (선고 20061222). 원고는 1999. 1. 5. 서울지점을 개설한 후 이 사건 건물·대지를 취득했다. 서울지점이 사업자등록을 마쳤다는 증거가 없으므로 중과 요건인 지점이 아니고, 따라서 건물·대지 등기는 중과대상이 아니라는 원심을 지지했다. -/
def «2005두6546-1» : Facts := { date := 20061222, tax := some .registration, trigger := some .branch, recognized := some false, dormant := some false }

/-- 2005두6546-2 (선고 20061222). 원고는 서울지점 설치 후에도 2003. 3. 7.까지 부천 본점을 임차하고 2002. 9.분까지 임대료를 냈으며, 그곳을 사업장으로 각종 세금을 납부했다. 서울지점 면적이 더 넓고 업무 상당 부분이 그곳에서 수행되었을 것이라는 사정만으로는 1999. 1. 5. 본점 전입을 단정할 수 없다는 원심을 지지했다. -/
def «2005두6546-2» : Facts := { date := 20061222, tax := some .registration, trigger := some .relocation, recognized := some false, dormant := some false }

/-- 2005두6546-3 (선고 20061222). 원고는 양천구 신정동 건물을 임대용으로, 목동 대지를 주택건축 부지로 취득했고, 그 후 본점은 이들이 아닌 여의도 건물로 전입했다. 따라서 등기와 본점 전입 사이에 관련성이 없다는 원심을 지지하고 피고의 상고를 기각했다. -/
def «2005두6546-3» : Facts := { date := 20061222, tax := some .registration, trigger := some .relocation, recognized := some true, dormant := some false, related := some false }

/-- 2005두13162-1 (선고 20070823). 하나로종금은 2000. 11. 3. 대도시 내인 서울 중구에서 설립되었다. 계약이전결정을 이행하려고 중앙종금 본점 소재지(강남구 역삼동)로 본점을 옮기고 2001. 3. 30. 그 부동산을 이전등기했다. 원심은 기존 본점 사무실을 소속만 바꿔 유지한 것이라 중과대상이 아니라고 보았다. 대법원은 설립 후 5년 이내 취득이면 기존 본점 이전 여부와 무관하게 중 -/
def «2005두13162-1» : Facts := { date := 20010330, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, dormant := some false, within5y := some true, merger := some false }

/-- 2005두13469-1 (선고 20070824). 원고는 2001. 8. 7. 부동산을 취득·등기하고 같은 달 29. 그 소재지로 원고지점 명의 사업자등록을 마쳤다. 관리회사 삼일개발은 독립 법인이지만 원고의 지휘·감독 아래 세금계산서 발행, 통장·인감 관리, 임대차계약 대리 등 실질적으로 원고 지점의 업무를 처리했다. 그래서 그 사업장을 원고 지점으로 보고 대도시 내 지점설치에 따른 등기로 중과한 처분이 -/
def «2005두13469-1» : Facts := { date := 20010807, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true, dormant := some false, related := some true }

/-- 2007두26629-1 (선고 20090409). 원고는 1996. 1. 9. 설립 직후 폐업해 약 5년간 영업실적이 없었다. 2001. 6. 4. 사업자등록과 목적사업 추가·증자가 있었고, 2001. 6. 15. 주식 전부가 소외 회사에 양도되어 상호·임원이 교체되고 정관이 새로 작성되었으며, 그 직후 증자와 부동산 취득이 이어졌다. 원심은 2001. 6. 15.에 실질적 설립이 있었다고 보아 중과처분을 -/
def «2007두26629-1» : Facts := { date := 20090409, tax := some .registration, trigger := some .establishment, recognized := some false, dormant := some true }

/-- 2008두4534-1 (선고 20090423). 원고는 2000. 9. 20. 설립등기, 2005. 12. 26. 휴면회사로 해산간주, 2006. 6. 26. 회사계속등기를 했고, 설립 이래 지방세 과세사실이 없었다. 소외 1 등이 중과를 면할 목적으로 2006. 7. 10. 원고 주식 전부를 인수해 상호·본점 소재지·목적사업·임원을 전부 바꾸었다. 그래도 새 법인이 설립된 것이 아니라며 처분을 위법하다 -/
def «2008두4534-1» : Facts := { date := 20090423, tax := some .registration, trigger := some .establishment, recognized := some false, dormant := some true }

/-- 2008두14067-1 (선고 20090514). ○○상사는 1996. 9. 20. 폐업해 약 7년간 영업실적이 없었고, 소외인이 인수해 신규 사업자등록을 하고 목적사업·상호·임원진을 모두 바꾼 뒤 부동산을 취득했다. 원심은 2002. 8. 26. 실질적 설립이 있었다고 보아 그로부터 5년 이내 부동산등기 중과처분을 적법하다고 했다. 대법원은 제138조 제1항 제3호의 법인 설립은 상법과 같이 설립등기에  -/
def «2008두14067-1» : Facts := { date := 20090514, tax := some .registration, trigger := some .establishment, recognized := some false, dormant := some true }

/-- 2008두15091-1 (선고 20110428). 원고는 2004. 7. 6. 본점을 대도시 내인 서울 마포구로 옮겼다. 같은 대도시 내인 의정부시 건물의 임대차보증금 등 채권 30억 원을 회수할 수 없게 되자 전매차익으로 손해를 만회하려고 임의경매에서 이 건물을 낙찰받아 2005. 6. 30. 이전등기했다. 채권보전·행사 목적 등기는 채권 담보 취득, 변제받는 방법, 담보권 실행 과정의 등기를 말하는데  -/
def «2008두15091-1» : Facts := { date := 20050630, tax := some .registration, trigger := some .relocation, inMetro := some true, recognized := some true, dormant := some false, within5y := some true, related := some false }

/-- 2008두18496-1 (선고 20110610). 원고(1980. 11. 26. 설립)는 2004. 12. 20. 강북구 부동산을 매수했고, 2005. 3. 21. 주사무소를 그곳으로 이전한 후 소유권이전등기를 마쳤다. 2005. 7. 4. 숙박시설 부분 호텔 위탁운영계약을 맺었다. 2005. 8. 29. 사업자등록 정정(소재지 변경, 호텔업 추가) 후 2006. 1. 20. 분사무소 이전등기를 했고, 피 -/
def «2008두18496-1» : Facts := { date := 20110610, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true, dormant := some false, related := some true }

/-- 2010두19812-1 (선고 20120329). 원고는 2006. 4. 27. 부천시에서 설립되었고, 2007. 12. 20. 서울 강북구 임야 지분을 매수해 2008. 1. 17. 지분이전등기를 했다. 화해권고결정에 따른 분할로 2009. 6. 4. 단독소유 분할등기를 했고, 피고는 2009. 5. 6.(판결문 기재대로) 중과세율로 부과했다. 공유물 분할은 분산된 지분을 특정 부분에 집중시킨 소유형태  -/
def «2010두19812-1» : Facts := { date := 20090604, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, dormant := some false, within5y := some true }

/-- 2012두6551-1 (선고 20120712). 원고 건설부문 본점이 구의동 사옥에서 같은 서울(동일 과밀억제권역) 안의 신축건물로 이전했고, 인력·면적은 오히려 줄었으며, 구 사옥은 제3자에게 임대했다. 원심은 입법취지에 반하지 않는다며 중과대상이 아니라고 했다. 대법원은 1998. 12. 31. 개정 후 제112조 제3항이 신축·증축 취득만 대상으로 하여 이미 범위를 좁혔으므로 법문대로 해석해야 하고 -/
def «2012두6551-1» : Facts := { date := 20120712, tax := some .acquisition, trigger := some .headOfficeBuild, inMetro := some true, recognized := some true, dormant := some false, related := some true }

/-- 2012두6407-2 (선고 20130215). 원고는 2006. 3. 21. 대도시 내에 설립되었고, 2006. 6. 15.부터 2007. 7. 12.까지 토지를 취득·등기했다. 2007. 4. 2. 건축허가(판매시설 50.6%)를 받았고 2007. 8. 3. 50.53%로 변경되었으며, 피고는 2009. 2. 11. 부과처분을 했다. 주택건설 업종이라도 판매시설 부지로 겸용되는 지분은 중과대상이다.  -/
def «2012두6407-2» : Facts := { date := 20060615, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, dormant := some false, within5y := some true, excludedIndustry := some true, directUse := some false }

/-- 2012두6407-3 (선고 20130215). 판결은 판매시설 부지 지분(50.53%)만 중과대상이라고 하여, 주택건설용 주거 부분 지분은 주택건설사업 제외 업종으로 중과에서 빠지는 것을 전제로 한다. 처분도 판매시설 지분에만 이루어졌다. 주거 부분의 실제 사용(착공) 여부는 판결문에 확정되어 있지 않다. -/
def «2012두6407-3» : Facts := { date := 20060615, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, dormant := some false, within5y := some true, excludedIndustry := some true }

/-- 2011두12726-1 (선고 20130711). 기존법인인 원고가 역시 기존법인인 코오롱스포렉스를 흡수합병했다. 그 종전 본점 소재지에 원고 지점을 설치하고 5년 이내에 그 지점 영업에 쓰이던 부동산을 취득·등기했다. 합병에 통상 수반되는 등기의 중과 부담을 완화해 구조조정을 촉진하려는 제7항의 취지상 이 등기에도 제7항이 적용된다는 원심을 지지하고 피고의 상고를 기각했다. -/
def «2011두12726-1» : Facts := { date := 20130711, tax := some .registration, trigger := some .branch, recognized := some true, dormant := some false, within5y := some true, related := some true, merger := some true }

/-- 2011두5940-1 (선고 20131226). 파크에이엠씨는 2006. 10. 10. 서울에 설립되어 2006. 12. 15. 주택건설사업자로 등록했고, 2007. 2. 28. 토지를 주택건설용으로 취득해 일반세율로 신고·납부했다. 원고(2000. 3. 17. 서울 설립)와 함께 오피스텔로 사업을 바꾸었고(2007. 8. 16. 정비구역 주용도 변경), 중과를 피하려고 2007. 12. 5. 원고가 이 -/
def «2011두5940-1» : Facts := { date := 20070228, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, dormant := some false, within5y := some true, excludedIndustry := some true, directUse := some false, justifiable := some false, merger := some false }

/-- 2013두19844-1 (선고 20140213). 원고가 대도시 내 지점 설치 후 5년 이내인 2008. 1. 10. 마친 부동산등기는 영화상영관(문화예술진흥법상 문화시설, 곧 민간투자법상 사회기반시설) 운영사업에 관한 것이다. 이는 민간투자법상 방식·절차와 관계없이 중과제외업종 등기라는 원심을 지지하고 피고의 상고를 기각했다. 직접 사용 여부는 쟁점이 아니었다. -/
def «2013두19844-1» : Facts := { date := 20080110, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true, dormant := some false, within5y := some true, excludedIndustry := some true }

/-- 2012두20984-1 (선고 20140410). 원고는 사업시설을 건축해 2009. 9. 18. 사용승인, 2009. 10. 6. 보존등기를 했다. 본점을 등기부상 용인시에서 성남시 내 사업시설 일부(사무실)로 사실상 이전해 본점 업무를 수행했고, 피고는 2011. 2. 10. 중과처분(제1처분)을 했다. 원심은 사무실 부분을 중과대상으로 보았고, 이 부분은 상고심에서 다투어지지 않았다(피고만 상고). -/
def «2012두20984-1» : Facts := { date := 20091006, tax := some .registration, trigger := some .relocation, inMetro := some true, recognized := some true, dormant := some false, related := some true }

/-- 2012두20984-2 (선고 20140410). 원심은 사무실 외 부분은 본점 사무소와 구분되는 별도 영업용 부동산이라 중과대상이 아니라고 했다. 대법원은 원고 본점이 이 시설에서 노인복지시설사업을 영위한 것으로 보이므로, 인적·물적 설비를 갖추어 본점 사업에 사용하는 곳은 중과대상일 여지가 크다고 했다. 그런 곳이 있는지 심리하지 않은 원심의 제1처분 부분을 파기환송했다(법리 방향은 중과 쪽). -/
def «2012두20984-2» : Facts := { date := 20091006, tax := some .registration, trigger := some .relocation, inMetro := some true, recognized := some true, dormant := some false }

/-- 2014두4023-1 (선고 20140626). 원고는 2007. 6. 27. 여주군에 본점을 두고 설립되었다. 2011. 8. 11. 대도시인 인천 서구의 골프장 용지·건물 매매계약을 체결하고, 2011. 8. 17. 대금을 완납해 이전등기를 마쳤다(event_date는 대금 완납일). 2011. 8. 26. 소외 2 회사와 운영관리위탁계약을 맺었는데, 운영 일체의 권리의무와 경영권을 위탁하고 원고의  -/
def «2014두4023-1» : Facts := { date := 20110817, tax := some .acquisition, trigger := some .branch, inMetro := some true, recognized := some false, dormant := some false }

theorem «99두1618-1_ok» : calibrated «99두1618-1» = notHeavy := by decide
theorem «2000두7803-1_ok» : calibrated «2000두7803-1» = heavy := by decide
theorem «2000두222-1_ok» : calibrated «2000두222-1» = notHeavy := by decide
theorem «2001두3280-1_ok» : calibrated «2001두3280-1» = heavy := by decide
theorem «2001두10974-1_ok» : calibrated «2001두10974-1» = notHeavy := by decide
theorem «2003두6566-1_ok» : calibrated «2003두6566-1» = heavy := by decide
theorem «2003두7293-1_ok» : calibrated «2003두7293-1» = notHeavy := by decide
theorem «2004두7634-2_ok» : calibrated «2004두7634-2» = heavy := by decide
theorem «2005두166-1_ok» : calibrated «2005두166-1» = notHeavy := by decide
theorem «2003두7620-1_ok» : calibrated «2003두7620-1» = heavy := by decide
theorem «2003두7620-2_ok» : calibrated «2003두7620-2» = notHeavy := by decide
theorem «2006두2503-1_ok» : calibrated «2006두2503-1» = heavy := by decide
theorem «2006두2503-2_ok» : calibrated «2006두2503-2» = heavy := by decide
theorem «2006두2503-3_ok» : calibrated «2006두2503-3» = heavy := by decide
theorem «2005두4205-1_ok» : calibrated «2005두4205-1» = notHeavy := by decide
theorem «2005두6546-1_ok» : calibrated «2005두6546-1» = notHeavy := by decide
theorem «2005두6546-2_ok» : calibrated «2005두6546-2» = notHeavy := by decide
theorem «2005두6546-3_ok» : calibrated «2005두6546-3» = notHeavy := by decide
theorem «2005두13162-1_ok» : calibrated «2005두13162-1» = heavy := by decide
theorem «2005두13469-1_ok» : calibrated «2005두13469-1» = heavy := by decide
theorem «2007두26629-1_ok» : calibrated «2007두26629-1» = notHeavy := by decide
theorem «2008두4534-1_ok» : calibrated «2008두4534-1» = notHeavy := by decide
theorem «2008두14067-1_ok» : calibrated «2008두14067-1» = notHeavy := by decide
theorem «2008두15091-1_fail» : calibrated «2008두15091-1» ≠ heavy := by decide
theorem «2008두18496-1_ok» : calibrated «2008두18496-1» = heavy := by decide
theorem «2010두19812-1_fail» : calibrated «2010두19812-1» ≠ notHeavy := by decide
theorem «2012두6551-1_ok» : calibrated «2012두6551-1» = heavy := by decide
theorem «2012두6407-2_ok» : calibrated «2012두6407-2» = heavy := by decide
theorem «2012두6407-3_ok» : calibrated «2012두6407-3» = notHeavy := by decide
theorem «2011두12726-1_ok» : calibrated «2011두12726-1» = notHeavy := by decide
theorem «2011두5940-1_ok» : calibrated «2011두5940-1» = heavy := by decide
theorem «2013두19844-1_ok» : calibrated «2013두19844-1» = notHeavy := by decide
theorem «2012두20984-1_ok» : calibrated «2012두20984-1» = heavy := by decide
theorem «2012두20984-2_fail» : calibrated «2012두20984-2» ≠ undetermined := by decide
theorem «2014두4023-1_ok» : calibrated «2014두4023-1» = notHeavy := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «99두1618-1_literal_fails» : literal «99두1618-1» ≠ notHeavy := by decide
theorem «2000두7803-1_literal» : literal «2000두7803-1» = heavy := by decide
theorem «2000두222-1_literal» : literal «2000두222-1» = notHeavy := by decide
theorem «2001두3280-1_literal» : literal «2001두3280-1» = heavy := by decide
theorem «2001두10974-1_literal_fails» : literal «2001두10974-1» ≠ notHeavy := by decide
theorem «2003두6566-1_literal» : literal «2003두6566-1» = heavy := by decide
theorem «2003두7293-1_literal» : literal «2003두7293-1» = notHeavy := by decide
theorem «2004두7634-2_literal» : literal «2004두7634-2» = heavy := by decide
theorem «2005두166-1_literal» : literal «2005두166-1» = notHeavy := by decide
theorem «2003두7620-1_literal» : literal «2003두7620-1» = heavy := by decide
theorem «2003두7620-2_literal_fails» : literal «2003두7620-2» ≠ notHeavy := by decide
theorem «2006두2503-1_literal» : literal «2006두2503-1» = heavy := by decide
theorem «2006두2503-2_literal» : literal «2006두2503-2» = heavy := by decide
theorem «2006두2503-3_literal» : literal «2006두2503-3» = heavy := by decide
theorem «2005두4205-1_literal_fails» : literal «2005두4205-1» ≠ notHeavy := by decide
theorem «2005두6546-1_literal» : literal «2005두6546-1» = notHeavy := by decide
theorem «2005두6546-2_literal» : literal «2005두6546-2» = notHeavy := by decide
theorem «2005두6546-3_literal_fails» : literal «2005두6546-3» ≠ notHeavy := by decide
theorem «2005두13162-1_literal» : literal «2005두13162-1» = heavy := by decide
theorem «2005두13469-1_literal» : literal «2005두13469-1» = heavy := by decide
theorem «2007두26629-1_literal» : literal «2007두26629-1» = notHeavy := by decide
theorem «2008두4534-1_literal» : literal «2008두4534-1» = notHeavy := by decide
theorem «2008두14067-1_literal» : literal «2008두14067-1» = notHeavy := by decide
theorem «2008두15091-1_literal» : literal «2008두15091-1» = heavy := by decide
theorem «2008두18496-1_literal» : literal «2008두18496-1» = heavy := by decide
theorem «2010두19812-1_literal_fails» : literal «2010두19812-1» ≠ notHeavy := by decide
theorem «2012두6551-1_literal» : literal «2012두6551-1» = heavy := by decide
theorem «2012두6407-2_literal» : literal «2012두6407-2» = heavy := by decide
theorem «2012두6407-3_literal» : literal «2012두6407-3» = notHeavy := by decide
theorem «2011두12726-1_literal» : literal «2011두12726-1» = notHeavy := by decide
theorem «2011두5940-1_literal» : literal «2011두5940-1» = heavy := by decide
theorem «2013두19844-1_literal» : literal «2013두19844-1» = notHeavy := by decide
theorem «2012두20984-1_literal» : literal «2012두20984-1» = heavy := by decide
theorem «2012두20984-2_literal_fails» : literal «2012두20984-2» ≠ undetermined := by decide
theorem «2014두4023-1_literal» : literal «2014두4023-1» = notHeavy := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("99두1618-1", «99두1618-1», notHeavy),
  ("2000두7803-1", «2000두7803-1», heavy),
  ("2000두222-1", «2000두222-1», notHeavy),
  ("2001두3280-1", «2001두3280-1», heavy),
  ("2001두10974-1", «2001두10974-1», notHeavy),
  ("2003두6566-1", «2003두6566-1», heavy),
  ("2003두7293-1", «2003두7293-1», notHeavy),
  ("2004두7634-2", «2004두7634-2», heavy),
  ("2005두166-1", «2005두166-1», notHeavy),
  ("2003두7620-1", «2003두7620-1», heavy),
  ("2003두7620-2", «2003두7620-2», notHeavy),
  ("2006두2503-1", «2006두2503-1», heavy),
  ("2006두2503-2", «2006두2503-2», heavy),
  ("2006두2503-3", «2006두2503-3», heavy),
  ("2005두4205-1", «2005두4205-1», notHeavy),
  ("2005두6546-1", «2005두6546-1», notHeavy),
  ("2005두6546-2", «2005두6546-2», notHeavy),
  ("2005두6546-3", «2005두6546-3», notHeavy),
  ("2005두13162-1", «2005두13162-1», heavy),
  ("2005두13469-1", «2005두13469-1», heavy),
  ("2007두26629-1", «2007두26629-1», notHeavy),
  ("2008두4534-1", «2008두4534-1», notHeavy),
  ("2008두14067-1", «2008두14067-1», notHeavy),
  ("2008두15091-1", «2008두15091-1», heavy),
  ("2008두18496-1", «2008두18496-1», heavy),
  ("2010두19812-1", «2010두19812-1», notHeavy),
  ("2012두6551-1", «2012두6551-1», heavy),
  ("2012두6407-2", «2012두6407-2», heavy),
  ("2012두6407-3", «2012두6407-3», notHeavy),
  ("2011두12726-1", «2011두12726-1», notHeavy),
  ("2011두5940-1", «2011두5940-1», heavy),
  ("2013두19844-1", «2013두19844-1», notHeavy),
  ("2012두20984-1", «2012두20984-1», heavy),
  ("2012두20984-2", «2012두20984-2», undetermined),
  ("2014두4023-1", «2014두4023-1», notHeavy)
]

end VJK.LocalTax.Metro.Calibration
