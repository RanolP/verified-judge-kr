import VerifiedJudgeKr.LocalTax.Metro

/-!
# 대도시 법인 중과 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/metro13/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.Metro.Holdout

open Verdict

/-- 79누73-1 (선고 19790626). 원고는 1975. 3. 31. 서울에서 설립된 건설회사로 1976. 8. 17. 토지를 매수하여 아파트를 건축하고 1977. 6. 30. 준공과 동시에 소유권취득등기를 한 뒤 분양했다. 이 등기는 입주자에게 양도하기 위해 거래 편의상 일시 잠정적으로 한 것이어서 법인이 직접 업무에 사용하기 위하여 취득한 부동산등기가 아니라는 원심 판단을 지지했다. -/
def «79누73-1» : Facts := { date := 19770630, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, within5y := some true, related := some false }

/-- 80누98-1 (선고 19810728). 토목·건축·부동산매매·임대업 목적으로 대도시 내에서 설립된 원고가 아파트를 건설하여 완공과 동시에 입주자에게 양도하기 위하여 한 부동산 취득등기는 직접 업무에 사용되는 고정재산적 부동산 취득등기가 아니어서 중과대상이 아니라는 원심을 지지했다. 이 해석은 설립 등에 따른 등기와 설립 등 이후 등기에서 달리할 것이 아니라고 했다. -/
def «80누98-1» : Facts := { date := 19810728, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, related := some false }

/-- 80누99-1 (선고 19811222). 원고는 1975. 5. 15. 본점을 수원시에서 서울특별시로 전입하고 1977. 4. 25. 부동산 소유권이전등기를 했다. 당시 시행령이 전입 이후 등기에 관하여 규정하지 않았더라도 법 제138조 제1항 제3호 후단과 부칙 제5항에 의해 중과할 수 있다고 보아 중과처분을 적법하다고 한 원심을 지지했다. -/
def «80누99-1» : Facts := { date := 19770425, tax := some .registration, trigger := some .relocation, inMetro := some true, recognized := some true, within5y := some true }

/-- 82누42-1 (선고 19820622). 토목·건축·부동산매매·임대 목적으로 설립된 원고가 분양하기 위하여 건축한 상가건물의 보존등기는 법인이 직접 업무에 사용하는 고정재산적 부동산 취득이 아니므로 중과대상이 아니라는 원심을 지지했다. 설립 등에 따른 등기인지 그 이후 등기인지에 따라 해석을 달리하지 않는다고 했다. -/
def «82누42-1» : Facts := { date := 19820622, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, related := some false }

/-- 82누132-1 (선고 19820928). 원고는 1978. 4. 7. 서울 동대문구 답십리동에 지점설치등기를 하고 그 부근 토지에 건물을 신축하여 1980. 8. 6. 보존등기한 뒤 대부분을 사설 강습소로 임대하고 일부를 서울지점 사무실로 썼다. 지점설치 후 5년 이내 취득한 부동산등기로서 중과대상이라고 한 원심을 지지했고, 제138조 제1항 제3호 후단은 중과대상이 아니라는 주장을 배척했다. -/
def «82누132-1» : Facts := { date := 19800806, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true, within5y := some true }

/-- 82누321-1 (선고 19821228). 토목·건축·부동산매매·임대업 목적 법인인 원고가 점포·사무실 건물을 건설하여 분양받은 자들에게 양도하기 위하여 한 취득등기는 직접 업무에 사용되는 고정재산적 부동산 취득등기가 아니므로 중과대상이 아니라는 원심을 지지했다. 판결문은 원고의 설립·전입 일자나 부동산 소재지를 구체적으로 적지 않았다. -/
def «82누321-1» : Facts := { date := 19821228, tax := some .registration, trigger := some .establishment, inMetro := some true, related := some false }

/-- 81누189-1 (선고 19830412). 원고는 1976. 12. 2. 설립되어 1978. 8. 10. 동종 사업의 기존 회사를 흡수합병하고 1978. 9. 5. 서울 소재 그 회사 공장·부속토지에 관해 이전등기를 했다. 원심은 설립 후 5년 이내 취득등기(제138조 제1항 제3호 후단)로 보아 중과를 적법하다 했으나, 대법원은 합병을 원인으로 한 공장의 승계취득은 등록세 중과대상에서 제외된다며  -/
def «81누189-1» : Facts := { date := 19780905, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, within5y := some true, merger := some true }

/-- 82누498-1 (선고 19830412). 원고는 1974. 7. 20. 서울 용산구에서 설립되고 1977. 10. 21. 본점을 서울 강남구로 이전한 부동산임대업 법인으로, 임대용 시장건물을 신축하여 1978. 12. 29. 보존등기하고 대부분 임대했다. 임대용 시장건물은 목적사업에 직접 사용하는 고정재산적 부동산이므로 설립 후 5년 이내 보존등기는 중과대상이고, 시장업종 중과 제외 규정(1980 -/
def «82누498-1» : Facts := { date := 19781229, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, within5y := some true, related := some true, excludedIndustry := some false, justifiable := some false }

/-- 82누293-1 (선고 19830726). 원고가 취득 당일 제3자에게 매도한 별지 제1목록 (3)건물의 취득등기는 부동산매매업 수행을 위한 것이지 법인·지점 업무에 직접 사용하기 위한 취득등기가 아니라는 원심을 지지했다. 설립 등 이후 등기도 직접 업무에 사용하기 위한 등기에 한해 중과대상이라는 원심 해석을 정당하다고 보았다. 계기(설립·지점설치·전입)의 일자와 내용은 판결문에 특정되지 않았다. -/
def «82누293-1» : Facts := { date := 19830726, tax := some .registration, trigger := some .branch, inMetro := some true, related := some false }

/-- 82누293-2 (선고 19830726). 원고는 대지지분과 건물 일부를 매수하여 1979. 5. 22. 대지지분 이전등기를 했는데, 건물 3,440.46평 중 422.09평, 2,953.12평 중 1,179.34평만 청량리지점 등 지점 사무소로 쓰고 나머지는 분양·보유했다. 원심은 지점 사용 면적비율에 상응하는 대지지분만 중과대상이라 했으나, 대법원은 건물의 주된 사용목적이 고정재산 용도가 아니므 -/
def «82누293-2» : Facts := { date := 19790522, tax := some .registration, trigger := some .branch, inMetro := some true, related := some false }

/-- 82누371-1 (선고 19830726). 원고는 1978. 11. 21. 설립되어 1979. 4. 9. 서울특별시로부터 토지를 매수하고 1980. 5. 27. 이전등기를 했으며, 같은 해 10. 28. 본점사무소를 그 지상 신축건물로 이전했다. 서울시 방침 호응 및 분양 목적 일시 등기라는 원고 주장을 배척하고 설립 후 5년 이내 취득등기로서 중과대상이라 한 원심을 지지했다. -/
def «82누371-1» : Facts := { date := 19800527, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, within5y := some true, related := some true }

/-- 82누371-2 (선고 19830726). 지하 2층·지상 5층 건물을 신축하여 1980. 9. 25. 보존등기하고 1980. 10. 28. 본점사무소를 그 건물로 이전했다. 분양 목적 일시 등기라는 주장을 배척하고 설립 후 5년 이내 부동산등기로서 중과대상이라 한 원심을 지지했다. -/
def «82누371-2» : Facts := { date := 19800925, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, within5y := some true, related := some true }

/-- 82누418-1 (선고 19831122). 상호신용금고인 원고가 근저당권 실행 경매에서 부동산을 경락하여 1981. 5. 22. 이전등기를 하고 같은 해 7. 30. 제3자에게 매도했다. 불량채권 회수 방편으로 일시 취득한 것이지 업무에 직접 사용하기 위한 취득등기가 아니므로 중과처분이 위법하다는 원심을 지지했다. 설립 일자는 판결문에 없다. -/
def «82누418-1» : Facts := { date := 19810522, tax := some .registration, trigger := some .establishment, inMetro := some true, related := some false }

/-- 84누3-1 (선고 19840529). 원고는 1982. 3. 8. 부산 부산진구에 서면지점을 설치했고, 그 전인 1982. 2. 20., 2. 23., 3. 3. 지점장·차장 사택용 아파트 3채를 매수하여 각 그날 이전등기를 했다(설치 이전 취득이라 within_5y는 null). 사택은 업무수행상 직접·간접으로 소요되어 계속 사용되는 부동산이므로 중과대상이라 한 원심을 지지하고, 시행령 제1 -/
def «84누3-1» : Facts := { date := 19820220, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true, related := some true }

/-- 83누357-1 (선고 19840612). 원심은 임직원 주거용 부동산은 직접 업무에 사용하는 고정재산이 아니라며 중과처분을 취소했으나, 대법원은 임직원 주거용 부동산도 목적사업 수행에 필요적으로 소요되는 고정재산이므로 분사무소 이전 후 5년 이내의 이전등기는 중과대상이라며 파기환송했다. 원고는 사단법인 미국선급협회이고 피고는 부산직할시 서구청장이며, 일자는 판결문에 없다. -/
def «83누357-1» : Facts := { date := 19840612, tax := some .registration, trigger := some .relocation, inMetro := some true, recognized := some true, within5y := some true, related := some true }

/-- 84누238-1 (선고 19840925). 시행령 제102조 제4항은 '대도시외의 법인의 대도시내 전입'을 '당해 대도시 외에서 당해 대도시 내로의 전입'으로 풀이한 것으로 유효하므로, 서울에 본점을 둔 원고가 부산으로 본점을 전입한 것은 중과대상이라 한 원심을 지지했다. 1972. 1. 1. 전 설립 법인도 제138조 시행 후 본점 전입 등기를 하면 부칙 제5항에 따라 중과대상이고, 주택건설사업자 -/
def «84누238-1» : Facts := { date := 19840925, tax := some .registration, trigger := some .relocation, inMetro := some true, recognized := some true, excludedIndustry := some false }

/-- 84누214-1 (선고 19841211). 원고는 1975. 6. 5. 부산직할시에 지점을 설치하고 지점 차장 사택용 아파트 2가구를 매입하여 1980. 1. 11. 이전등기를 했다. 원심은 사택이 업무에 직접 사용되는 고정재산이 아니라며 중과처분을 취소했으나, 대법원은 직원용 사택은 복리후생·인사관리를 위해 계속적·고정적으로 제공하는 것으로서 직접 업무에 사용하는 고정재산이므로 중과대상이라며 파기 -/
def «84누214-1» : Facts := { date := 19800111, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true, within5y := some true, related := some true }

/-- 84누66-1 (선고 19841211). 원고는 1980. 3. 15. 본점을 거제군에서 서울 중구로 이전(같은 해 11. 26. 동대문구로 재이전)하고, 상가·사무실 신축 분양 목적으로 1982. 8. 31. 토지를 매수하여 1982. 9. 10. 이전등기를 했다. 1981. 12. 31. 개정 시행령상 전입 후 5년 이내 사업용에 공하기 위한 부동산 등기는 주택건설업자의 직접 주택건설용 토지만 -/
def «84누66-1» : Facts := { date := 19820910, tax := some .registration, trigger := some .relocation, inMetro := some true, recognized := some true, within5y := some true, related := some false, excludedIndustry := some false }

/-- 84누676-1 (선고 19850409). 원고(미국 법인)는 1974. 9. 17. 서울에 분사무소를 설치·운영하다가 1976. 11. 15. 부산으로 분사무소를 이전하고 같은 해 12. 23. 그 등기를 했다. 등기 정정을 위한 형식적 절차였다는 주장을 배척한 원심 사실인정을 유지하고, 다른 대도시에서 당해 대도시로의 전입도 제3호의 대도시내 전입에 포함된다고 하여 상고를 기각했다. 문제된 부동 -/
def «84누676-1» : Facts := { date := 19850409, tax := some .registration, trigger := some .relocation, inMetro := some true, recognized := some true }

/-- 84누687-1 (선고 19850423). 경기도 화성군에 본점을 둔 원고는 1978. 7. 23.부터 서울 중구에 영업부·무역부 등을 둔 서울사무소를 운영하다가 1982. 2. 18. 서울 중구 장충동 토지·건물을 취득하여 2. 25. 이전등기를 하고 4·5층에 서울사무소를 입주시키고 1~3층은 임대했다. 서울사무소는 명칭과 관계없이 분사무소에 해당하고, 그 설치 후 5년 이내 취득한 직접 업무용 -/
def «84누687-1» : Facts := { date := 19820225, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true, within5y := some true, related := some true }

/-- 85누1-1 (선고 19850514). 시행령 제102조 제4항이 '당해 대도시 외 법인의 당해 대도시 내 전입'으로 정한 것은 모법 취지에 부합한다고 보고, 주택건설사업은 당시 시행령(1984. 4. 6. 개정 전) 제101조 제1항의 중과 적용제외 업종이 아니며 시행령 제102조 제1항(공장 범위)은 증자등기에 적용되지 않는다는 원심을 지지했다. 중과 대상은 부동산등기가 아니라 본점 전입 후 -/
def «85누1-1» : Facts := { date := 19850514, tax := some .registration, trigger := some .relocation, inMetro := some true, recognized := some true, excludedIndustry := some false }

/-- 84누444-1 (선고 19851022). 원고가 기존 실 공장의 용지·건물·기계 등 시설물 일체를 포괄 승계한 뒤 피혁제조·신발봉제로 업종변경했다. 시행령 제84조의2 제2항·시행규칙 제47조 제7호·제8호(등록세에 준용)에 따라 공장의 승계취득·업종변경은 공장 신·증설에서 제외되므로 중과대상이 아니다. 과세처분을 취소한 원심을 지지했다. trigger 'other'는 공장 신·증설(제4호). -/
def «84누444-1» : Facts := { date := 19820427, tax := some .registration, trigger := some .other, inMetro := some true, recognized := some false }

/-- 85누636-1 (선고 19851126). 원고는 1976. 서울지점을 설치한 뒤 수차 이전하다가 1982.12.18 영등포 대지·건물을 매수해 지점이전절차와 이전등기를 마쳤고, 매도인의 명도 지연으로 종전 화양동 지점을 1983.10.10까지 임시 사용했다. 이는 지점이전에 따른 등기이지 지점설치에 따른 등기가 아니어서 제3호 중과대상이 아니라는 원심을 지지했다. 1982.12.18이 매수일인지  -/
def «85누636-1» : Facts := { date := 19821218, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some false, within5y := some false }

/-- 85누630-1 (선고 19860121). 원고가 근저당권을 설정하고 금전을 대여했다가 채무불이행으로 경락취득한 부동산은 불량채권 회수를 위한 것으로 사업에 사용하기 위하여 취득한 것이 아니므로 등록세 중과대상이 아니라는 원심을 지지했다. 설립일·취득일 등 날짜는 판결문에 없다. -/
def «85누630-1» : Facts := { date := 19860121, tax := some .registration, trigger := some .establishment, related := some false }

/-- 85누628-1 (선고 19860211). 개정 전 시행령 제102조 제2항은 설립 등 이후 5년 이내 '사업에 사용하기 위하여' 취득하는 일체의 부동산등기(비업무용 토지 포함)를 중과대상으로 하므로, 사업 사용 목적 없이 담보권 실행으로 일시 취득한 부동산은 대상이 아니다. 원심을 지지했다. 날짜 사실은 판결문에 없다. -/
def «85누628-1» : Facts := { date := 19860211, tax := some .registration, trigger := some .establishment, related := some false }

/-- 84누256-1 (선고 19860225). 당시 시행령 규정 방식상 제3호의 부동산등기는 제4호의 공장 신·증설에 따른 부동산등기를 제외한 것을 가리키고, 공장의 승계취득은 제4호의 공장 신·증설에서 제외되므로 중과대상이 아니라는 원심을 지지했다. 소론 판례(제3호 부동산으로 '공장' 예시)는 저촉되지 않는다고 했다. 사실관계(날짜·소재지)는 판결문에 거의 없다. -/
def «84누256-1» : Facts := { date := 19860225, tax := some .registration, trigger := some .other, recognized := some false }

/-- 85누659-1 (선고 19860311). 원고가 1983.1.27~1984.6.8 사이 부동산을 담보로 어음할인 대여를 했다가 담보권 실행으로 소유권을 취득했으나, 업무 사용 목적이 아니라 불량채권 회수 방편의 일시취득이므로 중과대상이 아니라는 원심을 지지했다. 소유권 취득일·설립일은 판결문에 없다. -/
def «85누659-1» : Facts := { date := 19860311, tax := some .registration, trigger := some .establishment, related := some false }

/-- 83누596-1 (선고 19860624). 부동산임대업 법인인 원고가 1980.2.1 본점을 성남에서 서울 성북구로 이전하고 1982.8.5 임대업에 제공하려고 토지 3필지를 매수·이전등기했다. 전입 후 5년 내 사업용 취득이므로 중과대상이라는 원심을 지지했고, 취득 부동산의 임대 여부는 무관하다고 했다. 제외는 주택건설촉진법상 등록 주택건설업자의 주택건설용 토지뿐이다. -/
def «83누596-1» : Facts := { date := 19820805, tax := some .registration, trigger := some .relocation, inMetro := some true, recognized := some true, within5y := some true, related := some true, excludedIndustry := some false }

/-- 85누658-1 (선고 19860722). 85누630과 같은 법리로, 저당권 실행에 의한 경락취득은 불량채권 회수를 위한 것으로 사업에 사용하기 위한 취득이 아니어서 중과대상이 아니라는 원심을 지지했다. 날짜 사실은 판결문에 없다. -/
def «85누658-1» : Facts := { date := 19860722, tax := some .registration, trigger := some .establishment, related := some false }

/-- 85누629-1 (선고 19861028). 85누659를 인용하여, 사업 사용 목적 없이 담보권 실행으로 일시 취득한 부동산 등기는 중과대상이 아니라는 원심을 지지했다. 날짜 사실은 판결문에 없다. -/
def «85누629-1» : Facts := { date := 19861028, tax := some .registration, trigger := some .establishment, related := some false }

/-- 87누191-1 (선고 19870707). 개정 시행령 제102조 제2항은 설립 후 5년 내 업무용·비업무용, 사업용·비사업용 불문 일체의 부동산등기를 중과대상으로 하므로, 불량채권 회수 목적의 일시 경락취득도 개정 시행령 시행 후이고 설립 후 5년 내이면 중과대상이라는 원심을 지지했다. related_to_trigger true는 개정 시행령상 용도 불문 일체 등기에 해당한다는 의미. 날짜 사실은 -/
def «87누191-1» : Facts := { date := 19870707, tax := some .registration, trigger := some .establishment, within5y := some true, related := some false }

/-- 87누356-1 (선고 19870825). 원고는 1978.8.18 설립되어 서울에 본점을 두다가 1979.3.12 본점을 포천으로 이전하면서 종래 본점자리에 서울사무소를 두고 업무를 계속했다. 그날 서울지점 또는 분사무소를 설치한 것으로 보고, 그로부터 5년 내인 1984.3.7 서울사무소·사업장용 대지·건물을 취득·등기했으므로 중과가 정당하다는 원심을 지지했다. 기간 계산 잘못 주장도 배척했다. -/
def «87누356-1» : Facts := { date := 19840307, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true, within5y := some true, related := some true }

/-- 87누68-1 (선고 19871013). 원고는 1981.4.17 이 사건 부동산을 매수취득해 등록세를 납부하고 본점으로 쓰다가, 1985.6.24 계약이전명령에 따라 양수한 소외 금고 본점건물로 1985.7.2 본점을 옮기고 이 사건 부동산에 남문지점을 설치하는 변경등기를 했다. 이는 용도변경에 불과해 지점 설치에 따른 부동산취득등기가 아니라는 원심을 지지했다. event_date는 매수취득일. -/
def «87누68-1» : Facts := { date := 19810417, tax := some .registration, trigger := some .branch, recognized := some false, related := some false }

/-- 84누185-1 (선고 19880223). 원고는 1980.4.30 설립되어 1980.5.1 인천의 기존 양곡도정공장 토지·건물·기계·영업권을 포괄양수하고 종업원까지 인수한 뒤 1981.5.14 소유권이전등기를 마쳤고, 피고는 설립 후 5년 내 사업용 부동산으로 보아 제3호 후단으로 중과했다. 당시 시행령상 제3호는 제4호 공장 신·증설 관련 등기를 제외하고, 공장 승계취득은 제4호에서도 제외되므로 -/
def «84누185-1» : Facts := { date := 19810514, tax := some .registration, trigger := some .establishment, recognized := some true, within5y := some true }

/-- 87누772-1 (선고 19880322). 원고는 1983.5.2 설립되어 대구에 본점을 두고 1985.11.7 경락을 원인으로 소유권이전등기를 마쳤다. 개정 시행령(1985.8.26) 아래에서는 설립 후 5년 내 용도 불문 일체의 부동산등기가 중과대상이므로 일시적 채권회수 목적이어도 제외되지 않는다는 원심을 지지했다. 대구가 대도시라는 명시적 판시는 없어 in_metro null. -/
def «87누772-1» : Facts := { date := 19851107, tax := some .registration, trigger := some .establishment, recognized := some true, within5y := some true, related := some false }

/-- 87누881-1 (선고 19880322). 서울 종로에 본점을 둔 원고가 1984.7.3 도봉구에 건물을 축조해 1984.8.20 보존등기하고, 1984.10.12 3~5층을 사업장으로 예식장 영업허가를 얻어 직원 6명을 상주시키며 영업하고 나머지는 임대했다. 예식장은 지점에 해당하고, 설치 전 취득 등기는 사업 사용 여부를 불문하므로 건물 전체가 지점 설치에 따른 중과대상이라는 원심을 지지했다.  -/
def «87누881-1» : Facts := { date := 19840820, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true, related := some true }

/-- 88누3031-1 (선고 19880614). 법인이 대도시 내 지점 설치 후 5년 내 취득하는 일체의 부동산등기는 중과대상이라는 종전 견해(87누531, 87누191)를 유지하고 변경할 필요가 없다며 원심을 지지했다. 구체적 사실관계·날짜는 판결문에 없다. -/
def «88누3031-1» : Facts := { date := 19880614, tax := some .registration, trigger := some .branch, within5y := some true }

/-- 87누1001-1 (선고 19881011). 시행령 제101조 제1항 제3호에 따른 중과 제외는 외국인투자기업이 제조업을 영위하며 그 제조업에 사용하기 위해 취득한 부동산 등기에 한정된다. 식품제조판매업 외국인투자기업인 원고가 직매장용으로 취득·사용하는 대지·건물은 제외 대상이 아니라는 원심을 지지했다. excluded_industry false는 제외 범위(제조업용)에 해당하지 않는다는 의미. 중과 -/
def «87누1001-1» : Facts := { date := 19881011, tax := some .registration, excludedIndustry := some false }

/-- 87누556-1 (선고 19890131). 원고는 1976.12.7 부산지점을 설치하고 1982.9.11 지점 사옥용 건물을 신축해 1982.12.20 보존등기했으며, 1985.8.20 설치된 부산신용조사센타가 2층을 사용하자 피고가 그 부분을 지점 설치에 따른 등기로 중과했다. 원심은 처분을 유지했으나, 대법원은 건물이 센타 설치와 무관하게 취득된 이상 설치에 따른 등기가 아니라며 파기환송했다(대 -/
def «87누556-1» : Facts := { date := 19821220, tax := some .registration, trigger := some .branch, recognized := some true, related := some false }

/-- 88누6955-1 (선고 19890425). 구 시행령 제101조 제3호의 외국인투자기업에는 외자도입법 제12조에 따라 등록을 마친 기업뿐 아니라 제7조 제1항에 따라 투자인가를 받은 기업도 포함된다. 투자인가를 받았으나 등록하지 않았다는 이유로 중과세율을 적용한 처분이 위법하다는 원심을 지지했다. 등기 대상·날짜는 판결문에 없다. excluded_industry는 업종이 아닌 기업 유형 배제를 이  -/
def «88누6955-1» : Facts := { date := 19890425, tax := some .registration, excludedIndustry := some true }

/-- 88누7149-1 (선고 19890627). 원고(개인)가 1982.3.8 폐업한 섬유공장의 대지·건물만 기계시설 없이 경락취득하고 밸브제조공장을 옮겨왔다. 공장 승계취득은 토지·건축물·생산설비(기계설비 포함) 모두의 포괄양수를 말하므로 동력장치만 양수한 것은 승계취득이 아니고, 승계취득이 아닌 이상 업종변경 제외도 적용되지 않는다는 원심을 지지했다. 취득세·등록세 모두 관련되어 tax null, t -/
def «88누7149-1» : Facts := { date := 19820308, trigger := some .other, recognized := some true }

/-- 89누466-1 (선고 19890627). 1987.9.29 재무부장관의 계약이전결정에 따라 원고가 소외 금고의 권리의무를 승계하고 그 본점을 원고 소공동지점으로 유지하기로 하여 지점설치등기 후 부지·건물 소유권이전등기를 했다. 이는 새 사무실 설치가 아니라 기존 사무실의 소속만 바꾼 것이어서 인구집중억제 취지에 반하지 않으므로 중과대상이 아니라는 원심을 지지했다. 합병 승계 예외 규정에 의한 판단 -/
def «89누466-1» : Facts := { date := 19890627, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some false }

/-- 89누978-1 (선고 19890912). 원고의 직매장은 1978.1.16부터 본점 영업3과 소관 부서로 본점과 함께 이전되었으나 1987.7.1 본점이 서울 종로구로 이전해 분리되면서 별도 사업자등록을 받았다. 직매장은 1987.7.1 비로소 지점으로 설치되었고 그로부터 5년 내 이 사건 부동산을 취득·등기했으므로 중과대상이라는 원심을 지지했다. 취득일은 판결문에 없다. -/
def «89누978-1» : Facts := { date := 19890912, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true, within5y := some true }

/-- 88누9527-1 (선고 19900123). 88누6955를 따라 외자도입법 제7조 투자인가를 받은 기업도 중과배제 외국인투자기업에 포함되므로, 등록 미필을 이유로 법인설립·증자등기에 중과세율을 적용한 처분이 위법하다는 원심을 지지했다. 문제된 것은 부동산등기가 아닌 법인설립·증자등기임. 날짜는 판결문에 없다. -/
def «88누9527-1» : Facts := { date := 19900123, tax := some .registration, trigger := some .establishment, excludedIndustry := some true }

/-- 89누7207-1 (선고 19900213). 1967.7.26 대도시 내 본점으로 설립된 원고가 시계제조업을 폐업하고 부동산임대업을 위해 이 사건 부동산을 매수, 1986.7.1 취득등기 후 본점을 그곳으로 이전해 임직원이 상주했고 종전 본점에는 인적·물적 설비가 없었다(지점설치등기는 확정판결로 말소). 사실상 대도시 내 본점 이전이지 새 지점 설치가 아니어서 중과처분이 위법하다는 원심을 지지했다. -/
def «89누7207-1» : Facts := { date := 19860701, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some false }

/-- 90누127-1 (선고 19900928). 원고는 1980.6.30 한남동 지점(주유소)을 설치했으나 1983.6.30 임차기간 만료로 폐업·명도하고 직원 일부를 화양동 연락사무소(1983.1.1부터 운영)로 전보했으며, 1985.12.26 형식상 지점이전등기를 거쳐 1986.10.13 이 사건 대지·건물을 매수해 오천주유소를 열었다. 한남동 지점은 폐쇄·소멸해 이전으로 볼 수 없고, 화양동 연락사 -/
def «90누127-1» : Facts := { date := 19861013, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true, within5y := some true }

/-- 91누5815-1 (선고 19920121). 원고가 1988.6.4 서울 노원구 상가건물을 매수해 1988.8.4 이전등기하고, 1988.6.27 지점을 설치·사업자등록, 6.28 지점설치등기를 했다. 원심은 중과처분을 유지했으나, 지점은 등록만으로 부족하고 실질적으로 인적·물적 설비를 갖춘 계속적 사업장이어야 하는데 이를 부정하는 취지의 복명서·증언을 원심이 판단하지 않았다며 증거가치 판단 잘못으로 -/
def «91누5815-1» : Facts := { date := 19880804, tax := some .registration, trigger := some .branch, inMetro := some true, within5y := some true }

/-- 91누10619-1 (선고 19920512). 원고 은행이 1990.3.8. 부동산 취득등기 후 같은 해 6.11. 지점 설립등기, 6.14. 인적·물적시설을 갖추어 영업개시·사업자등록. 대법원은 중과요건이 '대도시 내 부동산등기 + 이후 지점설치' 2가지이고 지점 설치 시에 납세의무가 성립한다는 원심 판시를 정당하다고 함(원고는 6.14. 중과세액을 자진납부). -/
def «91누10619-1» : Facts := { date := 19900308, tax := some .registration, trigger := some .branch, recognized := some true, related := some true }

/-- 92누12742-1 (선고 19930525). 원고가 1990.9.19. 영업양수도계약으로 소외 회사 항업부문을 양수하면서 그 서울지점이 쓰던 부동산을 취득하고 지점 사무실을 원고 분사무소로 유지한 것은 새 사무실 설치가 아니라 소속만 바꾼 것이어서 '대도시 내 지점설치 이후의 부동산등기'에 해당하지 않는다는 원심을 지지. -/
def «92누12742-1» : Facts := { date := 19930525, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some false }

/-- 92누10548-1 (선고 19930608). 원고 법인은 시행령 개정 후인 1989.1.19. 설립등기, 개정 당시에는 개인 명의 사업계획승인만 있고 건축허가도 없었음. 부칙 제5조는 준공·영업중이거나 착공하여 건설중인 경우로 한정된다고 보아 적용대상이 아니라는 원심을 지지(중과 유지). -/
def «92누10548-1» : Facts := { date := 19930608, tax := some .registration, trigger := some .establishment, recognized := some true, excludedIndustry := some false }

/-- 92누10029-1 (선고 19930611). 전산실은 100명이 상주하나 본사 1개 부서로서 독자 회계기능·대외거래가 없고 별도 사업자등록도 없어 지점이 아니므로 취득등기는 중과요건을 못 갖춤. 부동산임대사업장 설치 주장도 증거 없어 배척. 원심 지지. -/
def «92누10029-1» : Facts := { date := 19930611, tax := some .registration, trigger := some .branch, recognized := some false }

/-- 93누15113-2 (선고 19931123). 원고가 호텔 인접 제1, 2부동산을 1988.5.17. 및 9.30. 취득해 종업원 기숙사·식당으로 계속 사용. 관광호텔업 수행에 필요한 고정재산적 부동산이므로 호텔 구역 밖이어도 중과 제외라는 원심을 지지(피고 상고기각). 설립 시기 등 중과 계기 사실은 판결문에 없음. -/
def «93누15113-2» : Facts := { date := 19880517, tax := some .registration, inMetro := some true, excludedIndustry := some true, directUse := some true }

/-- 93누17690-1 (선고 19940322). 동두천 본점 회사가 1992.1.23. 이전촉진권역 내 부동산을 취득해 본점 경리부(직원 8명)가 수출·은행업무 연락사무소로 사용. 원심은 본점 사업용 부동산이 아니라 했으나, 대법원은 본점 소재지에 제한이 없으므로 본점 사업용 부동산 취득으로 중과대상이라 하여 파기환송. 계기는 구법상 '본점 사업용 부동산 취득'(신·증축 한정 아님)이어서 trigger= -/
def «93누17690-1» : Facts := { date := 19920123, tax := some .acquisition, trigger := some .other, inMetro := some true, recognized := some true, related := some true }

/-- 93누22135-1 (선고 19940510). 원고는 1987~1990 토지 확보, 백화점 건물 1991.11.18. 보존등기, 1991.12.1. 사업자등록으로 지점 설치, 1992.6.24. 원고 명의 대규모소매점개설허가를 받아 독자 경영. 등기 선행 시 1년 유예기간은 지점설치일부터 기산하므로 기간 내 도·소매업에 직접 사용하여 중과 제외. 원심 결론 지지(설시 일부 미흡은 결과 영향 없음). -/
def «93누22135-1» : Facts := { date := 19911118, tax := some .registration, trigger := some .branch, recognized := some true, related := some true, excludedIndustry := some true, directUse := some true }

/-- 95누2395-1 (선고 19950616). 등록 주택건설사업자인 원고가 1992.8.10. 취득한 토지 일부를 1993.1.20. 인접 토지와 교환하고 1993.3.14. 주택건설에 착수. 실질은 원래 토지 위 착공과 같아 중과 배제된다는 원심을 지지. -/
def «95누2395-1» : Facts := { date := 19920810, tax := some .registration, excludedIndustry := some true, directUse := some true }

/-- 95누14855-1 (선고 19960726). 원고는 1992.11.3. 서울을 본점으로 설립, 1994.4.15. 경락 원인 소유권이전등기. 업무 관련 일시적 등기라도 설립 후 5년 내 일체의 부동산등기로 중과대상이고, 직원 착오 주장 배척 및 실제 취득의사 여부는 무관하다는 원심 지지. -/
def «95누14855-1» : Facts := { date := 19940415, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, within5y := some true, related := some true }

/-- 96누2880-1 (선고 19960823). 원고가 토지를 취득해 공장·창고를 신축, 1994.1.9. 소외 회사에 임대(소외 회사는 1994.3.4. 공장등록, 종업원 41명). 생산설비를 갖춘 공장에 해당하고, 타인 부동산을 임차해 공장을 운영하던 자가 제3자 부동산을 새로 임차해 이전한 것은 소유자에 대한 관계에서 중과 제외 공장이전이 아니라는 원심 지지. 계기는 '대도시 내 공장 신설'(tri -/
def «96누2880-1» : Facts := { date := 19960823, tax := some .acquisition, trigger := some .other, recognized := some true }

/-- 95누13623-1 (선고 19961015). 원고는 1987.2.3. 대도시인 인천시에서 설립, 1991.5.9. 및 7.8. 토지 취득등기. 원심은 등기 당시 도시형업종 공장용으로 사용한 증거가 없다며 배척했으나, 대법원은 취득 목적이 도시형업종 공장 신·증설이면 족하고 등기 당시 사용은 요하지 않는다며 취득 목적을 심리하라고 파기환송(중과 제외 방향). -/
def «95누13623-1» : Facts := { date := 19910509, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, within5y := some true }

/-- 96누358-1 (선고 19970228). 원고는 1991.8.8. 오산시에 설립, 1992.12.30. 부동산 취득·12.31. 이전등기. 창업중소기업 감면 대상이라는 원심 판단은 옳으나, 대도시 내 소재하는 이상 감면액은 중과세율(일반세율 5배) 세액의 50%라고 보아 전부 취소한 원심을 파기환송. -/
def «96누358-1» : Facts := { date := 19921231, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, within5y := some true, excludedIndustry := some false }

/-- 96누17943-1 (선고 19970328). 매장면적 552.38㎡에 불과한 건물은 근대적 시설을 갖추었더라도 도·소매업진흥법상 대규모 소매점이 아니어서 중과 제외 업종이 아니라는 원심 지지. -/
def «96누17943-1» : Facts := { date := 19970328, tax := some .registration, excludedIndustry := some false }

/-- 97누9253-1 (선고 19971014). 원고는 1994.8.10. 매수·9.23. 이전등기, 1995.1.16. 사업자등록, 1.20. 건물 1층 33.26㎡에 판매점 개설. 원심은 판매점이 지점이므로 중과대상이라 했으나, 대법원은 임대업용으로 취득하고 명도 지연 부분을 한시적으로 판매점으로 썼다는 원고 주장이 사실이면 관련성이 없으므로 그 증거를 심리하라며 원고 패소부분 파기환송. -/
def «97누9253-1» : Facts := { date := 19940923, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true }

/-- 97누7899-1 (선고 19971111). 원고는 1989.3.3. 부산에서 설립, 1992.3.19. 토지 취득등기, 1993.12.28. 공동주택·복리시설 보존등기. 중과대상을 고정자산 등기로 한정할 수 없고 시행령 제102조 제2항은 위임범위 내이며 법인 대도시 중과는 위헌 아니라고 하여 원고 주장 배척. -/
def «97누7899-1» : Facts := { date := 19920319, tax := some .registration, trigger := some .establishment, recognized := some true, within5y := some true, related := some false }

/-- 97누7899-2 (선고 19971111). 피고는 공동주택과 주택단지 필수 복리시설(구매시설·생활시설)을 제외한 나머지(교육연구·의료·근린생활시설 등)를 중과. 필수 복리시설 외의 시설은 사업승인을 받았어도 주택건설용 부동산이 아니라며 원고 주장을 배척한 결론 지지. -/
def «97누7899-2» : Facts := { date := 19931228, tax := some .registration, trigger := some .establishment, recognized := some true, within5y := some true, related := some false, excludedIndustry := some false }

/-- 96누10539-1 (선고 19971128). 원고 보험회사의 주례영업소는 부가가치세법·법인세법상 사업자등록을 하지 않았음. 부가세 면제사업자라도 법인세법상 등록이 가능한 이상 사업자등록은 지점 요건이므로 지점이 아님. 등록 없이 지점으로 본 원심을 파기환송. -/
def «96누10539-1» : Facts := { date := 19971128, tax := some .registration, trigger := some .branch, recognized := some false }

/-- 97누7851-3 (선고 19971212). 나이트클럽·사우나 등은 관광진흥법상 사업계획변경승인을 받은 호텔 부대시설로 관광호텔시설의 일부이므로 다른 업종 겸용 부분이 아니어서 중과대상이 아니라는 원심 지지(피고 상고 제2점 기각). -/
def «97누7851-3» : Facts := { date := 19971212, tax := some .registration, excludedIndustry := some true, directUse := some true }

/-- 98두2737-1 (선고 19980424). 칠곡 본점 원고가 1993.7.22. 대구 토지 취득·이전등기, 1994.10.20. 사업자등록, 1994.12.6. 건물 보존등기. 유류 구입·가격결정·판매·세금을 원고가 직접 하고 위탁회사 종업원이 원고 지휘·감독하에 관리하므로 실질적으로 원고 지점이라 하여 중과처분 적법이라는 원심 지지. 중과된 등기가 토지·건물 중 어느 것인지 특정 안 됨. -/
def «98두2737-1» : Facts := { date := 19980424, tax := some .registration, trigger := some .branch, recognized := some true }

/-- 97누5121-2 (선고 19981127). 원고는 1990.2.9. 대도시 내에서 주택건설업 목적으로 설립, 1990.6.13. 토지·건물 취득, 8.8. 이전등기. 3년(4년) 내 착공하지 못했고 건축심의 반려 후 보완하지 않고 방치했으므로 정당한 사유 없어 중과 정당하다는 원심 지지. 원고의 주택건설사업자 등록 여부는 판결문에 명시 없음. -/
def «97누5121-2» : Facts := { date := 19900808, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, within5y := some true, related := some true, directUse := some false, justifiable := some false }

/-- 97누3132-3 (선고 19990224). 원고는 1990.3.19. 대도시 내에서 주택건설업 목적으로 설립, 1990.11.13. 토지 취득(등기). 3년 내 착공하지 못한 데 정당한 사유 없고, 시행령 제102조 제2항은 위임범위 내·합헌, 취득세 중과와 취지가 달라 이중과세 아님. 원고 상고 기각. 주택건설사업자 등록 여부는 판결문에 명시 없음. -/
def «97누3132-3» : Facts := { date := 19901113, tax := some .registration, trigger := some .establishment, inMetro := some true, recognized := some true, within5y := some true, related := some true, directUse := some false, justifiable := some false }

/-- 98두1673-1 (선고 19990326). 원고는 1990.2.5. 수원보상사무소를 별도 사업자등록하여 이전, 1993.7.19. 신축 건물 8층·9층 일부로 이전, 1993.8.10. 보존등기. 원심은 수원지점 자금으로 신축했고 인구유입 효과가 없다며 취소했으나, 대법원은 설치 후 5년 내 등기로 그 사용부분은 중과대상이고 자금계정은 내부 문제, 입법목적 배치 여부로 적용을 달리할 수 없다며 파기 -/
def «98두1673-1» : Facts := { date := 19930810, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true, within5y := some true, related := some true }

/-- 99두3188-1 (선고 19990511). 원고는 1992.8.21. 경락, 1993.1.29. 이전등기, 1993.9.22. 지점설치등기, 1993.10.13. 사업자등록(개업 1993.9.17.). 영업 2과 직원이 상주하며 판매 등 영업활동을 하고 사무실을 갖추었으므로 단순 제조·가공장소가 아닌 지점이라는 원심 지지. -/
def «99두3188-1» : Facts := { date := 19930129, tax := some .registration, trigger := some .branch, recognized := some true }

/-- 98두11786-1 (선고 19990514). 원고는 1995.4.6. 본점을 설비 없는 수원 식당으로 이전, 1995.9.12. 고양 관광호텔 낙찰, 10.10. 지점설치등기, 10.25. 이전등기. 원심은 사실상 본점 이전이라 중과요건 결여로 보았으나, 대법원은 사실상 본점 이전은 종전 본점을 폐쇄하고 설비를 철수·이전한 경우여야 하므로 해당하지 않는다며 파기환송. -/
def «98두11786-1» : Facts := { date := 19951025, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true, related := some true }

/-- 98두10462-1 (선고 19991126). 원고 은행이 시장개설허가를 얻은 아파트상가 101호에 도봉지점을 설치한 뒤 5년 내 분양받아 이전등기. 제외 업종은 개설허가를 받은 자 또는 그 지위 승계자에 국한되고 분양받아 영업하는 경우는 포함되지 않는다는 원심 지지. -/
def «98두10462-1» : Facts := { date := 19991126, tax := some .registration, trigger := some .branch, inMetro := some true, recognized := some true, within5y := some true, excludedIndustry := some false }

theorem «79누73-1_ok» : calibrated «79누73-1» = notHeavy := by decide
theorem «80누98-1_ok» : calibrated «80누98-1» = notHeavy := by decide
theorem «80누99-1_ok» : calibrated «80누99-1» = heavy := by decide
theorem «82누42-1_ok» : calibrated «82누42-1» = notHeavy := by decide
theorem «82누132-1_ok» : calibrated «82누132-1» = heavy := by decide
theorem «82누321-1_ok» : calibrated «82누321-1» = notHeavy := by decide
theorem «81누189-1_ok» : calibrated «81누189-1» = notHeavy := by decide
theorem «82누498-1_ok» : calibrated «82누498-1» = heavy := by decide
theorem «82누293-1_ok» : calibrated «82누293-1» = notHeavy := by decide
theorem «82누293-2_ok» : calibrated «82누293-2» = notHeavy := by decide
theorem «82누371-1_ok» : calibrated «82누371-1» = heavy := by decide
theorem «82누371-2_ok» : calibrated «82누371-2» = heavy := by decide
theorem «82누418-1_ok» : calibrated «82누418-1» = notHeavy := by decide
theorem «84누3-1_ok» : calibrated «84누3-1» = heavy := by decide
theorem «83누357-1_ok» : calibrated «83누357-1» = heavy := by decide
theorem «84누238-1_ok» : calibrated «84누238-1» = heavy := by decide
theorem «84누214-1_ok» : calibrated «84누214-1» = heavy := by decide
theorem «84누66-1_fail» : calibrated «84누66-1» ≠ heavy := by decide
theorem «84누676-1_ok» : calibrated «84누676-1» = heavy := by decide
theorem «84누687-1_ok» : calibrated «84누687-1» = heavy := by decide
theorem «85누1-1_ok» : calibrated «85누1-1» = heavy := by decide
theorem «84누444-1_ok» : calibrated «84누444-1» = notHeavy := by decide
theorem «85누636-1_ok» : calibrated «85누636-1» = notHeavy := by decide
theorem «85누630-1_ok» : calibrated «85누630-1» = notHeavy := by decide
theorem «85누628-1_ok» : calibrated «85누628-1» = notHeavy := by decide
theorem «84누256-1_ok» : calibrated «84누256-1» = notHeavy := by decide
theorem «85누659-1_ok» : calibrated «85누659-1» = notHeavy := by decide
theorem «83누596-1_ok» : calibrated «83누596-1» = heavy := by decide
theorem «85누658-1_ok» : calibrated «85누658-1» = notHeavy := by decide
theorem «85누629-1_ok» : calibrated «85누629-1» = notHeavy := by decide
theorem «87누191-1_fail» : calibrated «87누191-1» ≠ heavy := by decide
theorem «87누356-1_ok» : calibrated «87누356-1» = heavy := by decide
theorem «87누68-1_ok» : calibrated «87누68-1» = notHeavy := by decide
theorem «84누185-1_fail» : calibrated «84누185-1» ≠ notHeavy := by decide
theorem «87누772-1_fail» : calibrated «87누772-1» ≠ heavy := by decide
theorem «87누881-1_ok» : calibrated «87누881-1» = heavy := by decide
theorem «88누3031-1_ok» : calibrated «88누3031-1» = heavy := by decide
theorem «87누1001-1_ok» : calibrated «87누1001-1» = heavy := by decide
theorem «87누556-1_ok» : calibrated «87누556-1» = notHeavy := by decide
theorem «88누6955-1_ok» : calibrated «88누6955-1» = notHeavy := by decide
theorem «88누7149-1_ok» : calibrated «88누7149-1» = heavy := by decide
theorem «89누466-1_ok» : calibrated «89누466-1» = notHeavy := by decide
theorem «89누978-1_ok» : calibrated «89누978-1» = heavy := by decide
theorem «88누9527-1_ok» : calibrated «88누9527-1» = notHeavy := by decide
theorem «89누7207-1_ok» : calibrated «89누7207-1» = notHeavy := by decide
theorem «90누127-1_ok» : calibrated «90누127-1» = heavy := by decide
theorem «91누5815-1_fail» : calibrated «91누5815-1» ≠ undetermined := by decide
theorem «91누10619-1_ok» : calibrated «91누10619-1» = heavy := by decide
theorem «92누12742-1_ok» : calibrated «92누12742-1» = notHeavy := by decide
theorem «92누10548-1_ok» : calibrated «92누10548-1» = heavy := by decide
theorem «92누10029-1_ok» : calibrated «92누10029-1» = notHeavy := by decide
theorem «93누15113-2_ok» : calibrated «93누15113-2» = notHeavy := by decide
theorem «93누17690-1_ok» : calibrated «93누17690-1» = heavy := by decide
theorem «93누22135-1_ok» : calibrated «93누22135-1» = notHeavy := by decide
theorem «95누2395-1_ok» : calibrated «95누2395-1» = notHeavy := by decide
theorem «95누14855-1_ok» : calibrated «95누14855-1» = heavy := by decide
theorem «96누2880-1_ok» : calibrated «96누2880-1» = heavy := by decide
theorem «95누13623-1_fail» : calibrated «95누13623-1» ≠ undetermined := by decide
theorem «96누358-1_ok» : calibrated «96누358-1» = heavy := by decide
theorem «96누17943-1_ok» : calibrated «96누17943-1» = heavy := by decide
theorem «97누9253-1_fail» : calibrated «97누9253-1» ≠ undetermined := by decide
theorem «97누7899-1_fail» : calibrated «97누7899-1» ≠ heavy := by decide
theorem «97누7899-2_fail» : calibrated «97누7899-2» ≠ heavy := by decide
theorem «96누10539-1_ok» : calibrated «96누10539-1» = notHeavy := by decide
theorem «97누7851-3_ok» : calibrated «97누7851-3» = notHeavy := by decide
theorem «98두2737-1_ok» : calibrated «98두2737-1» = heavy := by decide
theorem «97누5121-2_ok» : calibrated «97누5121-2» = heavy := by decide
theorem «97누3132-3_ok» : calibrated «97누3132-3» = heavy := by decide
theorem «98두1673-1_ok» : calibrated «98두1673-1» = heavy := by decide
theorem «99두3188-1_ok» : calibrated «99두3188-1» = heavy := by decide
theorem «98두11786-1_ok» : calibrated «98두11786-1» = heavy := by decide
theorem «98두10462-1_ok» : calibrated «98두10462-1» = heavy := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «79누73-1_literal_fails» : literal «79누73-1» ≠ notHeavy := by decide
theorem «80누98-1_literal_fails» : literal «80누98-1» ≠ notHeavy := by decide
theorem «80누99-1_literal» : literal «80누99-1» = heavy := by decide
theorem «82누42-1_literal_fails» : literal «82누42-1» ≠ notHeavy := by decide
theorem «82누132-1_literal» : literal «82누132-1» = heavy := by decide
theorem «82누321-1_literal_fails» : literal «82누321-1» ≠ notHeavy := by decide
theorem «81누189-1_literal» : literal «81누189-1» = notHeavy := by decide
theorem «82누498-1_literal» : literal «82누498-1» = heavy := by decide
theorem «82누293-1_literal_fails» : literal «82누293-1» ≠ notHeavy := by decide
theorem «82누293-2_literal_fails» : literal «82누293-2» ≠ notHeavy := by decide
theorem «82누371-1_literal» : literal «82누371-1» = heavy := by decide
theorem «82누371-2_literal» : literal «82누371-2» = heavy := by decide
theorem «82누418-1_literal_fails» : literal «82누418-1» ≠ notHeavy := by decide
theorem «84누3-1_literal» : literal «84누3-1» = heavy := by decide
theorem «83누357-1_literal» : literal «83누357-1» = heavy := by decide
theorem «84누238-1_literal» : literal «84누238-1» = heavy := by decide
theorem «84누214-1_literal» : literal «84누214-1» = heavy := by decide
theorem «84누66-1_literal» : literal «84누66-1» = heavy := by decide
theorem «84누676-1_literal» : literal «84누676-1» = heavy := by decide
theorem «84누687-1_literal» : literal «84누687-1» = heavy := by decide
theorem «85누1-1_literal» : literal «85누1-1» = heavy := by decide
theorem «84누444-1_literal» : literal «84누444-1» = notHeavy := by decide
theorem «85누636-1_literal» : literal «85누636-1» = notHeavy := by decide
theorem «85누630-1_literal_fails» : literal «85누630-1» ≠ notHeavy := by decide
theorem «85누628-1_literal_fails» : literal «85누628-1» ≠ notHeavy := by decide
theorem «84누256-1_literal» : literal «84누256-1» = notHeavy := by decide
theorem «85누659-1_literal_fails» : literal «85누659-1» ≠ notHeavy := by decide
theorem «83누596-1_literal» : literal «83누596-1» = heavy := by decide
theorem «85누658-1_literal_fails» : literal «85누658-1» ≠ notHeavy := by decide
theorem «85누629-1_literal_fails» : literal «85누629-1» ≠ notHeavy := by decide
theorem «87누191-1_literal» : literal «87누191-1» = heavy := by decide
theorem «87누356-1_literal» : literal «87누356-1» = heavy := by decide
theorem «87누68-1_literal» : literal «87누68-1» = notHeavy := by decide
theorem «84누185-1_literal_fails» : literal «84누185-1» ≠ notHeavy := by decide
theorem «87누772-1_literal» : literal «87누772-1» = heavy := by decide
theorem «87누881-1_literal» : literal «87누881-1» = heavy := by decide
theorem «88누3031-1_literal» : literal «88누3031-1» = heavy := by decide
theorem «87누1001-1_literal» : literal «87누1001-1» = heavy := by decide
theorem «87누556-1_literal_fails» : literal «87누556-1» ≠ notHeavy := by decide
theorem «88누6955-1_literal» : literal «88누6955-1» = notHeavy := by decide
theorem «88누7149-1_literal» : literal «88누7149-1» = heavy := by decide
theorem «89누466-1_literal» : literal «89누466-1» = notHeavy := by decide
theorem «89누978-1_literal» : literal «89누978-1» = heavy := by decide
theorem «88누9527-1_literal» : literal «88누9527-1» = notHeavy := by decide
theorem «89누7207-1_literal» : literal «89누7207-1» = notHeavy := by decide
theorem «90누127-1_literal» : literal «90누127-1» = heavy := by decide
theorem «91누5815-1_literal_fails» : literal «91누5815-1» ≠ undetermined := by decide
theorem «91누10619-1_literal» : literal «91누10619-1» = heavy := by decide
theorem «92누12742-1_literal» : literal «92누12742-1» = notHeavy := by decide
theorem «92누10548-1_literal» : literal «92누10548-1» = heavy := by decide
theorem «92누10029-1_literal» : literal «92누10029-1» = notHeavy := by decide
theorem «93누15113-2_literal» : literal «93누15113-2» = notHeavy := by decide
theorem «93누17690-1_literal» : literal «93누17690-1» = heavy := by decide
theorem «93누22135-1_literal» : literal «93누22135-1» = notHeavy := by decide
theorem «95누2395-1_literal» : literal «95누2395-1» = notHeavy := by decide
theorem «95누14855-1_literal» : literal «95누14855-1» = heavy := by decide
theorem «96누2880-1_literal» : literal «96누2880-1» = heavy := by decide
theorem «95누13623-1_literal_fails» : literal «95누13623-1» ≠ undetermined := by decide
theorem «96누358-1_literal» : literal «96누358-1» = heavy := by decide
theorem «96누17943-1_literal» : literal «96누17943-1» = heavy := by decide
theorem «97누9253-1_literal_fails» : literal «97누9253-1» ≠ undetermined := by decide
theorem «97누7899-1_literal» : literal «97누7899-1» = heavy := by decide
theorem «97누7899-2_literal» : literal «97누7899-2» = heavy := by decide
theorem «96누10539-1_literal» : literal «96누10539-1» = notHeavy := by decide
theorem «97누7851-3_literal» : literal «97누7851-3» = notHeavy := by decide
theorem «98두2737-1_literal» : literal «98두2737-1» = heavy := by decide
theorem «97누5121-2_literal» : literal «97누5121-2» = heavy := by decide
theorem «97누3132-3_literal» : literal «97누3132-3» = heavy := by decide
theorem «98두1673-1_literal» : literal «98두1673-1» = heavy := by decide
theorem «99두3188-1_literal» : literal «99두3188-1» = heavy := by decide
theorem «98두11786-1_literal» : literal «98두11786-1» = heavy := by decide
theorem «98두10462-1_literal» : literal «98두10462-1» = heavy := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("79누73-1", «79누73-1», notHeavy),
  ("80누98-1", «80누98-1», notHeavy),
  ("80누99-1", «80누99-1», heavy),
  ("82누42-1", «82누42-1», notHeavy),
  ("82누132-1", «82누132-1», heavy),
  ("82누321-1", «82누321-1», notHeavy),
  ("81누189-1", «81누189-1», notHeavy),
  ("82누498-1", «82누498-1», heavy),
  ("82누293-1", «82누293-1», notHeavy),
  ("82누293-2", «82누293-2», notHeavy),
  ("82누371-1", «82누371-1», heavy),
  ("82누371-2", «82누371-2», heavy),
  ("82누418-1", «82누418-1», notHeavy),
  ("84누3-1", «84누3-1», heavy),
  ("83누357-1", «83누357-1», heavy),
  ("84누238-1", «84누238-1», heavy),
  ("84누214-1", «84누214-1», heavy),
  ("84누66-1", «84누66-1», heavy),
  ("84누676-1", «84누676-1», heavy),
  ("84누687-1", «84누687-1», heavy),
  ("85누1-1", «85누1-1», heavy),
  ("84누444-1", «84누444-1», notHeavy),
  ("85누636-1", «85누636-1», notHeavy),
  ("85누630-1", «85누630-1», notHeavy),
  ("85누628-1", «85누628-1», notHeavy),
  ("84누256-1", «84누256-1», notHeavy),
  ("85누659-1", «85누659-1», notHeavy),
  ("83누596-1", «83누596-1», heavy),
  ("85누658-1", «85누658-1», notHeavy),
  ("85누629-1", «85누629-1», notHeavy),
  ("87누191-1", «87누191-1», heavy),
  ("87누356-1", «87누356-1», heavy),
  ("87누68-1", «87누68-1», notHeavy),
  ("84누185-1", «84누185-1», notHeavy),
  ("87누772-1", «87누772-1», heavy),
  ("87누881-1", «87누881-1», heavy),
  ("88누3031-1", «88누3031-1», heavy),
  ("87누1001-1", «87누1001-1», heavy),
  ("87누556-1", «87누556-1», notHeavy),
  ("88누6955-1", «88누6955-1», notHeavy),
  ("88누7149-1", «88누7149-1», heavy),
  ("89누466-1", «89누466-1», notHeavy),
  ("89누978-1", «89누978-1», heavy),
  ("88누9527-1", «88누9527-1», notHeavy),
  ("89누7207-1", «89누7207-1», notHeavy),
  ("90누127-1", «90누127-1», heavy),
  ("91누5815-1", «91누5815-1», undetermined),
  ("91누10619-1", «91누10619-1», heavy),
  ("92누12742-1", «92누12742-1», notHeavy),
  ("92누10548-1", «92누10548-1», heavy),
  ("92누10029-1", «92누10029-1», notHeavy),
  ("93누15113-2", «93누15113-2», notHeavy),
  ("93누17690-1", «93누17690-1», heavy),
  ("93누22135-1", «93누22135-1», notHeavy),
  ("95누2395-1", «95누2395-1», notHeavy),
  ("95누14855-1", «95누14855-1», heavy),
  ("96누2880-1", «96누2880-1», heavy),
  ("95누13623-1", «95누13623-1», undetermined),
  ("96누358-1", «96누358-1», heavy),
  ("96누17943-1", «96누17943-1», heavy),
  ("97누9253-1", «97누9253-1», undetermined),
  ("97누7899-1", «97누7899-1», heavy),
  ("97누7899-2", «97누7899-2», heavy),
  ("96누10539-1", «96누10539-1», notHeavy),
  ("97누7851-3", «97누7851-3», notHeavy),
  ("98두2737-1", «98두2737-1», heavy),
  ("97누5121-2", «97누5121-2», heavy),
  ("97누3132-3", «97누3132-3», heavy),
  ("98두1673-1", «98두1673-1», heavy),
  ("99두3188-1", «99두3188-1», heavy),
  ("98두11786-1", «98두11786-1», heavy),
  ("98두10462-1", «98두10462-1», heavy)
]

end VJK.LocalTax.Metro.Holdout
