import VerifiedJudgeKr.Civil.Lease

/-!
# 주택임대차 대항력·우선변제 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/lease3/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Civil.Lease.Validation

open Verdict

/-- 2014다218030-1 (선고 20161013). 원심은 외국국적동포의 국내거소신고에 공시기능이 없다는 이유로 재외국민인 피고가 대항력을 취득하지 못했다고 보았다. 대법원은 외국인등록·국내거소신고에 주민등록과 동일한 효과가 인정되고 가족의 주민등록도 대항요건에 포함되므로, 아파트를 인도받은 피고는 동거가족의 국내거소신고로 대항력을 취득하였다며 원심을 파기환송하였다. 최선순위 근저당 설정일은 판결에 나타나지 -/
def «2014다218030-1» : Facts := { date := 20070719, kind := .opposability, region := some .seoul, deposit := some 330000000, genuine := some true, delivered := some true, registration := some true, maintained := some true, fixedDate := some true }

/-- 2015다14136-2 (선고 20161013). 원심은 외국인등록에 주민등록과 같은 공시기능이 없다며 원고가 대항요건을 갖추지 못해 우선변제권이 없다고 보았다. 대법원은 외국인인 배우자·자녀의 외국인등록 및 체류지변경신고(2012. 1. 3.)는 주민등록과 동일한 효과가 있어 원고가 대항력을 취득하였다며 원심을 파기환송하였다(1차 근저당 2010. 8. 31.보다는 늦고 2차 근저당 2012. 4. 13 -/
def «2015다14136-2» : Facts := { date := 20120103, kind := .priority, region := some .seoul, deposit := some 450000000, genuine := some true, delivered := some true, registration := some true, fixedDate := some true, claimFiled := some true }

/-- 2014다32014-1 (선고 20170112). 대항요건과 확정일자를 갖춘 임차인은 구 개인채무자회생법 제46조 제1항에 따라 별제권자에 준하여 보호되므로, 우선변제권 한도 내 보증금반환채권은 개인회생채권자목록에 기재되지 아니한 청구권으로서 면책 효력이 미치지 않는다. 확정판결의 집행력이 배제될 수 없다는 원심 결론을 유지하였다. -/
def «2014다32014-1» : Facts := { date := 20170112, kind := .priority }

/-- 2016다248431-1 (선고 20170407). 피고 1은 2008. 8. 8. 인도·전입·확정일자를 갖추어 2012. 6. 1. 1순위 근저당보다 앞선 대항력과 우선변제권을 가졌다. 그러나 매각물건명세서에 공시된 배당요구 내용을 신뢰해 보증금 인수가 없다는 전제로 매수한 원고들에게, 무상거주확인서로 배당을 못 받게 되었다는 사정을 들어 대항력을 주장하는 것은 신의칙에 위반된다고 본 원심을 유지하였다. -/
def «2016다248431-1» : Facts := { date := 20080808, kind := .opposability, deposit := some 240000000, genuine := some true, delivered := some true, registration := some true, maintained := some true, beforeSenior := some true, fixedDate := some true, claimFiled := some true }

/-- 2017다212194-1 (선고 20170829). 원심은 원고 2가 종전 아파트에 거주했고 짐이 적었다는 이유로 2012. 7. 16.경 인도를 부정하고, 보증금 잔금 지급 전에 전세권등기(2012. 8. 2.)를 마친 피고보다 우선하지 못한다고 보았다. 대법원은 빈 주택의 자동문 비밀번호를 받고 2012. 7. 17. 짐을 옮겼으므로 늦어도 그날 인도받았고, 보증금 전액 지급은 우선변제권 요건이 아니므로 -/
def «2017다212194-1» : Facts := { date := 20120717, kind := .priority, region := some .metroCity, deposit := some 65000000, genuine := some true, delivered := some true, registration := some true, fixedDate := some true }

/-- 2017다48300-1 (선고 20180213). 소액임차인은 담보물권자뿐 아니라 확정일자 임차인에도 우선한다. 시행령 부칙 경과규정은 상대적으로 적용되므로, 근저당권자와의 관계에서는 2010. 7. 21. 개정 전 시행령(2,000만 원), 확정일자 임차인인 원고와의 관계에서는 2013. 12. 30. 개정 전 시행령(2,500만 원)이 적용되어 피고들이 각 500만 원을 원고보다 우선 변제받는다고 본  -/
def «2017다48300-1» : Facts := { date := 20180213, kind := .small, region := some .seoul, smallByCourt := some true }

/-- 2018다201610-1 (선고 20180619). 임차인 소외 1은 대항력 있는 임차인이므로 아파트 양수인 소외 2가 임대인 지위를 당연승계하여 보증금반환채무를 면책적으로 인수하고, 질권 설정 승낙이 있었더라도 양도인인 피고는 보증금반환채무를 면한다고 본 원심을 유지하였다(질권자 원고 패소). -/
def «2018다201610-1» : Facts := { date := 20180619, kind := .opposability, genuine := some true, delivered := some true, registration := some true }

/-- 2015다254224-1 (선고 20180928). 원심은 외국국적동포인 원고가 대항력을 취득하지 못했다고 보아 종전 임대인(상속인)인 피고에게 보증금 반환을 명하였다. 대법원은 원고가 아파트를 인도받고 국내거소신고를 하여 대항력을 취득하였으므로 양수인 소외 4가 임대인 지위를 승계하고 피고의 보증금반환채무는 소멸하였다며 파기환송하였다(임차인의 대항력은 인정, 그 결과 원고의 피고에 대한 청구는 배척되는 방 -/
def «2015다254224-1» : Facts := { date := 20090310, kind := .opposability, deposit := some 700000000, genuine := some true, delivered := some true, registration := some true }

/-- 2018다44879-1 (선고 20190328). 위탁자 대운산업개발은 임대 당시 수탁자 승낙이 없어 임대권한이 없었으나 2014. 4. 8. 신탁재산 귀속으로 소유권을 회복하여 적법한 임대권한을 취득하였다. 원고의 주민등록은 전입신고일(2014. 1. 27.)부터 임차권 매개 점유를 공시하고 있었으므로 원고는 소유권이전등기 즉시 대항력을 취득하였고, 같은 날 설정된 포항서부신협 근저당은 그 이후이므로 경 -/
def «2018다44879-1» : Facts := { date := 20140127, kind := .opposability, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true }

/-- 2015다254507-1 (선고 20190411). 재외국민인 피고는 2013. 9. 30. 주택을 인도받고 거소이전신고를 하였고(경매개시 2014. 1. 13. 전), 집행법원은 소액임차보증금 1,900만 원 등을 배당하였다. 원심은 거소이전신고로는 대항요건을 갖추지 못했다고 보아 근저당권자 원고의 배당이의를 인용하였으나, 대법원은 출입국관리법 제88조의2 제2항을 유추적용하여 거소이전신고 시 전입신고가  -/
def «2015다254507-1» : Facts := { date := 20190411, kind := .small, region := some .overcrowded, deposit := some 25000000, genuine := some true, delivered := some true, registration := some true, maintained := some true, fixedDate := some true, claimFiled := some true, smallByCourt := some true, beforeAuction := some true }

/-- 2020다38952-1 (선고 20200820). 원심은 피고 2가 가장임차인이라는 원고 주장을 배척하였고, 대법원은 채증법칙 위반 등이 없다며 원고의 상고를 기각하였다. -/
def «2020다38952-1» : Facts := { date := 20200820, kind := .priority, region := some .other, genuine := some true }

/-- 2020다38952-2 (선고 20200820). 원심은 실제 임대인이 소외 1이고 소유명의 이전이 이례적이라는 등의 사정으로 피고 1이 새로 임차인이 되었다고 보기 어렵다며 배당표를 경정하였다. 대법원은 그 사정은 임대인이 누구인지에 관한 의심일 뿐 통정허위표시·가장임차인 여부와 별개이고, 종전 임대차는 선행 경매로 종료되었으며 피고 1이 계속 점유하고 보증금 일부를 송금한 점에 비추어 2015. 8.  -/
def «2020다38952-2» : Facts := { date := 20200820, kind := .priority, region := some .other, genuine := some true, delivered := some true }

/-- 2021다238650-1 (선고 20211028). 공동임차인 중 소외 1만 전입신고를 하였으나 그 대항력은 임대차 전체에 미치므로, 보증금 지분을 별도로 정했더라도 보증금반환채무 전부가 양수인에게 이전되고 양도인인 피고의 채무는 소멸한다. 원심이 보증금반환채권을 불가분채권으로 단정한 것은 부적절하나 결론은 정당하다고 보았다(이 부분 원고의 상고이유 배척). -/
def «2021다238650-1» : Facts := { date := 20211028, kind := .opposability, deposit := some 200000000, genuine := some true, delivered := some true, registration := some true }

/-- 2021다251929-1 (선고 20211111). 원고는 대항력과 우선변제권을 갖추고도 배당요구를 하지 않았는데 이는 매수인에게 임대차 존속을 주장하기 위한 것으로 보아야 하고, 경매 중 해지통지나 내용증명만으로 승계에 대한 이의로 볼 수 없다. 따라서 경매 매수인(예비적 피고)이 임대인 지위를 승계하고 종전 임대인(주위적 피고)은 보증금반환채무를 면한다며, 이의를 인정한 원심을 파기환송하였다. -/
def «2021다251929-1» : Facts := { date := 20150430, kind := .opposability, region := some .overcrowded, deposit := some 180000000, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true, fixedDate := some true, claimFiled := some false }

/-- 2019다300095-1 (선고 20220217). 신탁계약상 수탁자 사전승낙 아래 위탁자 명의로 임대하도록 약정되고 이것이 신탁원부에 기재되어 임차인에게도 대항할 수 있으므로 보증금반환채무는 위탁자 케이피에게 있다. 수탁자가 임대인 지위에 있지 않은 이상 수탁자로부터 공매로 소유권을 취득한 원고도 제3조 제4항에 따라 임대인 지위를 승계하지 않는다며 피고(임차인)의 반소를 기각한 원심을 유지하였다. -/
def «2019다300095-1» : Facts := { date := 20220217, kind := .opposability, genuine := some true, delivered := some true, registration := some true, fixedDate := some true }

/-- 2021다210720-1 (선고 20220317). 원고는 2011. 1.경 명의수탁자 소외인으로부터 임차하여 대항요건을 갖추었으므로 부동산실명법 제4조 제3항의 제3자에 해당한다. 따라서 소외인 명의 등기를 말소하고 2018. 11.경 소유권이전등기를 마친 명의신탁자 피고에게 임차권을 대항할 수 있고 피고는 제3조 제4항에 따라 임대인 지위를 승계한다며, 승계를 부정한 원심을 파기환송하였다. -/
def «2021다210720-1» : Facts := { date := 20220317, kind := .opposability, genuine := some true, delivered := some true, registration := some true }

/-- 2016다255361-3 (선고 20220526). 원고들은 아파트를 인도받고 전입신고를 마쳤고, 수탁자인 대한주택보증은 신탁으로 소유권과 관리·처분권을 종국적으로 이전받아 임대인 지위를 승계하였으므로 피고(위탁자)는 원고들에게 임대보증금 인상액 등을 직접 청구할 수 없다고 본 원심을 유지하였다. -/
def «2016다255361-3» : Facts := { date := 20220526, kind := .opposability, region := some .overcrowded, genuine := some true, delivered := some true, registration := some true }

/-- 2022다255126-1 (선고 20230202). 대항력과 우선변제권을 겸유한 임차인이 배당요구를 하였으나 전액 배당받지 못하면 대항요건을 유지하여 임대차 존속을 주장할 수 있고, 이는 보증금반환채권을 양수한 금융기관이 배당요구를 하여 일부를 배당받은 경우도 같다. 임차인 소외인의 대항력이 유지되어 매수인인 피고들이 임대인 지위를 승계하고 대위변제한 원고(HUG)에게 지급의무가 있다고 본 원심을 유지하였다 -/
def «2022다255126-1» : Facts := { date := 20230202, kind := .opposability, genuine := some true, delivered := some true, registration := some true, maintained := some true, claimFiled := some true }

/-- 2023다201218-1 (선고 20230518). 소외 1은 분양계약에 기해 임대권한을 부여받고 잔금 일부 지급 후 주택을 인도받은 매수인으로서 적법하게 임대할 수 있었고, 원고는 해제(2018. 3. 9.) 전에 인도와 전입신고(2018. 3. 2.)로 대항요건을 갖추었으므로 민법 제548조 제1항 단서의 제3자로서 소외 3이나 양수인 피고 1에게 임차권을 대항할 수 있다. 이를 부정한 원심을 파기환송하 -/
def «2023다201218-1» : Facts := { date := 20180302, kind := .opposability, region := some .other, deposit := some 89000000, genuine := some true, delivered := some true, registration := some true, fixedDate := some true }

/-- 2020다276914-1 (선고 20230629). 원고는 매수인의 소유권 취득 전인 2018. 8. 20. 전출하여 대항력을 상실하였으므로 매수인은 임대인 지위를 승계하지 않고 종전 임대인인 피고가 잔여 보증금 반환의무를 진다. 원심은 원고가 현황조사 후 전출해 대항력 있는 임차인 외관을 만들었다며 신의칙 위반으로 청구를 배척하였으나, 대법원은 승계를 원하지 않는 임차인은 그 구속을 면할 수 있어 신의칙  -/
def «2020다276914-1» : Facts := { date := 20160414, kind := .opposability, deposit := some 185000000, genuine := some true, registration := some true, maintained := some false, fixedDate := some true }

/-- 2022다246610-1 (선고 20230927). 피고는 대항력과 우선변제권을 겸유한 임차인으로서 배당요구를 하였으나 전혀 배당받지 못하였으므로 매수인인 원고에게 보증금 반환 시까지 임대차 존속을 주장할 수 있고, 제3조의3 제6항은 제8조 최우선변제권만 배제할 뿐 선순위 임차권등기의 존재가 대항력·우선변제권의 소극적 요건이 아니라고 본 원심을 유지하였다. -/
def «2022다246610-1» : Facts := { date := 20230927, kind := .opposability, genuine := some true, maintained := some true, claimFiled := some true }

/-- 2023다226866-1 (선고 20231214). 제3조 제3항의 '직원'은 주식회사의 경우 대표이사 또는 사내이사로 등기된 사람을 제외한 사람을 말하므로, 대표이사 겸 사내이사인 소외인이 인도받고 전입신고를 한 것으로는 요건을 갖추지 못해 피고 법인은 보호대상 임차인이 아니고 계약갱신요구권도 없다. 원심이 업무관련성·지리적 근접성·임대료 액수 등을 고려한 것은 부적절하나 결론은 정당하다고 보았다. -/
def «2023다226866-1» : Facts := { date := 20231214, kind := .opposability, deposit := some 200000000, genuine := some true, delivered := some true, registration := some false }

/-- 2024다215542-1 (선고 20240613). 법인은 주민등록을 할 수 없으므로 제3조 제2항·제3항의 경우를 제외하고 제3조가 적용되지 않아, 법인 임차인에게는 제3조 제4항의 당연승계가 원칙적으로 적용되지 않는다. 따라서 면책적 채무인수 등 특별한 사정이 없는 한 종전 임대인의 법인에 대한 보증금반환채무는 주택 양도에도 소멸하지 않는다(대항력은 부정되나 종전 임대인에 대한 청구는 유지되는 방향). -/
def «2024다215542-1» : Facts := { date := 20240613, kind := .opposability, deposit := some 250000000, registration := some false }

/-- 2024다249378-1 (선고 20241025). 주택 임차인이 법인이면 제3조 제2항·제3항의 경우를 제외하고 제3조 제4항이 원칙적으로 적용되지 않아 양수인이 임대인 지위를 당연승계하지 않으므로, 면책적 채무인수 등 특별한 사정이 없으면 종전 임대인인 피고의 보증금반환채무는 소멸하지 않는다(법인 임차인의 대항력은 부정되나 종전 임대인에 대한 청구는 유지되는 방향). -/
def «2024다249378-1» : Facts := { date := 20241025, kind := .opposability, region := some .metroCity, deposit := some 86000000, registration := some false }

/-- 2024다326398-1 (선고 20250415). 원심은 강제경매 개시 전에 임차권등기가 마쳐진 이상 등기 전 퇴거(2019. 4. 5.)에도 대항력이 유지된다고 보았다. 대법원은 대항요건은 존속해야 하므로 점유 상실 시 대항력이 소멸하고 이후 임차권등기(2019. 4. 8.)로는 소급 회복되지 않고 새 대항력만 생기므로, 2018. 1. 5. 근저당이 선순위가 되어 경매 매수인인 피고에게 대항할 수 없다 -/
def «2024다326398-1» : Facts := { date := 20170227, kind := .opposability, deposit := some 95000000, genuine := some true, delivered := some true, registration := some true, maintained := some false, beforeSenior := some true, fixedDate := some true }

/-- 2024다268508-1 (선고 20250814). 원고는 소유자로서 이미 임대인 지위에 있었고, 선순위 가등기 본등기로 소유권을 잃을 것에 대비해 보증금 상당액을 회수하려는 것이 임차권 양수의 주된 목적이었으며, 소유자로서의 점유와 주민등록은 임차권 매개 점유임을 제3자가 인식할 수 있는 공시가 아니므로 대항력을 취득하지 못한다. 대항력을 인정해 가등기권자로부터 매수한 피고에게 보증금 반환을 명한 원심을  -/
def «2024다268508-1» : Facts := { date := 20180402, kind := .opposability, deposit := some 150000000, genuine := some false, delivered := some true, registration := some false }

/-- 2025다211354-1 (선고 20251204). 원심은 입주자가 계약 목적물이 아닌 205호를 인도받아 대항요건을 갖추지 못했다고 보았으나, 대법원은 다가구주택은 지번만으로 전입신고가 유효하고 건물 일부를 인도받아 점유하면 다른 호실이어도 인도 요건을 갖추므로 원고(제3조 제2항 법인)는 대항력을 취득하였다고 보았다. 그 결과 양수인이 임대인 지위를 승계하고 양도인인 피고의 보증금반환채무는 소멸하므로,  -/
def «2025다211354-1» : Facts := { date := 20150327, kind := .opposability, region := some .other, deposit := some 40000000, genuine := some true, delivered := some true, registration := some true }

/-- 2025다213466-1 (선고 20260108). 대항요건은 대항력 유지를 위해서도 계속 존속해야 하므로, 임차인 소외 1이 2019. 12. 16. 임차주택의 소유권이전등기를 마친 이후 그 주민등록은 임대차의 유효한 공시방법이 될 수 없어 대항력은 소유권 취득 시 소멸하고 우선변제권도 상실된다. 따라서 보증약관 제22조 제1호에 따라 주택도시보증공사의 보증채무가 면책되었다고 본 원심을 유지하였다. -/
def «2025다213466-1» : Facts := { date := 20180412, kind := .opposability, region := some .seoul, deposit := some 450000000, genuine := some true, registration := some true, maintained := some false, fixedDate := some true }

/-- 2025다210305-1 (선고 20260226). 입주자 소외 2가 2017. 12. 8. 주택의 소유권이전등기를 마친 이후에는 그 주민등록이 임차권 매개 점유를 공시하지 못하므로 법인 임차인인 피고의 대항력은 소유권 취득 시 소멸하고 우선변제권도 상실된다. 따라서 같은 날 설정된 근저당권의 양수인인 원고에 우선하여 배당받을 수 없다고 본 원심을 유지하였다. -/
def «2025다210305-1» : Facts := { date := 20260226, kind := .priority, genuine := some true, delivered := some true, registration := some true, maintained := some false, fixedDate := some true }

theorem «2014다218030-1_ok» : calibrated «2014다218030-1» = lawful := by decide
theorem «2015다14136-2_ok» : calibrated «2015다14136-2» = lawful := by decide
theorem «2014다32014-1_ok» : calibrated «2014다32014-1» = lawful := by decide
theorem «2016다248431-1_fail» : calibrated «2016다248431-1» ≠ unlawful := by decide
theorem «2017다212194-1_ok» : calibrated «2017다212194-1» = lawful := by decide
theorem «2017다48300-1_ok» : calibrated «2017다48300-1» = lawful := by decide
theorem «2018다201610-1_ok» : calibrated «2018다201610-1» = lawful := by decide
theorem «2015다254224-1_ok» : calibrated «2015다254224-1» = lawful := by decide
theorem «2018다44879-1_ok» : calibrated «2018다44879-1» = lawful := by decide
theorem «2015다254507-1_ok» : calibrated «2015다254507-1» = lawful := by decide
theorem «2020다38952-1_ok» : calibrated «2020다38952-1» = lawful := by decide
theorem «2020다38952-2_ok» : calibrated «2020다38952-2» = lawful := by decide
theorem «2021다238650-1_ok» : calibrated «2021다238650-1» = lawful := by decide
theorem «2021다251929-1_ok» : calibrated «2021다251929-1» = lawful := by decide
theorem «2019다300095-1_fail» : calibrated «2019다300095-1» ≠ unlawful := by decide
theorem «2021다210720-1_ok» : calibrated «2021다210720-1» = lawful := by decide
theorem «2016다255361-3_ok» : calibrated «2016다255361-3» = lawful := by decide
theorem «2022다255126-1_ok» : calibrated «2022다255126-1» = lawful := by decide
theorem «2023다201218-1_ok» : calibrated «2023다201218-1» = lawful := by decide
theorem «2020다276914-1_ok» : calibrated «2020다276914-1» = unlawful := by decide
theorem «2022다246610-1_ok» : calibrated «2022다246610-1» = lawful := by decide
theorem «2023다226866-1_ok» : calibrated «2023다226866-1» = unlawful := by decide
theorem «2024다215542-1_ok» : calibrated «2024다215542-1» = unlawful := by decide
theorem «2024다249378-1_ok» : calibrated «2024다249378-1» = unlawful := by decide
theorem «2024다326398-1_ok» : calibrated «2024다326398-1» = unlawful := by decide
theorem «2024다268508-1_ok» : calibrated «2024다268508-1» = unlawful := by decide
theorem «2025다211354-1_ok» : calibrated «2025다211354-1» = lawful := by decide
theorem «2025다213466-1_ok» : calibrated «2025다213466-1» = unlawful := by decide
theorem «2025다210305-1_ok» : calibrated «2025다210305-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014다218030-1_literal» : literal «2014다218030-1» = lawful := by decide
theorem «2015다14136-2_literal» : literal «2015다14136-2» = lawful := by decide
theorem «2014다32014-1_literal» : literal «2014다32014-1» = lawful := by decide
theorem «2016다248431-1_literal_fails» : literal «2016다248431-1» ≠ unlawful := by decide
theorem «2017다212194-1_literal» : literal «2017다212194-1» = lawful := by decide
theorem «2017다48300-1_literal» : literal «2017다48300-1» = lawful := by decide
theorem «2018다201610-1_literal» : literal «2018다201610-1» = lawful := by decide
theorem «2015다254224-1_literal» : literal «2015다254224-1» = lawful := by decide
theorem «2018다44879-1_literal» : literal «2018다44879-1» = lawful := by decide
theorem «2015다254507-1_literal» : literal «2015다254507-1» = lawful := by decide
theorem «2020다38952-1_literal» : literal «2020다38952-1» = lawful := by decide
theorem «2020다38952-2_literal» : literal «2020다38952-2» = lawful := by decide
theorem «2021다238650-1_literal» : literal «2021다238650-1» = lawful := by decide
theorem «2021다251929-1_literal» : literal «2021다251929-1» = lawful := by decide
theorem «2019다300095-1_literal_fails» : literal «2019다300095-1» ≠ unlawful := by decide
theorem «2021다210720-1_literal» : literal «2021다210720-1» = lawful := by decide
theorem «2016다255361-3_literal» : literal «2016다255361-3» = lawful := by decide
theorem «2022다255126-1_literal» : literal «2022다255126-1» = lawful := by decide
theorem «2023다201218-1_literal» : literal «2023다201218-1» = lawful := by decide
theorem «2020다276914-1_literal» : literal «2020다276914-1» = unlawful := by decide
theorem «2022다246610-1_literal» : literal «2022다246610-1» = lawful := by decide
theorem «2023다226866-1_literal» : literal «2023다226866-1» = unlawful := by decide
theorem «2024다215542-1_literal» : literal «2024다215542-1» = unlawful := by decide
theorem «2024다249378-1_literal» : literal «2024다249378-1» = unlawful := by decide
theorem «2024다326398-1_literal» : literal «2024다326398-1» = unlawful := by decide
theorem «2024다268508-1_literal» : literal «2024다268508-1» = unlawful := by decide
theorem «2025다211354-1_literal» : literal «2025다211354-1» = lawful := by decide
theorem «2025다213466-1_literal» : literal «2025다213466-1» = unlawful := by decide
theorem «2025다210305-1_literal» : literal «2025다210305-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014다218030-1", «2014다218030-1», lawful),
  ("2015다14136-2", «2015다14136-2», lawful),
  ("2014다32014-1", «2014다32014-1», lawful),
  ("2016다248431-1", «2016다248431-1», unlawful),
  ("2017다212194-1", «2017다212194-1», lawful),
  ("2017다48300-1", «2017다48300-1», lawful),
  ("2018다201610-1", «2018다201610-1», lawful),
  ("2015다254224-1", «2015다254224-1», lawful),
  ("2018다44879-1", «2018다44879-1», lawful),
  ("2015다254507-1", «2015다254507-1», lawful),
  ("2020다38952-1", «2020다38952-1», lawful),
  ("2020다38952-2", «2020다38952-2», lawful),
  ("2021다238650-1", «2021다238650-1», lawful),
  ("2021다251929-1", «2021다251929-1», lawful),
  ("2019다300095-1", «2019다300095-1», unlawful),
  ("2021다210720-1", «2021다210720-1», lawful),
  ("2016다255361-3", «2016다255361-3», lawful),
  ("2022다255126-1", «2022다255126-1», lawful),
  ("2023다201218-1", «2023다201218-1», lawful),
  ("2020다276914-1", «2020다276914-1», unlawful),
  ("2022다246610-1", «2022다246610-1», lawful),
  ("2023다226866-1", «2023다226866-1», unlawful),
  ("2024다215542-1", «2024다215542-1», unlawful),
  ("2024다249378-1", «2024다249378-1», unlawful),
  ("2024다326398-1", «2024다326398-1», unlawful),
  ("2024다268508-1", «2024다268508-1», unlawful),
  ("2025다211354-1", «2025다211354-1», lawful),
  ("2025다213466-1", «2025다213466-1», unlawful),
  ("2025다210305-1", «2025다210305-1», unlawful)
]

end VJK.Civil.Lease.Validation
