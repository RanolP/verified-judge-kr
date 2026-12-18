import VerifiedJudgeKr.Civil.Lease

/-!
# 주택임대차 대항력·우선변제 보정용 판례 (2000~2014년 선고)

`scripts/lease3/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Civil.Lease.Calibration

open Verdict

/-- 99마4307-1 (선고 20000105). 원심은 점유자가 근저당권 설정 전 대항력을 갖춘 임차인이라 보아 인도명령 신청을 기각하였다. 대법원은 점유자가 소유자의 누나이자 피담보채무의 채무자로서 임대차가 없고 일체의 권리를 주장하지 않겠다는 확인서를 두 차례 작성해 준 이상 대항력 있는 임차인임을 내세워 인도명령을 다투는 것은 금반언·신의칙에 위배되고, 진정한 임차인이라고 인정하기도 어렵다고 하여  -/
def «99마4307-1» : Facts := { date := 19921015, kind := .opposability, deposit := some 85000000, genuine := some false, delivered := some true, registration := some true, beforeSenior := some true }

/-- 99다59306-1 (선고 20000211). 매도인의 처 명의 주민등록은 매수인 명의 소유권이전등기일(1996. 5. 7.)에야 임대차의 유효한 공시방법이 되고 대항력은 그 다음날인 1996. 5. 8.부터 발생한다. 같은 날 1996. 5. 7. 설정된 선순위 근저당권이 낙찰로 소멸함에 따라 임차권도 소멸하므로 낙찰자에게 대항할 수 없다고 본 원심을 유지하였다. 낙찰자가 임차인 존재를 알고 입찰했다 -/
def «99다59306-1» : Facts := { date := 19960507, kind := .opposability, genuine := some true, delivered := some true, registration := some true, beforeSenior := some false }

/-- 99다66212-1 (선고 20000407). 임차인(원고)은 1995. 12. 11. 연립주택 402호를 임차하면서 호수를 기재하지 않고 부지 지번만으로 전입신고하였다가 준공 후 1996. 7. 5. 호수를 기재하여 정정신고하였다. 대법원은 최초 주민등록으로는 제3자가 임차인이 특정 호수에 주소를 가진 자로 인식할 수 없어 공시방법으로 유효하지 않고, 전입 당시 건축물대장이 없었다는 사정으로 달리 볼 -/
def «99다66212-1» : Facts := { date := 20000407, kind := .priority, genuine := some true, delivered := some true, registration := some false }

/-- 2000다1549-1 (선고 20000421). 피고(임차인)는 1987. 11. 1. 건물 1층을 임차하여 전입신고하였으나 대지 분할로 1991. 3. 21. 건물 지번이 변경된 뒤에도 주민등록상 주소는 1997. 7. 5. 경매개시결정 기입등기 후인 1998. 2. 3.에야 새 지번으로 변경하였다. 대법원은 유효한 공시방법인 주민등록을 갖추지 못하여 낙찰자인 원고에게 대항할 수 없다는 원심을 유지하였 -/
def «2000다1549-1» : Facts := { date := 19871101, kind := .opposability, deposit := some 30000000, genuine := some true, delivered := some true, registration := some false, maintained := some false }

/-- 99다69624-1 (선고 20000421). 원심은 피고가 근저당권설정(1996. 4. 3.) 전인 1996. 4. 1. 전입신고·확정일자·입주를 마친 임차인으로서 근저당권자인 원고보다 선순위라 하였다. 대법원은 근저당 설정 직전의 이례적 거래, 피고와 채무자들의 관계, 기존 거주자의 무임대차 확인서, 계약서와 합의내용 불일치, 피고가 실제로는 형 소유 아파트에 가족과 거주한 정황 등에 비추어 통정허 -/
def «99다69624-1» : Facts := { date := 19960401, kind := .priority, region := some .seoul, deposit := some 130000000, registration := some true, beforeSenior := some true, fixedDate := some true, claimFiled := some true }

/-- 2000다8069-1 (선고 20000609). 원심은 통반까지 특정한 이상 '산'자 누락에도 임차인이 주소를 가진 것으로 인식할 수 있고, 양수인도 지번 불일치를 알았다며 대항력을 인정하였다. 대법원은 실제 지번이나 등기부상 지번과 일치하지 않는 주민등록으로는 제3자가 인식할 수 없어 공시방법으로 무효이고, 양수인의 인식이나 임차인의 의도 같은 주관적 사정은 영향이 없다며 파기환송하였다. -/
def «2000다8069-1» : Facts := { date := 19940423, kind := .opposability, deposit := some 18000000, genuine := some true, delivered := some true, registration := some false }

/-- 2000다37012-1 (선고 20000929). 임차인은 1992. 11. 23. 전입신고를 마쳐 1995. 6. 24. 제1번 근저당권 설정 전에 대항력을 취득하였는데, 임대인이 추가 대출을 받기 위해 임차인 동의 없이 1995. 7. 18. 주민등록을 다른 곳으로 옮겼다가 1995. 8. 21. 재전입시켰다. 대법원은 대항요건은 대항력 존속요건이기도 하나, 주민등록이 임차인 의사에 의하지 않고 제3자 -/
def «2000다37012-1» : Facts := { date := 19921123, kind := .opposability, region := some .seoul, deposit := some 20000000, genuine := some true, delivered := some true, registration := some true, maintained := some true, beforeSenior := some true }

/-- 2000다47682-1 (선고 20010105). 반소피고(임차인)는 1993. 8. 7. 반소원고 명의 담보목적 소유권보존등기 후인 1995. 4. 12. 전입신고하고 점유하였다. 원심은 대항력 있는 임차인이라며 명도청구를 기각했으나, 대법원은 대항요건을 갖춘 임차인도 그에 앞서 담보권을 취득한 담보권자 및 그 환가절차의 취득자에게 대항할 수 없고 이는 양도담보(귀속정산 포함)에도 같다며 파기환송하였다. -/
def «2000다47682-1» : Facts := { date := 19950412, kind := .opposability, deposit := some 30000000, genuine := some true, delivered := some true, registration := some true, maintained := some true, beforeSenior := some false }

/-- 2000다55645-1 (선고 20010119). 원심은 원고가 동생을 통해 간접점유하고 자신은 전입신고·확정일자를 마쳤으므로 1998. 4. 16. 대항요건과 우선변제권을 취득했다고 보았다. 대법원은 실제 거주하지 않는 간접점유자의 주민등록은 적법한 주민등록이 아니어서 대항요건이 될 수 없고, 직접점유자가 자신의 주민등록을 마친 경우에만 대항력이 생기는데 동생이 주민등록을 옮기지 않았으므로 대항요건을 갖 -/
def «2000다55645-1» : Facts := { date := 20010119, kind := .priority, deposit := some 130000000, genuine := some true, delivered := some true, registration := some false, fixedDate := some true }

/-- 2000다58026-1 (선고 20010130). 피고는 1996. 1. 2. 임대아파트 임차인 소외인으로부터 임차·입주하고 1996. 1. 12. 전입신고하였고, 소외인은 1997. 3. 19. 소유권이전등기를 받고 같은 날 그 뒤 접수번호로 근저당권을 설정하였다. 대법원은 전입신고일부터 소유자 아닌 피고가 거주하는 것으로 나타나 임차권 매개 점유임을 인식할 수 있었으므로 소유권이전등기 즉시 대항력을 취 -/
def «2000다58026-1» : Facts := { date := 19960112, kind := .opposability, deposit := some 45000000, genuine := some true, delivered := some true, registration := some true, maintained := some true, beforeSenior := some true }

/-- 2000다53397-1 (선고 20010323). 원심은 감정평가서·현황조사보고서 등을 근거로 피고 등이 실제 임차인으로서 우선변제권 있는 소액임차인이라 하였다. 대법원은 건물구조상 5세대 거주가 어렵고, 대출연체 최고 후 경매개시 전 1998년 4월에 전입이 집중되었으며, 협의이혼한 부부가 같은 날 각각 방을 임차했다고 주장하고, 임대인 부부가 건물에서 경매서류를 수령·거주한 정황 등에 비추어 소액임차인 -/
def «2000다53397-1» : Facts := { date := 20010323, kind := .small, region := some .other, beforeAuction := some true }

/-- 98다4552-1 (선고 20010327). 피고들은 원고 근저당권설정등기 전에 대항요건과 확정일자를 갖추고 제1경매에서 배당요구하였으나 전액을 배당받지 못하였다. 원심은 제2경매에서 주택 몫에 대해 우선변제권을 인정(피고 2는 후순위로 배당 없음)했으나, 대법원은 우선변제권은 경락으로 소멸하고 임차인은 경락인에게 대항하여 임대차 존속을 주장할 수 있을 뿐이므로 제2경매에서 배당받을 수 없다고 하였다 -/
def «98다4552-1» : Facts := { date := 20010327, kind := .priority, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true, fixedDate := some true, claimFiled := some true }

/-- 2000다44799-1 (선고 20010424). 피고(임차인)는 임차주택 부지(주소 1)가 아닌 같은 담장 안의 인접 주차장 토지(주소 2) 지번으로 주민등록을 마쳤다. 원심은 그 지번이 명백히 구별되는 별개의 부동산을 표상하여 제3자가 임차주택에 주소를 가진 자로 인식할 수 없다며 유효한 공시방법이 아니라고 보았고, 대법원은 이를 유지하였다. -/
def «2000다44799-1» : Facts := { date := 20010424, kind := .opposability, region := some .seoul, genuine := some true, registration := some false }

/-- 2001다8974-1 (선고 20010427). 원심은 처가 권한 없이 원고의 임차권을 처분하여 무효이므로 원고가 대항력 있는 임차인 지위를 유지하고 소액보증금 1,200만 원을 근저당권자인 피고보다 우선 배당받는다고 하였다. 대법원은 원고가 처와 함께 거주하였고 이혼도 훨씬 뒤인 점, 처가 계약서를 소지한 점 등에 비추어 원고가 협의하였거나 알고 있었다고 봄이 상당하다며 처에게 처분권한이 없다고 본 원 -/
def «2001다8974-1» : Facts := { date := 19970812, kind := .small, region := some .seoul, deposit := some 30000000, genuine := some true, delivered := some true, registration := some true, beforeAuction := some true }

/-- 2001다14733-1 (선고 20010508). 피고는 채무자에게 7,000만 원을 대여하였다가 변제받지 못하자 1997. 12. 20. 채무자 주택 방 1칸을 보증금 1,500만 원(실제 미지급)으로 임차하고 1997. 12. 24. 가압류, 1997. 12. 27. 전입신고 후 거주하였다. 대법원은 임대차의 주된 목적이 사용수익이 아니라 소액임차인으로 보호받아 선순위 담보권자보다 우선 채권을 회수하려 -/
def «2001다14733-1» : Facts := { date := 20010508, kind := .small, deposit := some 15000000, genuine := some false, delivered := some true, registration := some true }

/-- 2001다18513-1 (선고 20010515). 원심은 피고의 보증금이 1,300만 원이라는 이유만으로 소액임차인 배당이 적법하다 하였다. 대법원은 피고의 딸이 같은 아파트 다른 방을 800만 원에 임차하여 동일세대로 함께 거주하였다면 시행령 제3조 제4항에 따라 보증금을 합산(2,100만 원)하여 기타 지역 기준 2,000만 원을 초과하게 되므로, 딸의 가장임차 여부와 가정공동생활 여부를 심리하지 않은 -/
def «2001다18513-1» : Facts := { date := 19980214, kind := .small, region := some .other, deposit := some 13000000 }

/-- 99다51197-2 (선고 20010612). 임차인 소외 4는 1996. 5. 1. 전입신고·거주로 대항력을 취득했으나 1995. 5. 11. 선순위 근저당권이 있어 경락 시 소멸할 임차권이고, 사해행위 당시 확정일자(1997. 5. 19. 받음)가 없어 우선변제권도 없었으며 소액임차인도 아니었다. 대법원은 이러한 임차보증금 3,500만 원은 일반채권자의 공동담보가 될 수 있었으므로 수익자가 배상할  -/
def «99다51197-2» : Facts := { date := 19960501, kind := .opposability, deposit := some 35000000, genuine := some true, delivered := some true, registration := some true, beforeSenior := some false, fixedDate := some false, smallByCourt := some false }

/-- 2000다24078-1 (선고 20010925). 구법 제4조 제1항(2년 의제)은 임차인 보호규정이므로 임차인 스스로 2년 미만 약정기간 만료를 주장하는 것은 유효하고, 대항요건과 확정일자를 갖춘 임차인은 저당권자의 임의경매에서 기간만료로 종료되었음을 이유로 우선변제를 청구할 수 있다고 하였다. 피고는 1995. 8. 3.까지 인도·전입 및 확정일자를 갖추어 1995. 8. 17. 제1순위 근저당권보다  -/
def «2000다24078-1» : Facts := { date := 19950803, kind := .priority, region := some .metroCity, deposit := some 40000000, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true, fixedDate := some true, claimFiled := some true }

/-- 2000다24078-2 (선고 20010925). 피고는 기간이 경과한 계약서로 배당요구하였다가(배당이의소송에서 의제자백으로 패소해 배당을 받지 못함) 낙찰허가결정 확정 후 임대차가 연장되어 종료되지 않았다며 낙찰자인 원고에게 대항력을 행사하고 보증금 동시이행을 항변하였다. 대법원은 이는 낙찰자의 신뢰를 해하는 입장 변경으로서 특별한 사정이 없는 한 금반언·신의칙에 위배되어 허용되지 않는다며 원심 결론을  -/
def «2000다24078-2» : Facts := { date := 19950803, kind := .opposability, region := some .metroCity, deposit := some 40000000, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true, fixedDate := some true, claimFiled := some true }

/-- 2001다39657-1 (선고 20011030). 피고는 대지 위 미등기 주택을 보증금 3,000만 원에 임차하여 인도·전입하였고, 근저당권자 원고의 대지 및 등기건물 경매에서 1,200만 원을 우선 배당받았다. 원심은 대지 저당권 설정 당시 지상 건물이 있었으면 소액임차인이 대지 환가대금에서 우선변제를 받는다고 하였으나, 대법원은 제8조 제1항의 경매신청 등기 전 대항요건 요건 취지상 임차주택에 관하여  -/
def «2001다39657-1» : Facts := { date := 20011030, kind := .small, region := some .seoul, deposit := some 30000000, genuine := some true, delivered := some true, registration := some true, claimFiled := some true }

/-- 2001다63216-1 (선고 20011227). 아파트 보존등기 후 토지 분할·등록전환으로 임야대장·건축물대장·지적도상 지번은 (주소 3)이 되었으나 등기부에는 (주소 2)로 남아 있었는데, 원고(임차인)는 1996. 6. 27. 건축물관리대장상 지번과 동호수로 전입신고하였다. 대법원은 주민등록이 등기부와 불일치하면 원칙적으로 무효이나 이 경우 대장과 일치하게 지번·동호수를 표시하였다면 유효한 공시방법이 -/
def «2001다63216-1» : Facts := { date := 19960627, kind := .opposability, region := some .metroCity, genuine := some true, registration := some true }

/-- 2001다47535-1 (선고 20020108). 피고는 소외인에 대한 1억 5,000만 원 대여금을 회수하지 못하자 1997. 11. 6. 보증금 1억 1,500만 원으로 아파트를 임차하고 1997. 11. 19. 전입신고 후 입주하였다. 원심은 2001다14733 판결을 원용해 채권회수 목적의 임대차라 보호대상이 아니라고 했으나, 대법원은 대항력은 임대차계약의 성립·인도·주민등록 요건으로 결정되므로 통 -/
def «2001다47535-1» : Facts := { date := 19971119, kind := .opposability, region := some .overcrowded, deposit := some 115000000, genuine := some true, delivered := some true, registration := some true }

/-- 2001다48347-1 (선고 20020111). 채권자(원고) 명의로 다세대주택을 등기하여 양도담보를 설정하고 분양대금으로 대지대금을 지급하되 1993. 6. 30.까지 미지급 시 모든 권리를 포기하기로 약정하였는데 채무자 측이 기한까지 지급하지 못해 처분권을 잃었다. 그 후 1998. 1. 20. 채무자 승계인으로부터 임차한 피고 1에 대한 원고의 명도·퇴거청구를 인용한 원심을 대법원이 유지하였다. -/
def «2001다48347-1» : Facts := { date := 20020111, kind := .opposability, genuine := some true, delivered := some true, beforeSenior := some false }

/-- 2001다70702-1 (선고 20020122). 소액임차인(원고)은 경락기일까지 적법한 배당요구를 하지 않아 배당에서 제외되었고 후순위채권자인 피고 농협이 배당을 받았다. 대법원은 소액보증금반환채권은 배당요구가 필요한 채권이므로 적법한 배당요구가 없으면 실체법상 우선변제청구권이 있어도 배당받을 수 없고, 후순위채권자의 배당을 부당이득이라 할 수 없다는 원심을 유지하였다. -/
def «2001다70702-1» : Facts := { date := 20020122, kind := .small, claimFiled := some false }

/-- 2000다24184-1 (선고 20020312). 원고들은 1997. 8. 기존 대여금 채권 2억 8,000만 원을 보증금(3층 1억 원, 1층 1억 8,000만 원)으로 대체하여 미등기 다가구주택 일부를 임차하고 1997. 8. 16. 전입신고, 8. 18.경 열쇠를 받아 점유하였다. 대법원은 실제 주거용 사용·수익 목적 없이 채권 우선변제를 위해 대항력 외관만 만든 계약은 통정허위표시로 무효여서 대항력 -/
def «2000다24184-1» : Facts := { date := 19970816, kind := .opposability, deposit := some 280000000, genuine := some false, delivered := some true, registration := some true }

/-- 2001다80204-1 (선고 20020315). 원고(임차인)는 1996. 4. 16.경 보증금 1,800만 원으로 단독주택을 임차하였는데 주민등록은 등기부·집합건축물대장상 동·호수와 다른 동·호수로 되어 있어 경매 배당에서 제외되었다. 원심은 지번이 정확하면 유효하다고 보았으나, 대법원은 다가구용 단독주택에 집합건축물대장이 없으면 지번만으로 충분하지만, 한 대지에 단독주택과 다세대주택이 함께 있고 등기 -/
def «2001다80204-1» : Facts := { date := 20020315, kind := .priority, region := some .metroCity, deposit := some 18000000, genuine := some true, delivered := some true, registration := some false }

/-- 2001다84824-1 (선고 20020329). 근저당권은 1~3순위가 1982. 3. 16.~1989. 7. 31., 4·5순위가 1990. 2. 8.(판결 이유 중 1990. 2. 9.로도 기재), 6·7순위가 1993년·1995년 설정되었고, 피고는 1998. 3. 1. 보증금 2,000만 원으로 임차·입주, 3. 9. 전입하였다. 원심은 개정 시행령을 적용해 4·5순위 근저당권에 대해 700만 원 -/
def «2001다84824-1» : Facts := { date := 19820316, kind := .small, region := some .metroCity, deposit := some 20000000, genuine := some true, delivered := some true, registration := some true, smallByCourt := some false, beforeAuction := some true }

/-- 2000다70460-1 (선고 20020412). 원고는 임대아파트를 임차하여 인도와 전입신고로 대항요건을 갖춘 후 임대인이 아파트를 주택사업공제조합(피고의 전신)에 신탁하여 소유권이전등기를 마쳤다. 대법원은 신탁등기로 소유권이 대내외적으로 수탁자에게 완전히 이전되고 관리권도 이전되었으므로 담보신탁이라거나 위탁자가 실제 임대업무를 수행했더라도 수탁자는 제3조 제2항의 양수인으로서 임대인 지위를 승계한다고  -/
def «2000다70460-1» : Facts := { date := 20020412, kind := .opposability, region := some .other, genuine := some true, delivered := some true, registration := some true }

/-- 2002다1796-1 (선고 20020510). 피고는 1997. 1. 다세대주택 1층 101호를 보증금 2,200만 원에 임차·입주하고 1997. 2. 4. '빌라 4-101'로 전입신고하였으며, 1998. 7. 18. 제1순위 근저당권에 기한 경매에서 원고가 낙찰받았다. 원심은 지층에도 101호가 있어 무효라 했으나, 대법원은 실제 현황 및 그 후 작성된 집합건축물대장과 정확히 일치하게 전입신고했으므 -/
def «2002다1796-1» : Facts := { date := 19970204, kind := .opposability, region := some .overcrowded, deposit := some 22000000, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true }

/-- 2002다15467-1 (선고 20020614). 피고는 1992. 2. 24. '별층'으로 전입신고하였고 1994. 3. 29. 보존등기상 표시는 '○○층△△호'였으며 1996. 1. 11.에야 주소를 정정하였다. 원고는 1994. 12. 16. 가압류에 기한 강제경매에서 낙찰받았다. 원심은 등기부와 불일치하여 무효라 했으나, 대법원은 등기부상 건물내역에 비추어 별층에 해당할 부분이 그 층 외에는 없고  -/
def «2002다15467-1» : Facts := { date := 19920224, kind := .opposability, region := some .metroCity, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true }

/-- 2000다61466-1 (선고 20020813). 피고 1은 1996. 1. 24. 보증금 1,800만 원으로 임차·입주(전입은 그 이전)하고 소액임차인으로 배당요구하여 700만 원을 배당받았으나, 경락대금이 납부된 최종 경락기일(1998. 7. 8.) 전인 1997. 12. 26. 주민등록을 옮기고 이사하였다. 원심은 제1차 경락기일(1997. 3. 26.)이 기준이라 배당이 정당하다 했으나, 대법원은  -/
def «2000다61466-1» : Facts := { date := 20020813, kind := .small, region := some .seoul, deposit := some 18000000, genuine := some true, delivered := some true, registration := some true, maintained := some false, claimFiled := some true, beforeAuction := some true }

/-- 2000다61466-2 (선고 20020813). 망 소외 2는 1996. 7. 25. 보증금 1,700만 원으로 임차·입주하고 1996. 8. 26. 전입신고하여 소액임차인으로 700만 원을 배당받았으나 최종 경락기일(1998. 7. 8.) 전인 1997. 11. 21. 주민등록을 옮기고 이사하였다. 대법원은 피고 1과 같은 이유로 원심을 파기하였다. -/
def «2000다61466-2» : Facts := { date := 20020813, kind := .small, region := some .seoul, deposit := some 17000000, genuine := some true, delivered := some true, registration := some true, maintained := some false, claimFiled := some true, beforeAuction := some true }

/-- 2002다20957-1 (선고 20021011). 등기부상 4층 건물이나 실제 5층이 있고 4·5층이 내부 계단으로 연결되어 동일인 소유·공과금 통합고지되는 복층 구조의 1개 주택이므로, 상층 502호 임차인(원고)이 402호로 한 전입신고는 유효한 공시방법이라고 본 원심을 유지하였다. -/
def «2002다20957-1» : Facts := { date := 20021011, kind := .opposability, genuine := some true, delivered := some true, registration := some true }

/-- 2002다20957-2 (선고 20021011). 원고는 보증금을 반환받지 못한 채 가재도구를 남기고 1999. 3. 8. 이사하였고 1999. 4. 17. 주민등록이 직권말소되었다가 이의를 제기하여 1999. 7. 9. 재등록되었다. 원심이 직권말소로는 대항력이 상실되지 않는다고 한 것은 잘못이나, 대법원은 직권말소 시 원칙적으로 대항력이 상실되지만 이의절차로 회복되거나 재등록되어 주민등록 유지 의사가  -/
def «2002다20957-2» : Facts := { date := 20021011, kind := .opposability, genuine := some true, delivered := some true, registration := some true, maintained := some true }

/-- 2001다51725-1 (선고 20021108). 임차인 소외 2는 1994. 4. 5. 보증금 5,750만 원으로 임차한 후 1994. 4. 15. 건물에 관하여만 같은 금액의 전세권설정등기를 하여 등기필증에 접수인을 받았다. 대법원은 계약일자가 달라도 당사자·목적물·금액으로 동일성이 인정되면 전세권설정계약서도 임대차계약 증서이고 등기필증 접수인은 확정일자에 해당하며, 대지 및 건물 전부에 관한 임대차의 -/
def «2001다51725-1» : Facts := { date := 19961022, kind := .priority, region := some .metroCity, deposit := some 57500000, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true, fixedDate := some true }

/-- 2001다51725-2 (선고 20021108). 임차인이 처음에는 확정일자를 기재해 배당요구했다가 입찰기일 전날 '확정일자 없음'이라고 기재한 배당요구서를 제출하자 경매법원은 우선변제권 포기로 보아 낙찰을 불허하고 물건명세서에 기재하여 신경매를 진행하였다. 대법원은 이 경우 임차인은 낙찰대금에서 우선변제를 받을 수 없고 후순위채권자 배당도 부당이득이 아니며, 낙찰자(원고)가 임대인 지위를 승계해 보증금을 -/
def «2001다51725-2» : Facts := { date := 19961022, kind := .priority, region := some .metroCity, deposit := some 60500000, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true, fixedDate := some true, claimFiled := some false }

/-- 2002다38361-1 (선고 20021108). 원고는 1994. 3. 19. 임차·거주하였으나 전입신고(1996. 7. 3.)가 1995. 7. 31. 제1순위 근저당 이후여서 1차 경매 낙찰인 소외 2에게 대항력이 없었다. 그러나 소외 2와 낙찰대금 납부(1997. 10. 9.) 전부터 임대차를 승계하는 묵시적 합의가 있었고, 원고의 주민등록은 소유권 취득 전부터 임차권 매개 점유를 공시하였으므로 소 -/
def «2002다38361-1» : Facts := { date := 19960703, kind := .opposability, region := some .seoul, deposit := some 35000000, genuine := some true, delivered := some true, registration := some true, maintained := some true, beforeSenior := some true, fixedDate := some true }

/-- 2002다70075-1 (선고 20030425). 임차인(소외 3·4)은 1999. 6.경 보증금 7,000만 원으로 아파트를 임차·입주하고 1999. 6. 29. 처가 전입신고하였는데, 그보다 앞선 1998. 5. 29. 근저당권이 있었으나 채무자(피고)가 대금지급기일(2001. 1. 10.) 전인 2001. 1. 6. 이를 말소하였고, 남은 근저당권(1999. 10. 18.)은 임차인보다 후순위였다.  -/
def «2002다70075-1» : Facts := { date := 19990629, kind := .opposability, region := some .seoul, deposit := some 70000000, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true }

/-- 2003다10940-1 (선고 20030516). 원심은 근저당권자·낙찰자가 '다동 302호'가 등기부상 '비동 302호'를 지칭함을 알았다는 등의 사정을 들어 주민등록이 유효한 공시방법이라고 보아 대항력 항변을 인용하였다. 대법원은 등기부상 표시와 불일치하는 주민등록은 사회통념상 임대차를 공시한다고 볼 수 없고, 이해관계인이 이를 알았더라도 마찬가지라며 원심을 파기환송하였다. 주소정정신고(1998. 10 -/
def «2003다10940-1» : Facts := { date := 19950509, kind := .opposability, region := some .seoul, deposit := some 45000000, genuine := some true, delivered := some true, registration := some false }

/-- 2002다59351-1 (선고 20030610). 원심은 등기부상 동 표시와 주민등록상 동 표시가 일치하지 않아 공시방법으로 유효하지 않다며 대항력 항변을 배척하였다. 대법원은 같은 지번에 2개 동만 있고 규모가 달라 혼동 여지가 없으며 외벽에 '가동', '나동'으로 표시되어 호칭되어 왔고 경매기록에도 병기되어 있어 사회통념상 인식 가능하다며 주민등록을 유효로 보고 원심을 파기환송하였다. 근저당권은 199 -/
def «2002다59351-1» : Facts := { date := 19961217, kind := .opposability, region := some .seoul, deposit := some 40000000, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true }

/-- 2003다21445-1 (선고 20030722). 원심은 원고가 1988. 10. 18. 전입신고 후 거주하고 1999. 5. 12. 확정일자를 받았으므로 보증금 잔액 1억 2천만 원에 대해 우선변제권이 있다고 보았다. 대법원은 원고가 공동소유자로서 거주해 오다가 경매에 대비해 계약서를 소급 작성하고 부도 직전 확정일자를 받아둔 것에 불과하여 주거용 사용·수익 목적의 임대차가 아니므로 우선변제권이 인정되지 -/
def «2003다21445-1» : Facts := { date := 19881018, kind := .priority, region := some .seoul, deposit := some 150000000, genuine := some false, delivered := some true, registration := some true, fixedDate := some true }

/-- 2003다25461-1 (선고 20030725). 임차인의 주민등록이 1999. 2. 26. 직권말소되었다가 2000. 5. 31. 재등록되었는데, 원심은 1997. 7. 28. 근저당권에 기한 경매에서 낙찰받은 원고가 임차인에게 대항할 수 없다고 보았다. 대법원은 재등록으로 주민등록 유지 의사가 명백히 드러난 경우 소급하여 대항력이 유지된다는 법리에 따른 원심 판단을 정당하다고 보아 상고를 기각하였다. -/
def «2003다25461-1» : Facts := { date := 19960408, kind := .opposability, genuine := some true, delivered := some true, registration := some true, maintained := some true, beforeSenior := some true }

/-- 2003다2918-1 (선고 20030725). 임차인이 법인(파산 전 경기은행)이어서 대항요건인 주민등록을 구비할 수 없으므로 주택 양수인이 임대인 지위를 당연히 승계하지 않고, 면책적 채무인수 특약도 없어 종전 임대인의 보증금반환채무와 원고의 연대보증채무가 존속한다. 원심은 이유는 다르나 연대보증채무가 소멸하지 않았다고 본 결론이 정당하다며 상고를 기각하였다. -/
def «2003다2918-1» : Facts := { date := 20030725, kind := .opposability, genuine := some true, registration := some false }

/-- 2003다12717-1 (선고 20030822). 계약해제 전에 주택을 인도받고 주민등록을 마친 임차인은 민법 제548조 제1항 단서의 제3자에 해당하여 소유권을 회복한 피고에게 대항할 수 있고, 피고는 임대인 지위를 승계한다. 원심이 피고의 보증금반환의무를 인정한 결론을 정당하다고 보아 상고를 기각하였다. -/
def «2003다12717-1» : Facts := { date := 20030822, kind := .opposability, region := some .metroCity, genuine := some true, delivered := some true, registration := some true }

/-- 2001다66291-1 (선고 20030905). 피고 1은 1996. 4. 23. 전입신고를 했으나 당시 주택이 신축 중이고 보증금 지급도 입증되지 않아 1996. 4. 29. 근저당권설정 이후에 인도받은 것으로 본 원심 판단을 정당하다고 보았다. 따라서 대지 부분에 관하여 근저당권자인 원고가 피고보다 선순위이다. -/
def «2001다66291-1» : Facts := { date := 20030905, kind := .priority, deposit := some 65000000, genuine := some true, delivered := some true, registration := some true, beforeSenior := some false }

/-- 2001다66291-2 (선고 20030905). 피고 2는 1996. 4. 26. 전입신고를 했으나 근저당권설정등기 이후에 주택을 인도받은 것으로 보아 대지 부분에서 원고가 선순위라는 원심 판단을 유지하였다. -/
def «2001다66291-2» : Facts := { date := 20030905, kind := .priority, deposit := some 70000000, genuine := some true, delivered := some true, registration := some true, beforeSenior := some false }

/-- 2001다66291-3 (선고 20030905). 선순위 소액임차인 소외 6의 소액보증금 1,000만 원은 대지와 건물의 경매대가(매각대금에서 경매비용과 선순위채권을 공제한 잔액)에 비례하여 분담시켜야 하는데 원심이 매각대금 비율로 안분한 것은 잘못이나, 불이익변경금지 원칙상 결론은 유지되었다. -/
def «2001다66291-3» : Facts := { date := 20030905, kind := .small, smallByCourt := some true }

/-- 2005다4529-1 (선고 20050609). 임차인이 1994. 11. 16. 전입신고 후 임대차 종료 뒤 1999. 10. 13. 임차권등기를 경료하고 주택을 명도하였는데, 원심은 임차권등기로 대항력을 유지한 임차인의 권리를 대위한 원고(보증보험사)에게 경락인인 피고가 종전 임대인 지위를 승계하여 잔여 보증금을 지급할 의무가 있다고 보았고, 대법원은 이를 수긍하였다. -/
def «2005다4529-1» : Facts := { date := 19941116, kind := .opposability, deposit := some 28000000, genuine := some true, delivered := some true, registration := some true, maintained := some true }

/-- 2005다21166-1 (선고 20060210). 원고는 확정판결에 기해 1차 강제경매를 신청하여 보증금 전액을 배당받지 못했고 후행 경매에서 우선변제를 주장했다. 대법원은 우선변제권은 경락으로 소멸하고 대항력으로 임대차 존속을 주장할 수 있을 뿐이며, 제3조의5 단서의 소멸하지 않는 임차권에 우선변제권은 포함되지 않는다는 원심 판단을 정당하다고 보아 상고를 기각하였다. -/
def «2005다21166-1» : Facts := { date := 20060210, kind := .priority, region := some .metroCity, genuine := some true }

/-- 2006다70516-1 (선고 20070208). 다가구용 단독주택으로 보존등기된 건물 일부를 임차하여 인도받고 지번을 정확히 기재하여 전입신고한 임차인은 대항력을 적법하게 취득하고, 이후 다세대주택으로 변경되었다는 사정만으로 대항력을 상실하지 않는다는 원심 판단을 수긍하여 상고를 기각하였다. -/
def «2006다70516-1» : Facts := { date := 20070208, kind := .opposability, genuine := some true, delivered := some true, registration := some true, maintained := some true }

/-- 2007다17475-1 (선고 20070614). 원고는 경매개시결정 기입등기 전에 주택을 인도받고 전입신고를 마쳤으며 배당요구 종기(2005. 3. 19.) 이후인 2005. 10. 17.까지 요건을 유지하였으므로 소액보증금 최우선배당 요건을 갖추었다는 원심 판단을 정당하다고 보았다. 다른 임차인과 가정공동생활을 하여 보증금을 합산해야 한다는 주장은 새로운 주장이고 그 사실도 인정하기 어렵다고 하였다. -/
def «2007다17475-1» : Facts := { date := 20070614, kind := .small, region := some .seoul, genuine := some true, delivered := some true, registration := some true, maintained := some true, claimFiled := some true, smallByCourt := some true, beforeAuction := some true }

/-- 2004다26133-1 (선고 20070621). 미등기 다세대주택 임차인인 원고들은 피고가 대지에 근저당권을 설정받기 전에 대항요건 및 확정일자를 갖추었으므로 대지 경매절차에서 피고보다 우선하여 보증금을 배당받을 수 있다는 원심 판단을 정당하다고 보았다. 미등기 주택도 주택임대차보호법 적용대상이고, 대지 소유자가 달라진 경우에도 대지 환가대금에 대한 우선변제권이 인정되며, 견해를 달리한 2001다3965 -/
def «2004다26133-1» : Facts := { date := 20070621, kind := .priority, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true, fixedDate := some true }

/-- 2004다69741-1 (선고 20070628). 주택임차인으로서의 우선변제권과 전세권자로서의 우선변제권은 별개이고 전세권설정등기에는 대항요건 공시기능이 없으며 제3조의3 제5항을 준용할 근거도 없으므로, 대항요건인 주민등록을 상실한 원고는 소액보증금 우선변제권을 상실하였다는 원심 판단을 수긍하여 상고를 기각하였다. -/
def «2004다69741-1» : Facts := { date := 20070628, kind := .small, genuine := some true, registration := some true, maintained := some false }

/-- 2007다45562-1 (선고 20071115). 원심은 소외 1이 실제로 임차하지 않고 경매에서 배당을 받을 목적으로 허위 임대차계약을 체결한 가장임차인이므로 소액임차인으로서 1,400만 원을 배당한 배당표는 부당하다고 판단하였다. 대법원은 이 부분을 다투는 상고이유가 없어 그대로 두고, 삭제된 배당액의 재배당 방법만 문제 삼았다. -/
def «2007다45562-1» : Facts := { date := 20071115, kind := .small, region := some .metroCity, genuine := some false, smallByCourt := some false }

/-- 2007다45562-2 (선고 20071115). 원심은 원고와 소외 3을 동순위로 보아 가장임차인 배당액을 미배당 채권액 비율로 안분하였다. 대법원은 소액임차인으로 각 1,400만 원을 먼저 배당한 뒤 나머지(원고 600만 원, 소외 3 1,300만 원)는 대항요건과 확정일자를 최종적으로 갖춘 순서에 따라 배당해야 하므로 그 선후를 심리하라며 원고 패소 부분을 파기환송하였다. -/
def «2007다45562-2» : Facts := { date := 20071115, kind := .priority, region := some .metroCity, deposit := some 20000000, genuine := some true, delivered := some true, registration := some true, fixedDate := some true, claimFiled := some true }

/-- 2005다64255-1 (선고 20071129). 원고는 임대인(부도 건설사)의 소재불명으로 보증금을 돌려받지 못하자 2000. 3. 11. 소외인에게 전대하고 2000. 3. 29. 확정일자를 받은 뒤 전출하였고, 전차인이 입주·전입하였다. 원심은 임대인의 동의가 없다며 배당이의를 기각하였으나, 대법원은 전대가 배신적 행위가 아닌 특별한 사정이 있으면 적법한 전대와 같이 전차인의 직접점유와 주민등록으로  -/
def «2005다64255-1» : Facts := { date := 20071129, kind := .small, region := some .other, genuine := some true, delivered := some true, registration := some true, fixedDate := some true }

/-- 2007다55088-1 (선고 20071213). 원심은 원고가 입주하고 2001. 9. 3. 전입신고를 마쳐 대항력을 취득했으므로 낙찰자인 피고가 보증금을 반환해야 한다고 보았다. 대법원은 임대인이 삼촌이고 부모의 대여금을 보증금으로 대체했으며 다른 친족도 같은 방법으로 계약한 점, 시가 대비 보증금 액수 등에 비추어 주된 목적이 채권 우선회수인지 더 심리해야 한다며 파기환송하였다(방향은 대항력 부정 쪽 -/
def «2007다55088-1» : Facts := { date := 20010903, kind := .opposability, deposit := some 50000000, delivered := some true, registration := some true }

/-- 2007다33224-1 (선고 20080214). 피고 1의 '에이스텔 404호' 주민등록은 이후 건축물관리대장 및 등기부상 실제 호수 '4층 304호'와 일치하지 않아 저당권자에 대한 관계에서 유효한 공시방법이 될 수 없다는 원심 판단을 정당하다고 보아 피고 1의 상고를 기각하였다. -/
def «2007다33224-1» : Facts := { date := 20080214, kind := .priority, region := some .other, genuine := some true, delivered := some true, registration := some false }

/-- 2007다33224-2 (선고 20080214). 원심은 피고 2의 주민등록이 유효한 공시방법은 아니나 근저당권자인 원고가 임대차 존재를 인식하고 근저당권을 취득했으므로 대항력 결여 주장은 신의칙에 반한다고 보았다. 대법원은 근저당권자가 주소 불일치를 알았거나 알 수 있었다는 사정만으로는 부족하고 구체적 사정을 심리해야 한다며 원고 패소 부분을 파기환송하였다(방향은 임차인 대항력 부정 쪽). -/
def «2007다33224-2» : Facts := { date := 20080214, kind := .priority, region := some .other, genuine := some true, delivered := some true, registration := some false }

/-- 2007다54023-1 (선고 20080313). 동장이 구 주민등록법 시행령 제29조에 따른 직권 재등록 방법으로 피고의 주민등록을 회복하였으므로 재등록은 유효하고, 원고는 직권말소 이전에 매각허가결정을 받아 재등록 전에 새로운 이해관계를 맺은 선의의 제3자가 아니므로 피고의 대항력이 유지되어 명도의무와 보증금반환의무가 동시이행관계에 있다는 원심 판단을 정당하다고 보아 상고를 기각하였다. -/
def «2007다54023-1» : Facts := { date := 20080313, kind := .opposability, region := some .seoul, genuine := some true, delivered := some true, registration := some true, maintained := some true }

/-- 2007다38908-1 (선고 20080410). 수분양자 소외 1이 관리사무실로부터 정상적으로 열쇠를 교부받아 피고를 입주시켰고 피고가 2004. 2. 26. 전입신고를 마쳤으므로, 소외 1은 분양계약의 이행으로 아파트를 인도받아 적법한 임대권한이 있었고, 피고는 분양계약 해제에도 불구하고 분양자인 원고에게 임차권으로 대항할 수 있다. 원심의 이유 일부는 부적절하나 결론이 정당하다며 상고를 기각하였다. -/
def «2007다38908-1» : Facts := { date := 20040226, kind := .opposability, genuine := some true, delivered := some true, registration := some true }

/-- 2007다23203-1 (선고 20080515). 원고는 보증금 7,000만 원으로 계약 후 1,550만 원만 지급하고 2004. 5. 15. 인도받아 5. 17. 전입신고하였고, 2004. 6. 보증금 4,000만 원으로 재계약하여 6. 11. 확정일자를 받았으며, 경매개시결정등기는 2004. 7. 15.이다. 원심은 채권 회수 목적의 계약이라며 소액임차인 보호를 부정했으나, 대법원은 계속 거주하여 주된 -/
def «2007다23203-1» : Facts := { date := 20080515, kind := .small, region := some .seoul, deposit := some 40000000, genuine := some true, delivered := some true, registration := some true, fixedDate := some true, smallByCourt := some true, beforeAuction := some true }

/-- 2006다17850-1 (선고 20090130). 피고 1은 1997. 2. 17. 정확한 주소로 전입신고서를 제출했으나 공무원 요구로 지번을 수정하고 호수를 삭제하여 '흥덕동 (지번 3)'으로만 등록되었고, 1999. 3. 11. 특수주소변경으로 호수가 등재되었다. 원심은 최초 제출일에 대항요건을 갖추었다고 보았으나, 대법원은 수리된 수정 신고서 기준으로 호수 등재일에 요건을 갖추었으므로 1997. 4. -/
def «2006다17850-1» : Facts := { date := 19990311, kind := .priority, region := some .other, genuine := some true, delivered := some true, registration := some false, beforeSenior := some false }

/-- 2006다17850-2 (선고 20090130). 피고 2는 1997. 1. 16. 전입신고 시 지번 수정·호수 삭제로 등록되었고 1997. 4. 18. 특수주소변경으로 호수가 등재되어, 1997. 4. 17. 근저당권설정등기보다 늦으므로 우선변제권을 주장할 수 없다. -/
def «2006다17850-2» : Facts := { date := 19970418, kind := .priority, region := some .other, genuine := some true, delivered := some true, registration := some false, beforeSenior := some false }

/-- 2006다17850-3 (선고 20090130). 피고 3은 1996. 3. 25. 전입신고 시 호수 표시를 삭제하여 제출하였고 1997. 5. 16. 특수주소변경으로 호수가 등재되어, 1997. 4. 17. 근저당권설정등기보다 늦으므로 우선변제권을 주장할 수 없다. -/
def «2006다17850-3» : Facts := { date := 19970516, kind := .priority, region := some .other, genuine := some true, delivered := some true, registration := some false, beforeSenior := some false }

/-- 2006다9255-1 (선고 20090130). 피고들이 호수를 특정한 신고서를 냈다가 스스로 호수를 삭제하였거나 호수를 특정하지 않은 신고서를 제출한 이상 대항요건 구비 시점은 주민등록표에 호수가 등재된 날이므로, 그 전에 근저당권을 취득한 문경상호신용금고에 우선변제권을 주장할 수 없다는 원심 판단을 정당하다고 보아 상고를 기각하였다. -/
def «2006다9255-1» : Facts := { date := 20090130, kind := .priority, region := some .other, genuine := some true, delivered := some true, registration := some false, beforeSenior := some false }

/-- 2008다65617-1 (선고 20090130). 수분양자 소외 2는 2005. 9. 29. 입주잔금을 납부하고 아파트를 인도받아 묵시적 임대권한을 부여받았고, 피고는 그로부터 임차하여 2005. 9. 29. 인도받고 2005. 10. 19. 전입신고를 마쳤다. 원심은 분양계약 해제만으로 피고가 대항할 수 없다고 보았으나, 대법원은 피고가 민법 제548조 제1항 단서의 제3자로서 원고의 명도청구에 대항할  -/
def «2008다65617-1» : Facts := { date := 20051019, kind := .opposability, region := some .other, genuine := some true, delivered := some true, registration := some true }

/-- 2009다15794-1 (선고 20090528). 망인은 다세대주택을 3명의 임차인에게 보증금 합계 8,500만 원에 임대한 상태에서 피고에게 증여하였고 임차인들은 당시 대항력을 갖춘 것으로 보이므로, 피고가 임대인 지위를 승계하고 망인의 보증금반환채무는 소멸하였다. 원심이 이를 상속채무로 보아 유류분 부족액을 산정한 것은 위법하다며 파기환송하였다. -/
def «2009다15794-1» : Facts := { date := 20090528, kind := .opposability, deposit := some 85000000, genuine := some true }

/-- 2009다26879-1 (선고 20090820). 원고 농협이 1999. 1. 30. 근저당권설정등기를 마칠 당시 건물은 1, 2층 점포, 3층 사무실, 4층 주택이었으나 이후 소유자가 원룸 주택으로 개조하여 피고들에게 임대하고 등기부 건물내역도 변경하였다. 주택임대차보호법은 등기부상 건물내역을 제한하지 않으므로 용도 변경 후 임차한 소액임차인도 근저당권자보다 우선변제받을 수 있다는 원심 판단을 정당하다고 -/
def «2009다26879-1» : Facts := { date := 19990130, kind := .small, region := some .metroCity, genuine := some true, beforeSenior := some false, smallByCourt := some true }

/-- 2010다12753-1 (선고 20100513). 임차보증금 증액이 건물에 다수의 압류등기가 마쳐진 후에 이루어진 이상 임차인인 피고는 증액분에 기한 임차권으로 경락인인 원고에게 대항할 수 없다는 원심 판단을 정당하다고 보아 상고를 기각하였다. 증액 전 보증금 범위에서는 대항할 수 있다. -/
def «2010다12753-1» : Facts := { date := 20100513, kind := .opposability, genuine := some true, delivered := some true, registration := some true, beforeSenior := some false }

/-- 2010다10276-1 (선고 20100527). 피고들의 저당권 취득 전에 확정일자 있는 대항요건을 갖춘 임차인 소외인으로부터 보증금반환채권만 양수한 원고(저축은행)는 임차인이 아닌 일반 금전채권자에 불과하여 우선변제권자의 지위에서 배당요구할 수 없고, 소외인은 이미 채권을 양도하여 대위할 채권도 없다는 원심 판단을 정당하다고 보아 상고를 기각하였다. -/
def «2010다10276-1» : Facts := { date := 20100527, kind := .priority, region := some .seoul, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true, fixedDate := some true }

/-- 2009다101275-1 (선고 20100610). 판시 원고들은 피고가 신축 태영아파트에 근저당권설정청구권가등기를 마친 2005. 3. 21. 전에 확정일자를 받았으므로, 대지 환가대금에서는 우선변제권이 없으나 신축건물 환가대금 전액에서 피고보다 우선하여 변제받을 권리가 있다는 원심 판단을 정당하다고 보았다. -/
def «2009다101275-1» : Facts := { date := 20100610, kind := .priority, region := some .other, genuine := some true, delivered := some true, registration := some true, maintained := some true, beforeSenior := some true, fixedDate := some true }

/-- 2009다101275-2 (선고 20100610). 시행령 부칙의 경과조치를 적용할 때 신축건물에 담보물권을 취득한 2005. 3. 21.을 기준으로 보증금 3,000만 원 이하 임차인 중 1,200만 원을 소액보증금으로 우선변제받을 수 있고, 원고들은 경매신청 등기 전부터 배당요구 종기까지 대항요건을 유지하였다는 원심 판단을 수긍하였다. -/
def «2009다101275-2» : Facts := { date := 20050321, kind := .small, region := some .other, genuine := some true, delivered := some true, registration := some true, maintained := some true, fixedDate := some true, claimFiled := some true, smallByCourt := some true, beforeAuction := some true }

/-- 2009다101275-3 (선고 20100610). 부도난 임대인 태영산업이 양도·전대를 문제삼지 않고 오히려 차임채권을 제3자에게 양도·통지하여 묵시적으로 동의하였으므로 판시 원고들은 적법한 양수인·전차인이고, 원래 임차인의 대항력이 존속하여 그 확정일자를 원용한 우선변제권을 행사할 수 있다는 원심 판단을 수긍하였다. -/
def «2009다101275-3» : Facts := { date := 20100610, kind := .priority, region := some .other, genuine := some true, delivered := some true, registration := some true, maintained := some true, beforeSenior := some true, fixedDate := some true }

/-- 2009다101275-4 (선고 20100610). 원고 22 내지 24의 경우 최초임차인의 전출입 확인이 불가능하거나 같은 천안시 내로 퇴거하면서 양도·전대한 것이어서 '근무·생업 등의 사유로 다른 시·군·구로 퇴거'하는 요건을 갖추지 못하였으므로 적법한 양수인·전차인이 아니고 원래 임차인의 대항력이 유지·존속한다고 볼 수 없다는 원심 판단을 수긍하였다. -/
def «2009다101275-4» : Facts := { date := 20100610, kind := .priority, region := some .other, genuine := some true, delivered := some true, registration := some true, maintained := some false }

/-- 2010마900-1 (선고 20100726). 최선순위 전세권설정 후 새로운 이해관계인이 없는 상태에서 동일한 내용의 임대차로 대항요건을 갖춘 자는 전세권자로서 배당요구하여 전세권이 매각으로 소멸하였더라도 변제받지 못한 나머지 보증금에 기하여 대항력을 행사할 수 있고 매수인은 그 범위에서 임대인 지위를 승계한다. 이에 따라 매수인의 인도명령 신청을 기각한 원심을 유지하고 재항고를 기각하였다. -/
def «2010마900-1» : Facts := { date := 20100726, kind := .opposability, region := some .metroCity, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true }

/-- 2010다43801-1 (선고 20100819). 건물 소유자의 법정지상권이 지료 연체로 소멸하여 토지소유자인 원고가 건물철거 확정판결을 얻은 경우, 건물 임차인인 피고들은 대항요건을 갖추었더라도 건물임차권의 대항력은 토지에 미치지 않으므로 원고의 퇴거청구에 대항할 수 없고, 지상권 소멸이 임차인 동의 없이 이루어졌어도 같다는 원심 판단을 정당하다고 보아 상고를 기각하였다. -/
def «2010다43801-1» : Facts := { date := 20100819, kind := .opposability, genuine := some true, delivered := some true, registration := some true }

/-- 2010다42990-1 (선고 20120712). 피고는 2003. 3. 31. 인도, 4. 1. 전입신고, 4. 2. 확정일자를 받았고 2005. 3. 31. 같은 보증금 4,800만 원으로 갱신하여 4. 11. 확정일자를 받았다. 갱신 계약은 실질적으로 동일하여 최초 계약의 대항력과 우선변제권이 유지되고, 배당요구서에 최초 전입일·인도일을 주장하였으므로 종기 후 최초 계약서 제출은 보완에 불과하다는 원 -/
def «2010다42990-1» : Facts := { date := 20030401, kind := .priority, region := some .metroCity, deposit := some 48000000, genuine := some true, delivered := some true, registration := some true, maintained := some true, fixedDate := some true, claimFiled := some true }

/-- 2012다45689-1 (선고 20120726). 임대인 소외 1에게 적법한 임대권한이 있었고, 피고들이 대항력과 확정일자를 갖춘 후 원고가 여러 필지 대지 중 이 사건 토지를 취득하여 그 토지만 경매되었으므로 피고들은 토지 경매대금 중 보증금 전액 상당에 대해 우선변제권을 행사할 수 있으며, 묵시적 갱신으로 우선변제권이 소멸하거나 면적비율로 제한되지 않는다는 원심 판단을 정당하다고 보았다. -/
def «2012다45689-1» : Facts := { date := 20120726, kind := .priority, region := some .seoul, genuine := some true, delivered := some true, registration := some true, maintained := some true, beforeSenior := some true, fixedDate := some true }

/-- 2013다27831-1 (선고 20131114). 원고는 2008. 9. 10. 인도·주민등록·확정일자를 갖추고 보증금 8,000만 원 반환 승소판결로 강제경매를 신청하였으며 현황조사보고서와 매각물건명세서에 우선변제권이 기재되었다. 원심은 배당요구 종기까지 소명서류를 내지 않았다며 일반채권자로 안분배당한 것을 유지했으나, 대법원은 강제경매 신청으로 우선변제권을 선택 행사한 것이므로 별도 배당요구 없이 일반 -/
def «2013다27831-1» : Facts := { date := 20080910, kind := .priority, region := some .metroCity, deposit := some 80000000, genuine := some true, delivered := some true, registration := some true, fixedDate := some true }

/-- 2013다62223-1 (선고 20131212). 원고는 자기 아파트를 소유하면서도 공인중개사인 남편의 중개로 채권최고액 합계가 시세를 초과하는 주택을 보증금 2,000만 원에 임차하고, 가압류·압류 다음날인 2011. 11. 16. 약정보다 앞당겨 전입신고·확정일자를 받았으며 2011. 12. 23. 경매개시결정이 내려졌다. 원심은 법을 악용하여 부당한 이득을 취하려는 계약이므로 소액임차인에 해당하지 않 -/
def «2013다62223-1» : Facts := { date := 20110518, kind := .small, region := some .metroCity, deposit := some 20000000, genuine := some false, delivered := some true, registration := some true, beforeSenior := some false, fixedDate := some true, smallByCourt := some false, beforeAuction := some true }

/-- 2012다93794-1 (선고 20140227). 원고는 경매절차의 최고가매수신고인 소외 1과 임대차계약을 체결하고 2007. 10. 23. 인도·전입신고·확정일자를 갖추었으며, 다음날 소외 1이 대금을 완납하고 피고에게 근저당권을 설정해 주었다. 원심은 10. 24. 00:00 우선변제권을 취득하여 피고보다 우선한다고 보았으나, 대법원은 최고가매수신고인이라는 것 외에 적법한 임대권한을 인정할 자료가 없다 -/
def «2012다93794-1» : Facts := { date := 20071023, kind := .priority, deposit := some 30000000, delivered := some true, registration := some true, fixedDate := some true }

theorem «99마4307-1_ok» : calibrated «99마4307-1» = unlawful := by decide
theorem «99다59306-1_ok» : calibrated «99다59306-1» = unlawful := by decide
theorem «99다66212-1_ok» : calibrated «99다66212-1» = unlawful := by decide
theorem «2000다1549-1_ok» : calibrated «2000다1549-1» = unlawful := by decide
theorem «99다69624-1_fail» : calibrated «99다69624-1» ≠ undetermined := by decide
theorem «2000다8069-1_ok» : calibrated «2000다8069-1» = unlawful := by decide
theorem «2000다37012-1_ok» : calibrated «2000다37012-1» = lawful := by decide
theorem «2000다47682-1_ok» : calibrated «2000다47682-1» = unlawful := by decide
theorem «2000다55645-1_ok» : calibrated «2000다55645-1» = unlawful := by decide
theorem «2000다58026-1_ok» : calibrated «2000다58026-1» = lawful := by decide
theorem «2000다53397-1_fail» : calibrated «2000다53397-1» ≠ undetermined := by decide
theorem «98다4552-1_fail» : calibrated «98다4552-1» ≠ unlawful := by decide
theorem «2000다44799-1_ok» : calibrated «2000다44799-1» = unlawful := by decide
theorem «2001다8974-1_fail» : calibrated «2001다8974-1» ≠ undetermined := by decide
theorem «2001다14733-1_ok» : calibrated «2001다14733-1» = unlawful := by decide
theorem «2001다18513-1_fail» : calibrated «2001다18513-1» ≠ undetermined := by decide
theorem «99다51197-2_ok» : calibrated «99다51197-2» = unlawful := by decide
theorem «2000다24078-1_ok» : calibrated «2000다24078-1» = lawful := by decide
theorem «2000다24078-2_fail» : calibrated «2000다24078-2» ≠ unlawful := by decide
theorem «2001다39657-1_fail» : calibrated «2001다39657-1» ≠ undetermined := by decide
theorem «2001다63216-1_ok» : calibrated «2001다63216-1» = lawful := by decide
theorem «2001다47535-1_ok» : calibrated «2001다47535-1» = lawful := by decide
theorem «2001다48347-1_ok» : calibrated «2001다48347-1» = unlawful := by decide
theorem «2001다70702-1_ok» : calibrated «2001다70702-1» = unlawful := by decide
theorem «2000다24184-1_ok» : calibrated «2000다24184-1» = unlawful := by decide
theorem «2001다80204-1_ok» : calibrated «2001다80204-1» = unlawful := by decide
theorem «2001다84824-1_ok» : calibrated «2001다84824-1» = unlawful := by decide
theorem «2000다70460-1_ok» : calibrated «2000다70460-1» = lawful := by decide
theorem «2002다1796-1_ok» : calibrated «2002다1796-1» = lawful := by decide
theorem «2002다15467-1_ok» : calibrated «2002다15467-1» = lawful := by decide
theorem «2000다61466-1_ok» : calibrated «2000다61466-1» = unlawful := by decide
theorem «2000다61466-2_ok» : calibrated «2000다61466-2» = unlawful := by decide
theorem «2002다20957-1_ok» : calibrated «2002다20957-1» = lawful := by decide
theorem «2002다20957-2_ok» : calibrated «2002다20957-2» = lawful := by decide
theorem «2001다51725-1_ok» : calibrated «2001다51725-1» = lawful := by decide
theorem «2001다51725-2_ok» : calibrated «2001다51725-2» = unlawful := by decide
theorem «2002다38361-1_ok» : calibrated «2002다38361-1» = lawful := by decide
theorem «2002다70075-1_ok» : calibrated «2002다70075-1» = lawful := by decide
theorem «2003다10940-1_ok» : calibrated «2003다10940-1» = unlawful := by decide
theorem «2002다59351-1_ok» : calibrated «2002다59351-1» = lawful := by decide
theorem «2003다21445-1_ok» : calibrated «2003다21445-1» = unlawful := by decide
theorem «2003다25461-1_ok» : calibrated «2003다25461-1» = lawful := by decide
theorem «2003다2918-1_ok» : calibrated «2003다2918-1» = unlawful := by decide
theorem «2003다12717-1_ok» : calibrated «2003다12717-1» = lawful := by decide
theorem «2001다66291-1_ok» : calibrated «2001다66291-1» = unlawful := by decide
theorem «2001다66291-2_ok» : calibrated «2001다66291-2» = unlawful := by decide
theorem «2001다66291-3_ok» : calibrated «2001다66291-3» = lawful := by decide
theorem «2005다4529-1_ok» : calibrated «2005다4529-1» = lawful := by decide
theorem «2005다21166-1_fail» : calibrated «2005다21166-1» ≠ unlawful := by decide
theorem «2006다70516-1_ok» : calibrated «2006다70516-1» = lawful := by decide
theorem «2007다17475-1_ok» : calibrated «2007다17475-1» = lawful := by decide
theorem «2004다26133-1_ok» : calibrated «2004다26133-1» = lawful := by decide
theorem «2004다69741-1_ok» : calibrated «2004다69741-1» = unlawful := by decide
theorem «2007다45562-1_ok» : calibrated «2007다45562-1» = unlawful := by decide
theorem «2007다45562-2_fail» : calibrated «2007다45562-2» ≠ undetermined := by decide
theorem «2005다64255-1_fail» : calibrated «2005다64255-1» ≠ undetermined := by decide
theorem «2007다55088-1_fail» : calibrated «2007다55088-1» ≠ undetermined := by decide
theorem «2007다33224-1_ok» : calibrated «2007다33224-1» = unlawful := by decide
theorem «2007다33224-2_fail» : calibrated «2007다33224-2» ≠ undetermined := by decide
theorem «2007다54023-1_ok» : calibrated «2007다54023-1» = lawful := by decide
theorem «2007다38908-1_ok» : calibrated «2007다38908-1» = lawful := by decide
theorem «2007다23203-1_ok» : calibrated «2007다23203-1» = lawful := by decide
theorem «2006다17850-1_ok» : calibrated «2006다17850-1» = unlawful := by decide
theorem «2006다17850-2_ok» : calibrated «2006다17850-2» = unlawful := by decide
theorem «2006다17850-3_ok» : calibrated «2006다17850-3» = unlawful := by decide
theorem «2006다9255-1_ok» : calibrated «2006다9255-1» = unlawful := by decide
theorem «2008다65617-1_ok» : calibrated «2008다65617-1» = lawful := by decide
theorem «2009다15794-1_ok» : calibrated «2009다15794-1» = lawful := by decide
theorem «2009다26879-1_ok» : calibrated «2009다26879-1» = lawful := by decide
theorem «2010다12753-1_ok» : calibrated «2010다12753-1» = unlawful := by decide
theorem «2010다10276-1_fail» : calibrated «2010다10276-1» ≠ unlawful := by decide
theorem «2009다101275-1_ok» : calibrated «2009다101275-1» = lawful := by decide
theorem «2009다101275-2_ok» : calibrated «2009다101275-2» = lawful := by decide
theorem «2009다101275-3_ok» : calibrated «2009다101275-3» = lawful := by decide
theorem «2009다101275-4_ok» : calibrated «2009다101275-4» = unlawful := by decide
theorem «2010마900-1_ok» : calibrated «2010마900-1» = lawful := by decide
theorem «2010다43801-1_fail» : calibrated «2010다43801-1» ≠ unlawful := by decide
theorem «2010다42990-1_ok» : calibrated «2010다42990-1» = lawful := by decide
theorem «2012다45689-1_ok» : calibrated «2012다45689-1» = lawful := by decide
theorem «2013다27831-1_ok» : calibrated «2013다27831-1» = lawful := by decide
theorem «2013다62223-1_ok» : calibrated «2013다62223-1» = unlawful := by decide
theorem «2012다93794-1_fail» : calibrated «2012다93794-1» ≠ unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «99마4307-1_literal» : literal «99마4307-1» = unlawful := by decide
theorem «99다59306-1_literal» : literal «99다59306-1» = unlawful := by decide
theorem «99다66212-1_literal» : literal «99다66212-1» = unlawful := by decide
theorem «2000다1549-1_literal» : literal «2000다1549-1» = unlawful := by decide
theorem «99다69624-1_literal_fails» : literal «99다69624-1» ≠ undetermined := by decide
theorem «2000다8069-1_literal» : literal «2000다8069-1» = unlawful := by decide
theorem «2000다37012-1_literal» : literal «2000다37012-1» = lawful := by decide
theorem «2000다47682-1_literal» : literal «2000다47682-1» = unlawful := by decide
theorem «2000다55645-1_literal» : literal «2000다55645-1» = unlawful := by decide
theorem «2000다58026-1_literal» : literal «2000다58026-1» = lawful := by decide
theorem «2000다53397-1_literal_fails» : literal «2000다53397-1» ≠ undetermined := by decide
theorem «98다4552-1_literal_fails» : literal «98다4552-1» ≠ unlawful := by decide
theorem «2000다44799-1_literal» : literal «2000다44799-1» = unlawful := by decide
theorem «2001다8974-1_literal_fails» : literal «2001다8974-1» ≠ undetermined := by decide
theorem «2001다14733-1_literal» : literal «2001다14733-1» = unlawful := by decide
theorem «2001다18513-1_literal_fails» : literal «2001다18513-1» ≠ undetermined := by decide
theorem «99다51197-2_literal» : literal «99다51197-2» = unlawful := by decide
theorem «2000다24078-1_literal» : literal «2000다24078-1» = lawful := by decide
theorem «2000다24078-2_literal_fails» : literal «2000다24078-2» ≠ unlawful := by decide
theorem «2001다39657-1_literal_fails» : literal «2001다39657-1» ≠ undetermined := by decide
theorem «2001다63216-1_literal» : literal «2001다63216-1» = lawful := by decide
theorem «2001다47535-1_literal» : literal «2001다47535-1» = lawful := by decide
theorem «2001다48347-1_literal» : literal «2001다48347-1» = unlawful := by decide
theorem «2001다70702-1_literal» : literal «2001다70702-1» = unlawful := by decide
theorem «2000다24184-1_literal» : literal «2000다24184-1» = unlawful := by decide
theorem «2001다80204-1_literal» : literal «2001다80204-1» = unlawful := by decide
theorem «2001다84824-1_literal» : literal «2001다84824-1» = unlawful := by decide
theorem «2000다70460-1_literal» : literal «2000다70460-1» = lawful := by decide
theorem «2002다1796-1_literal» : literal «2002다1796-1» = lawful := by decide
theorem «2002다15467-1_literal» : literal «2002다15467-1» = lawful := by decide
theorem «2000다61466-1_literal» : literal «2000다61466-1» = unlawful := by decide
theorem «2000다61466-2_literal» : literal «2000다61466-2» = unlawful := by decide
theorem «2002다20957-1_literal» : literal «2002다20957-1» = lawful := by decide
theorem «2002다20957-2_literal» : literal «2002다20957-2» = lawful := by decide
theorem «2001다51725-1_literal» : literal «2001다51725-1» = lawful := by decide
theorem «2001다51725-2_literal» : literal «2001다51725-2» = unlawful := by decide
theorem «2002다38361-1_literal» : literal «2002다38361-1» = lawful := by decide
theorem «2002다70075-1_literal» : literal «2002다70075-1» = lawful := by decide
theorem «2003다10940-1_literal» : literal «2003다10940-1» = unlawful := by decide
theorem «2002다59351-1_literal» : literal «2002다59351-1» = lawful := by decide
theorem «2003다21445-1_literal» : literal «2003다21445-1» = unlawful := by decide
theorem «2003다25461-1_literal» : literal «2003다25461-1» = lawful := by decide
theorem «2003다2918-1_literal» : literal «2003다2918-1» = unlawful := by decide
theorem «2003다12717-1_literal» : literal «2003다12717-1» = lawful := by decide
theorem «2001다66291-1_literal_fails» : literal «2001다66291-1» ≠ unlawful := by decide
theorem «2001다66291-2_literal_fails» : literal «2001다66291-2» ≠ unlawful := by decide
theorem «2001다66291-3_literal» : literal «2001다66291-3» = lawful := by decide
theorem «2005다4529-1_literal» : literal «2005다4529-1» = lawful := by decide
theorem «2005다21166-1_literal_fails» : literal «2005다21166-1» ≠ unlawful := by decide
theorem «2006다70516-1_literal» : literal «2006다70516-1» = lawful := by decide
theorem «2007다17475-1_literal» : literal «2007다17475-1» = lawful := by decide
theorem «2004다26133-1_literal» : literal «2004다26133-1» = lawful := by decide
theorem «2004다69741-1_literal» : literal «2004다69741-1» = unlawful := by decide
theorem «2007다45562-1_literal» : literal «2007다45562-1» = unlawful := by decide
theorem «2007다45562-2_literal_fails» : literal «2007다45562-2» ≠ undetermined := by decide
theorem «2005다64255-1_literal_fails» : literal «2005다64255-1» ≠ undetermined := by decide
theorem «2007다55088-1_literal_fails» : literal «2007다55088-1» ≠ undetermined := by decide
theorem «2007다33224-1_literal» : literal «2007다33224-1» = unlawful := by decide
theorem «2007다33224-2_literal_fails» : literal «2007다33224-2» ≠ undetermined := by decide
theorem «2007다54023-1_literal» : literal «2007다54023-1» = lawful := by decide
theorem «2007다38908-1_literal» : literal «2007다38908-1» = lawful := by decide
theorem «2007다23203-1_literal» : literal «2007다23203-1» = lawful := by decide
theorem «2006다17850-1_literal» : literal «2006다17850-1» = unlawful := by decide
theorem «2006다17850-2_literal» : literal «2006다17850-2» = unlawful := by decide
theorem «2006다17850-3_literal» : literal «2006다17850-3» = unlawful := by decide
theorem «2006다9255-1_literal» : literal «2006다9255-1» = unlawful := by decide
theorem «2008다65617-1_literal» : literal «2008다65617-1» = lawful := by decide
theorem «2009다15794-1_literal» : literal «2009다15794-1» = lawful := by decide
theorem «2009다26879-1_literal» : literal «2009다26879-1» = lawful := by decide
theorem «2010다12753-1_literal» : literal «2010다12753-1» = unlawful := by decide
theorem «2010다10276-1_literal_fails» : literal «2010다10276-1» ≠ unlawful := by decide
theorem «2009다101275-1_literal» : literal «2009다101275-1» = lawful := by decide
theorem «2009다101275-2_literal» : literal «2009다101275-2» = lawful := by decide
theorem «2009다101275-3_literal» : literal «2009다101275-3» = lawful := by decide
theorem «2009다101275-4_literal» : literal «2009다101275-4» = unlawful := by decide
theorem «2010마900-1_literal» : literal «2010마900-1» = lawful := by decide
theorem «2010다43801-1_literal_fails» : literal «2010다43801-1» ≠ unlawful := by decide
theorem «2010다42990-1_literal» : literal «2010다42990-1» = lawful := by decide
theorem «2012다45689-1_literal» : literal «2012다45689-1» = lawful := by decide
theorem «2013다27831-1_literal» : literal «2013다27831-1» = lawful := by decide
theorem «2013다62223-1_literal» : literal «2013다62223-1» = unlawful := by decide
theorem «2012다93794-1_literal_fails» : literal «2012다93794-1» ≠ unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("99마4307-1", «99마4307-1», unlawful),
  ("99다59306-1", «99다59306-1», unlawful),
  ("99다66212-1", «99다66212-1», unlawful),
  ("2000다1549-1", «2000다1549-1», unlawful),
  ("99다69624-1", «99다69624-1», undetermined),
  ("2000다8069-1", «2000다8069-1», unlawful),
  ("2000다37012-1", «2000다37012-1», lawful),
  ("2000다47682-1", «2000다47682-1», unlawful),
  ("2000다55645-1", «2000다55645-1», unlawful),
  ("2000다58026-1", «2000다58026-1», lawful),
  ("2000다53397-1", «2000다53397-1», undetermined),
  ("98다4552-1", «98다4552-1», unlawful),
  ("2000다44799-1", «2000다44799-1», unlawful),
  ("2001다8974-1", «2001다8974-1», undetermined),
  ("2001다14733-1", «2001다14733-1», unlawful),
  ("2001다18513-1", «2001다18513-1», undetermined),
  ("99다51197-2", «99다51197-2», unlawful),
  ("2000다24078-1", «2000다24078-1», lawful),
  ("2000다24078-2", «2000다24078-2», unlawful),
  ("2001다39657-1", «2001다39657-1», undetermined),
  ("2001다63216-1", «2001다63216-1», lawful),
  ("2001다47535-1", «2001다47535-1», lawful),
  ("2001다48347-1", «2001다48347-1», unlawful),
  ("2001다70702-1", «2001다70702-1», unlawful),
  ("2000다24184-1", «2000다24184-1», unlawful),
  ("2001다80204-1", «2001다80204-1», unlawful),
  ("2001다84824-1", «2001다84824-1», unlawful),
  ("2000다70460-1", «2000다70460-1», lawful),
  ("2002다1796-1", «2002다1796-1», lawful),
  ("2002다15467-1", «2002다15467-1», lawful),
  ("2000다61466-1", «2000다61466-1», unlawful),
  ("2000다61466-2", «2000다61466-2», unlawful),
  ("2002다20957-1", «2002다20957-1», lawful),
  ("2002다20957-2", «2002다20957-2», lawful),
  ("2001다51725-1", «2001다51725-1», lawful),
  ("2001다51725-2", «2001다51725-2», unlawful),
  ("2002다38361-1", «2002다38361-1», lawful),
  ("2002다70075-1", «2002다70075-1», lawful),
  ("2003다10940-1", «2003다10940-1», unlawful),
  ("2002다59351-1", «2002다59351-1», lawful),
  ("2003다21445-1", «2003다21445-1», unlawful),
  ("2003다25461-1", «2003다25461-1», lawful),
  ("2003다2918-1", «2003다2918-1», unlawful),
  ("2003다12717-1", «2003다12717-1», lawful),
  ("2001다66291-1", «2001다66291-1», unlawful),
  ("2001다66291-2", «2001다66291-2», unlawful),
  ("2001다66291-3", «2001다66291-3», lawful),
  ("2005다4529-1", «2005다4529-1», lawful),
  ("2005다21166-1", «2005다21166-1», unlawful),
  ("2006다70516-1", «2006다70516-1», lawful),
  ("2007다17475-1", «2007다17475-1», lawful),
  ("2004다26133-1", «2004다26133-1», lawful),
  ("2004다69741-1", «2004다69741-1», unlawful),
  ("2007다45562-1", «2007다45562-1», unlawful),
  ("2007다45562-2", «2007다45562-2», undetermined),
  ("2005다64255-1", «2005다64255-1», undetermined),
  ("2007다55088-1", «2007다55088-1», undetermined),
  ("2007다33224-1", «2007다33224-1», unlawful),
  ("2007다33224-2", «2007다33224-2», undetermined),
  ("2007다54023-1", «2007다54023-1», lawful),
  ("2007다38908-1", «2007다38908-1», lawful),
  ("2007다23203-1", «2007다23203-1», lawful),
  ("2006다17850-1", «2006다17850-1», unlawful),
  ("2006다17850-2", «2006다17850-2», unlawful),
  ("2006다17850-3", «2006다17850-3», unlawful),
  ("2006다9255-1", «2006다9255-1», unlawful),
  ("2008다65617-1", «2008다65617-1», lawful),
  ("2009다15794-1", «2009다15794-1», lawful),
  ("2009다26879-1", «2009다26879-1», lawful),
  ("2010다12753-1", «2010다12753-1», unlawful),
  ("2010다10276-1", «2010다10276-1», unlawful),
  ("2009다101275-1", «2009다101275-1», lawful),
  ("2009다101275-2", «2009다101275-2», lawful),
  ("2009다101275-3", «2009다101275-3», lawful),
  ("2009다101275-4", «2009다101275-4», unlawful),
  ("2010마900-1", «2010마900-1», lawful),
  ("2010다43801-1", «2010다43801-1», unlawful),
  ("2010다42990-1", «2010다42990-1», lawful),
  ("2012다45689-1", «2012다45689-1», lawful),
  ("2013다27831-1", «2013다27831-1», lawful),
  ("2013다62223-1", «2013다62223-1», unlawful),
  ("2012다93794-1", «2012다93794-1», unlawful)
]

end VJK.Civil.Lease.Calibration
