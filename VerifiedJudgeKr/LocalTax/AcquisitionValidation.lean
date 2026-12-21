import VerifiedJudgeKr.LocalTax.Acquisition

/-!
# 취득세 납세의무 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/acq7/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.Acquisition.Validation

open Verdict

/-- 2011두28714-1 (선고 20150115). 신탁등기로 소유권이 대내외적으로 수탁자에게 완전히 이전되므로, 법인 부동산이 신탁된 후 과점주주가 되거나 지분이 증가한 경우 특별한 사정이 없는 한 신탁 부동산을 법인 보유 부동산으로 보아 간주취득세를 부과할 수 없다고 하였다. 신탁 부동산에도 과세할 수 있다고 본 원심을 파기환송하였다. -/
def «2011두28714-1» : Facts := { date := 20071231, branch := .oligopoly, ratioAfter := some 10000, atEstablishment := some false, acquisitionAct := some true, propertyExcluded := some true }

/-- 2011두28714-2 (선고 20150115). 간주취득세는 과점주주가 될 당시 법인이 부동산을 소유할 것을 요건으로 하는데, 법인(푸룸시티)과 매도인이 2007. 3. 23. 소급적 소멸을 목적으로 매매계약을 합의해제하여 소유권이 매도인에게 당연 복귀되었으므로 원고가 발행주식 전부를 취득한 2007. 6. 26. 당시 법인 소유가 아니었다고 보았다. 말소등기가 없다는 이유로 과세를 적법하다고 본 원심을 -/
def «2011두28714-2» : Facts := { date := 20071231, branch := .oligopoly, ratioAfter := some 10000, atEstablishment := some false, acquisitionAct := some true, propertyExcluded := some true }

/-- 2010두1804-1 (선고 20151029). 원심은 제3자로부터 매입하며 이미 취득세를 납부한 토지에 대해 대지권등기를 이유로 다시 한 신고는 이중납세로서 당연무효라고 전제하였고, 대법원은 비조합원용 토지 중 제3자 매입 토지 면적은 실지귀속을 구분할 수 없으면 제3자 매입 토지 면적으로 우선 산정해야 한다고 하여 면적 비율로 안분한 원심을 파기환송하였다. -/
def «2010두1804-1» : Facts := { date := 20081231, branch := .acquire, kind := some .purchase, registered := some true, role := some .other, earlierAcquisition := some true }

/-- 2016두44391-1 (선고 20161027). 토지 잔대금·연부금 일부를 2012. 2. 29.자 상계합의로 처리하고 차액을 지급한 이상 그 범위에서 대금지급은 확정적 효력이 있고, 건물 완공 시까지 효력이 유보된 지급기한 연장으로 볼 수 없어 그 시점에 사실상 취득이 이루어졌다고 보았다. 원심을 지지하였다. -/
def «2016두44391-1» : Facts := { date := 20120229, branch := .acquire, kind := some .purchase, paid := some true, role := some .buyer }

/-- 2014두13706-1 (선고 20170531). 원고는 설립 시부터 2005. 5. 30.까지 명의신탁 형태로 발행주식 전부를 보유한 실질 1인 주주였고, 소외 5 등에의 이전은 투자금 보전을 위한 양도담보여서 그 반환에 따른 명의개서는 '주식을 취득하여 과점주주가 된 경우'가 아니며, 설령 취득이더라도 5년 내 최고비율보다 증가하지 않아 비과세라는 원심을 지지하였다. 과점주주 해당 및 지분율 증가는 주 -/
def «2014두13706-1» : Facts := { date := 20071231, branch := .oligopoly, ratioBefore := some 10000, ratioAfter := some 7967, atEstablishment := some false, actualControl := some true, acquisitionAct := some false }

/-- 2014두43554-1 (선고 20170608). 분양보증회사가 신탁계약을 원인으로 토지를 이전받은 것 자체가 '부동산 취득'에 해당하고, 이후 분양대금 환급이나 제3자 매각으로 같은 토지를 재차 취득한 것으로 볼 수 없으며, 당초 신탁 취득이 비과세되었다고 달리 볼 것이 아니라고 보았다. 새로운 취득으로 보아 한 부과처분을 위법하다고 한 원심을 지지하였다. -/
def «2014두43554-1» : Facts := { date := 20101231, branch := .acquire, kind := some .trust, registered := some true, role := some .other, earlierAcquisition := some true }

/-- 2015두49696-2 (선고 20170608). 분양보증회사가 신탁계약을 원인으로 토지를 이전받은 것이 이미 '부동산 취득'이므로 이후 분양대금 대부분을 환급했더라도 다시 취득한 것이 아니고, 신탁 취득이 비과세되었다고 달리 볼 것이 아니라며 처분을 위법하다고 본 원심을 지지하였다. -/
def «2015두49696-2» : Facts := { date := 20101231, branch := .acquire, kind := some .trust, registered := some true, role := some .other, earlierAcquisition := some true }

/-- 2015두60808-1 (선고 20170608). 원고는 2007. 11. 19. 신탁을 원인으로 토지 소유권이전등기를 받아 이미 '부동산 취득'을 하였으므로, 2009. 11. 26.경까지 보증사고로 분양대금을 환급했더라도 이미 취득한 토지를 다시 취득한 것이 아니며, 신탁 취득이 비과세되었다고 달리 볼 것도 아니라고 보았다. 처분을 위법하다고 한 원심을 지지하였다. -/
def «2015두60808-1» : Facts := { date := 20101231, branch := .acquire, kind := some .trust, registered := some true, role := some .other, earlierAcquisition := some true }

/-- 2015두44363-1 (선고 20170615). 분양보증회사가 신탁계약을 원인으로 토지를 이전받는 것이 '부동산 취득'이고 다만 비과세될 뿐이므로, 분양대금을 환급했다는 사정만으로 별도의 취득행위가 있다고 볼 수 없다는 원심을 지지하여 피고들의 상고를 기각하였다. -/
def «2015두44363-1» : Facts := { date := 20101231, branch := .acquire, kind := some .trust, registered := some true, role := some .other, earlierAcquisition := some true }

/-- 2012두28414-1 (선고 20170711). 임원들이 업무약정(명의신탁약정)에 따라 직접 계약당사자로 매매계약을 체결하였고 원고에게 법률효과를 귀속시킬 특별한 사정이 없어 계약명의신탁이므로, 원고가 대금을 사실상 부담했더라도 사실상 취득이 아니어서 납세의무가 없다고 보았다. 원심이 3자간 등기명의신탁으로 본 것은 잘못이나 처분이 위법하다는 결론은 정당하다고 하였다. -/
def «2012두28414-1» : Facts := { date := 20060804, branch := .acquire, kind := some .purchase, paid := some true, registered := some false, nominee := some .contract, role := some .nomineeTruster }

/-- 2017두38058-1 (선고 20170711). 원고가 인수대금을 지급했다는 객관적 자료가 없고 명의신탁계약서는 소급 작성되었으며 명의인 소외 2가 회사 의사결정에 실질 관여한 점 등에 비추어, 원고가 2012. 7. 23. 이전부터 이 사건 주식의 실질주주였다고 보기 어렵다고 하였다. 명의회복에 불과하다며 처분을 위법하다고 본 원심을 파기환송하였다(과세 적법 방향). -/
def «2017두38058-1» : Facts := { date := 20131231, branch := .oligopoly, ratioBefore := some 7800, ratioAfter := some 10000, atEstablishment := some false, actualControl := some true, acquisitionAct := some true }

/-- 2015두39026-1 (선고 20170912). 원고는 회사와의 계약명의신탁약정에 따라 자기 명의로 매매계약을 체결하고 대금을 전부 지급하였으므로, 소유권이전등기 없이 제3자에게 전매되어 매도인으로부터 제3자에게 직접 등기되었더라도 사실상 취득자로서 취득세 납세의무가 있다는 원심을 지지하였다. -/
def «2015두39026-1» : Facts := { date := 20051231, branch := .acquire, kind := some .purchase, paid := some true, registered := some false, nominee := some .contract, role := some .nomineeHolder }

/-- 2015두52296-1 (선고 20171213). 피상속인(목사)이 토지의 완전한 소유권을 취득하였고 원고 등 상속인이 이를 상속한 이상, 사용·수익하지 못했더라도 상속인에게 취득세 납세의무가 성립한다는 원심을 지지하였다(실질과세원칙 위배 아님). -/
def «2015두52296-1» : Facts := { date := 20171213, branch := .acquire, kind := some .gift, role := some .other }

/-- 2015두52296-3 (선고 20171213). 유치원 건물은 교회가 목사에게 소유권보존등기 명의를 신탁한 것으로 부동산실명법상 보존등기가 무효이므로 상속인들은 말소등기의무를 승계한 것에 불과하고 상속등기도 마치지 않아 취득세 납부의무가 없다는 원심을 지지하고 피고 상고를 기각하였다. -/
def «2015두52296-3» : Facts := { date := 20171213, branch := .acquire, kind := some .gift, registered := some false, nominee := some .twoParty, role := some .nomineeHolder }

/-- 2017두67810-1 (선고 20180208). 신탁등기로 소유권은 대내외적으로 수탁자에게 완전히 이전되므로 위탁자 지위 이전은 '부동산의 취득'이 아니어서 새 위탁자가 신탁재산을 사실상 취득한 것으로 볼 수 없고(2015. 12. 29. 신설 제7조 제15항은 창설적 규정), 계약일에 대금의 거의 전부가 지급되었다고 보기도 어려워 사실상 취득이 없다는 원심을 지지하였다. -/
def «2017두67810-1» : Facts := { date := 20121231, branch := .acquire, kind := some .purchase, paid := some false, registered := some false, role := some .buyer }

/-- 2017두64897-1 (선고 20180228). 원고들은 잔금 미지급 상태에서 신탁계약과 승계계약으로 매수인 지위를 코람코자산신탁에 넘기고 매매계약에서 탈퇴하였고, 잔금은 신탁회사가 자기 명의로 지급하였으므로 잔금지급일 기준 사실상 취득자는 신탁회사이며, 내부적으로 원고들이 잔금을 부담했더라도 달리 볼 수 없고 3자간 등기명의신탁도 아니라는 원심을 지지하였다. -/
def «2017두64897-1» : Facts := { date := 20101231, branch := .acquire, kind := some .purchase, paid := some false, registered := some false, role := some .buyer }

/-- 2014두43110-1 (선고 20180322). [다수의견] 3자간 등기명의신탁에서도 매매계약은 유효하고 명의신탁자가 매수인이므로 대금을 모두 지급한 잔금지급일에 명의신탁자에게 사실상 취득에 따른 납세의무가 성립하고, 이후 자기 명의로 이전등기를 마친 것은 형식적 요건을 추가로 갖춘 것에 불과하여 등기일(2012. 5. 10.)에 새로운 납세의무가 성립하지 않는다고 하였다. 경정거부처분이 위법하다는 원심 -/
def «2014두43110-1» : Facts := { date := 20091231, branch := .acquire, kind := some .purchase, paid := some true, registered := some true, nominee := some .threeParty, role := some .nomineeTruster, earlierAcquisition := some true }

/-- 2017두35844-2 (선고 20180329). 비과세는 환지로 인한 토지취득이나 지목변경을 전제로 하는데 이 사건 지목변경은 환지계획이 아니라 아파트 신축을 위한 대지조성 과정에서 이루어져 적용 여지가 없다는 원심을 지지하였다. -/
def «2017두35844-2» : Facts := { date := 20101231, branch := .acquire, kind := some .other, role := some .other, nontaxable := some false }

/-- 2017두74672-1 (선고 20180426). 농지 외 부동산을 상속한 경우 상속등기를 마쳤는지를 따질 것 없이 취득세 납세의무가 성립한다고 하였다. 상속인들이 피상속인으로부터 매수인에게 직접 이전등기를 해주었어도 상속에 따른 납세의무가 성립함을 전제로 하였다. -/
def «2017두74672-1» : Facts := { date := 20131231, branch := .acquire, kind := some .gift, registered := some false, role := some .other }

/-- 2015두57345-1 (선고 20180913). 등기 이후 계약 조건이 성취되어 대금이 감액되었더라도 당초 취득가액 기준의 적법한 취득행위가 존재하는 이상 이미 성립한 조세채권에 영향이 없어 통상·후발적 경정청구 사유가 아니라고 보아, 경정거부처분이 적법하다는 원심 결론을 지지하였다. -/
def «2015두57345-1» : Facts := { date := 20180913, branch := .acquire, kind := some .purchase, registered := some true, rescinded := some false, role := some .buyer }

/-- 2018두38345-1 (선고 20180913). 원고는 잔금을 다 지급하지 않았으나 2013. 2. 25. 소유권이전등기를 마쳐 취득하였고, 이후 잔금지체로 계약 해제를 확인하는 조정갈음결정(2015. 12. 12.)이 확정되었더라도 이미 성립한 조세채권에 영향이 없어 경정청구 사유가 아니라는 원심을 지지하였다. -/
def «2018두38345-1» : Facts := { date := 20130225, branch := .acquire, kind := some .purchase, paid := some false, registered := some true, rescinded := some true, rescindedBefore := some false, role := some .buyer }

/-- 2018두44753-1 (선고 20181004). 주식 취득 경위·목적(워크아웃 무상감자 이행), 취득 직후 채권은행에 처분권 일임과 경영권포기·의결권 위임으로 회사가 채권단 공동관리에 들어간 점 등을 종합하면 지분 증가분만큼 지배권이 실질적으로 증가했다고 보기 어렵다고 하였다. 취득 시점만을 기준으로 지배력 증가를 인정하고 이후 포기각서 제출은 영향이 없다고 본 원심을 파기환송하였다. -/
def «2018두44753-1» : Facts := { date := 20131231, branch := .oligopoly, ratioBefore := some 5996, ratioAfter := some 7620, atEstablishment := some false, actualControl := some false, acquisitionAct := some true }

/-- 2018두49376-1 (선고 20181109). 명의수탁자 소외인은 명의 대여자에 불과하고 주주권을 실질적으로 행사한 것은 원고이므로 명의개서 전후 원고의 실질 소유비율은 동일하여 지분율 증가에 해당하지 않는다고 보았다. 실질 지배가 없었다며 처분이 적법하다고 본 원심을 파기환송하였다. -/
def «2018두49376-1» : Facts := { date := 20151231, branch := .oligopoly, ratioBefore := some 9697, ratioAfter := some 9697, atEstablishment := some false, actualControl := some true, acquisitionAct := some false }

/-- 2016두42487-1 (선고 20191031). 신탁으로 수탁자 명의로 이전된 토지의 지목이 사실상 변경되어 가액이 증가한 경우 위탁자가 지목을 변경했더라도 간주취득세 납세의무자는 수탁자(원고)라고 보았다. 원심의 판단을 지지하였다. -/
def «2016두42487-1» : Facts := { date := 20131231, branch := .acquire, kind := some .other, role := some .other }

/-- 2019두53075-1 (선고 20200116). 용도폐지 정비기반시설의 무상양도는 무상승계취득이나 계약일을 상정할 수 없고 소유권변동시기가 법률(구 도시정비법 제65조 제4항)에 정해져 있어 그 전에는 사실상 취득이 없으므로, 취득시기는 준공인가 통지 시(2015. 8. 28.)라고 보았다. 사업시행인가일을 취득시기로 보아 제척기간이 도과했다는 원고 주장을 배척한 원심을 지지하였다. -/
def «2019두53075-1» : Facts := { date := 20170329, branch := .acquire, kind := some .gift, role := some .other, titleDeferred := some true }

/-- 2019두53075-2 (선고 20200116). 이 사건 토지는 조합원에게 귀속되지 않는 비조합원용 토지로서 주택재건축조합인 원고가 납세의무자라는 원심을 지지하였다. -/
def «2019두53075-2» : Facts := { date := 20170329, branch := .acquire, kind := some .gift, role := some .other }

/-- 2020두49324-2 (선고 20210507). 간주취득세 과점주주 해당 여부는 과점주주 집단의 총주식 비율 증가를 기준으로 하므로, 소외 1 등이 원고 임원과 생계를 함께하는 친족이어서 원고와 특수관계에 있다면 원고가 그들로부터 주식 전부를 양수해 새로 과점주주가 되었어도 집단 비율 변동이 없어 과세대상이 아닐 수 있다고 하였다. 소외 2가 주주가 아니라는 이유로 특수관계 판단을 하지 않은 원심을 심리 -/
def «2020두49324-2» : Facts := { date := 20170327, branch := .oligopoly, ratioBefore := some 10000, ratioAfter := some 10000, atEstablishment := some false, acquisitionAct := some true }

/-- 2020두49997-1 (선고 20231228). 건축물 신축 시 취득일은 사용승인일과 사실상 사용일 중 빠른 날이고 그 당시 소유자가 납세의무자이므로, 그 전에 독립 건물 요건을 갖추고 사용승인 신청·보존등기를 했더라도 납세의무가 성립하지 않는다. 사용승인(2017. 6. 26.) 당시 소유자인 수탁자(원고)가 납세의무자인데 원심이 건물 요건 구비 시점을 기준으로 위탁자(소외 회사)를 납세의무자로 본 것 -/
def «2020두49997-1» : Facts := { date := 20171231, branch := .acquire, kind := some .original, registered := some true, role := some .other, titleDeferred := some true }

/-- 2025두33790-1 (선고 20250925). 신탁등기로 소유권은 수탁자에게 완전히 이전되어 위탁자 사망 시 민사상 상속재산이 아니고, 수익권이 소유권이전등기청구권처럼 신탁 부동산을 취득할 수 있는 내용이면 상속 개시 시 사실상 취득이 되지만 처분대금 등 금전지급청구권에 불과하면 부동산을 취득한 것으로 볼 수 없다고 하였다. 원고는 처분대금 수익권만 취득하여 사실상 취득이 없다며 처분을 위법하다고 본  -/
def «2025두33790-1» : Facts := { date := 20250925, branch := .acquire, kind := some .gift, registered := some false, role := some .other }

/-- 2025두33508-1 (선고 20251016). 발기설립 시 현물출자는 주주 지위 취득을 반대급부로 하므로 설립등기 시에 반대급부 전부 이행이 이루어지고, 발기인이 2020. 4. 14. 주식을 교부받은 것만으로는 사실상 취득이 아니며 설립등기일인 2020. 8. 12.에 납세의무가 성립한다고 하였다. 주식 인수일에 취득했다고 보아 개정 전 감면규정을 적용한 원심을 파기환송하였다(과세처분 적법 방향). -/
def «2025두33508-1» : Facts := { date := 20200812, branch := .acquire, kind := some .purchase, paid := some true, registered := some true, role := some .buyer }

/-- 2025두34929-1 (선고 20260108). 각 신탁계약은 소유권을 최초 위탁자에게 실질적으로 유보시키고 수탁자의 관리·처분권을 확정적으로 박탈하여 신탁법상 신탁이 아니고, 조세회피 목적의 명의신탁으로서 부동산실명법상 무효라고 본 원심을 지지하였다. 이에 따라 원고들이 위탁자 지위를 이전받아 취득한 것으로 본 처분은 위법하다는 결론을 유지하였다. -/
def «2025두34929-1» : Facts := { date := 20220127, branch := .acquire, kind := some .purchase, nominee := some .twoParty, role := some .other, registered := some false, paid := some true }

/-- 2025두35008-1 (선고 20260212). 신탁계약이 수탁자의 관리·처분권을 전부 박탈하고 위탁자가 언제든 회수할 수 있어 신탁의 본질에 반하므로 신탁법상 신탁이 아니라 부동산실명법상 무효인 명의신탁에 불과하고, 원고도 위탁자 지위를 유효하게 이전받지 못했다고 볼 여지가 크다고 하였다. 제7조 제15항에 따른 취득으로 보아 처분을 적법하다고 한 원심을 법리오해·심리미진으로 파기환송하였다. -/
def «2025두35008-1» : Facts := { date := 20210428, branch := .acquire, kind := some .gift, nominee := some .twoParty, role := some .other }

/-- 2025두35070-1 (선고 20260212). 신탁계약은 수탁자의 관리·처분권을 전부 박탈하고 최초 위탁자가 자유로이 회수·매도할 수 있어 신탁의 본질에 반하므로 신탁법상 신탁이 아닌 부동산실명법상 무효인 명의신탁에 불과하고, 원고는 위탁자 지위를 유효하게 이전받지 못했다고 볼 여지가 크다고 하였다. 제7조 제15항에 따른 (무상)취득으로 보아 처분이 적법하다고 한 원심을 파기환송하였다. -/
def «2025두35070-1» : Facts := { date := 20210503, branch := .acquire, kind := some .gift, nominee := some .twoParty, role := some .other }

/-- 2025두35801-1 (선고 20260312). 신탁계약이 수탁자의 관리·처분권을 박탈하고 최초 위탁자(소외 1)가 언제든 회수·매도할 수 있어 신탁의 본질에 반하므로 부동산실명법상 무효인 명의신탁에 불과하고, 원고는 각 변경계약에 기해 위탁자 지위를 유효하게 이전받지 못했다고 볼 여지가 크다고 하였다. 제7조 제15항에 따른 무상취득으로 보아 처분이 적법하다고 한 원심을 파기환송하였다. -/
def «2025두35801-1» : Facts := { date := 20210503, branch := .acquire, kind := some .gift, nominee := some .twoParty, role := some .other }

theorem «2011두28714-1_ok» : calibrated «2011두28714-1» = notLiable := by decide
theorem «2011두28714-2_ok» : calibrated «2011두28714-2» = notLiable := by decide
theorem «2010두1804-1_ok» : calibrated «2010두1804-1» = notLiable := by decide
theorem «2016두44391-1_ok» : calibrated «2016두44391-1» = liable := by decide
theorem «2014두13706-1_ok» : calibrated «2014두13706-1» = notLiable := by decide
theorem «2014두43554-1_ok» : calibrated «2014두43554-1» = notLiable := by decide
theorem «2015두49696-2_ok» : calibrated «2015두49696-2» = notLiable := by decide
theorem «2015두60808-1_ok» : calibrated «2015두60808-1» = notLiable := by decide
theorem «2015두44363-1_ok» : calibrated «2015두44363-1» = notLiable := by decide
theorem «2012두28414-1_ok» : calibrated «2012두28414-1» = notLiable := by decide
theorem «2017두38058-1_ok» : calibrated «2017두38058-1» = liable := by decide
theorem «2015두39026-1_ok» : calibrated «2015두39026-1» = liable := by decide
theorem «2015두52296-1_ok» : calibrated «2015두52296-1» = liable := by decide
theorem «2015두52296-3_fail» : calibrated «2015두52296-3» ≠ notLiable := by decide
theorem «2017두67810-1_ok» : calibrated «2017두67810-1» = notLiable := by decide
theorem «2017두64897-1_ok» : calibrated «2017두64897-1» = notLiable := by decide
theorem «2014두43110-1_ok» : calibrated «2014두43110-1» = notLiable := by decide
theorem «2017두35844-2_ok» : calibrated «2017두35844-2» = liable := by decide
theorem «2017두74672-1_ok» : calibrated «2017두74672-1» = liable := by decide
theorem «2015두57345-1_ok» : calibrated «2015두57345-1» = liable := by decide
theorem «2018두38345-1_ok» : calibrated «2018두38345-1» = liable := by decide
theorem «2018두44753-1_ok» : calibrated «2018두44753-1» = notLiable := by decide
theorem «2018두49376-1_ok» : calibrated «2018두49376-1» = notLiable := by decide
theorem «2016두42487-1_fail» : calibrated «2016두42487-1» ≠ liable := by decide
theorem «2019두53075-1_fail» : calibrated «2019두53075-1» ≠ liable := by decide
theorem «2019두53075-2_ok» : calibrated «2019두53075-2» = liable := by decide
theorem «2020두49324-2_ok» : calibrated «2020두49324-2» = notLiable := by decide
theorem «2020두49997-1_fail» : calibrated «2020두49997-1» ≠ liable := by decide
theorem «2025두33790-1_fail» : calibrated «2025두33790-1» ≠ notLiable := by decide
theorem «2025두33508-1_ok» : calibrated «2025두33508-1» = liable := by decide
theorem «2025두34929-1_fail» : calibrated «2025두34929-1» ≠ notLiable := by decide
theorem «2025두35008-1_fail» : calibrated «2025두35008-1» ≠ notLiable := by decide
theorem «2025두35070-1_fail» : calibrated «2025두35070-1» ≠ notLiable := by decide
theorem «2025두35801-1_fail» : calibrated «2025두35801-1» ≠ notLiable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2011두28714-1_literal_fails» : literal «2011두28714-1» ≠ notLiable := by decide
theorem «2011두28714-2_literal_fails» : literal «2011두28714-2» ≠ notLiable := by decide
theorem «2010두1804-1_literal_fails» : literal «2010두1804-1» ≠ notLiable := by decide
theorem «2016두44391-1_literal» : literal «2016두44391-1» = liable := by decide
theorem «2014두13706-1_literal» : literal «2014두13706-1» = notLiable := by decide
theorem «2014두43554-1_literal_fails» : literal «2014두43554-1» ≠ notLiable := by decide
theorem «2015두49696-2_literal_fails» : literal «2015두49696-2» ≠ notLiable := by decide
theorem «2015두60808-1_literal_fails» : literal «2015두60808-1» ≠ notLiable := by decide
theorem «2015두44363-1_literal_fails» : literal «2015두44363-1» ≠ notLiable := by decide
theorem «2012두28414-1_literal_fails» : literal «2012두28414-1» ≠ notLiable := by decide
theorem «2017두38058-1_literal» : literal «2017두38058-1» = liable := by decide
theorem «2015두39026-1_literal» : literal «2015두39026-1» = liable := by decide
theorem «2015두52296-1_literal» : literal «2015두52296-1» = liable := by decide
theorem «2015두52296-3_literal_fails» : literal «2015두52296-3» ≠ notLiable := by decide
theorem «2017두67810-1_literal_fails» : literal «2017두67810-1» ≠ notLiable := by decide
theorem «2017두64897-1_literal_fails» : literal «2017두64897-1» ≠ notLiable := by decide
theorem «2014두43110-1_literal_fails» : literal «2014두43110-1» ≠ notLiable := by decide
theorem «2017두35844-2_literal» : literal «2017두35844-2» = liable := by decide
theorem «2017두74672-1_literal» : literal «2017두74672-1» = liable := by decide
theorem «2015두57345-1_literal» : literal «2015두57345-1» = liable := by decide
theorem «2018두38345-1_literal» : literal «2018두38345-1» = liable := by decide
theorem «2018두44753-1_literal_fails» : literal «2018두44753-1» ≠ notLiable := by decide
theorem «2018두49376-1_literal» : literal «2018두49376-1» = notLiable := by decide
theorem «2016두42487-1_literal_fails» : literal «2016두42487-1» ≠ liable := by decide
theorem «2019두53075-1_literal» : literal «2019두53075-1» = liable := by decide
theorem «2019두53075-2_literal» : literal «2019두53075-2» = liable := by decide
theorem «2020두49324-2_literal» : literal «2020두49324-2» = notLiable := by decide
theorem «2020두49997-1_literal» : literal «2020두49997-1» = liable := by decide
theorem «2025두33790-1_literal_fails» : literal «2025두33790-1» ≠ notLiable := by decide
theorem «2025두33508-1_literal» : literal «2025두33508-1» = liable := by decide
theorem «2025두34929-1_literal_fails» : literal «2025두34929-1» ≠ notLiable := by decide
theorem «2025두35008-1_literal_fails» : literal «2025두35008-1» ≠ notLiable := by decide
theorem «2025두35070-1_literal_fails» : literal «2025두35070-1» ≠ notLiable := by decide
theorem «2025두35801-1_literal_fails» : literal «2025두35801-1» ≠ notLiable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2011두28714-1", «2011두28714-1», notLiable),
  ("2011두28714-2", «2011두28714-2», notLiable),
  ("2010두1804-1", «2010두1804-1», notLiable),
  ("2016두44391-1", «2016두44391-1», liable),
  ("2014두13706-1", «2014두13706-1», notLiable),
  ("2014두43554-1", «2014두43554-1», notLiable),
  ("2015두49696-2", «2015두49696-2», notLiable),
  ("2015두60808-1", «2015두60808-1», notLiable),
  ("2015두44363-1", «2015두44363-1», notLiable),
  ("2012두28414-1", «2012두28414-1», notLiable),
  ("2017두38058-1", «2017두38058-1», liable),
  ("2015두39026-1", «2015두39026-1», liable),
  ("2015두52296-1", «2015두52296-1», liable),
  ("2015두52296-3", «2015두52296-3», notLiable),
  ("2017두67810-1", «2017두67810-1», notLiable),
  ("2017두64897-1", «2017두64897-1», notLiable),
  ("2014두43110-1", «2014두43110-1», notLiable),
  ("2017두35844-2", «2017두35844-2», liable),
  ("2017두74672-1", «2017두74672-1», liable),
  ("2015두57345-1", «2015두57345-1», liable),
  ("2018두38345-1", «2018두38345-1», liable),
  ("2018두44753-1", «2018두44753-1», notLiable),
  ("2018두49376-1", «2018두49376-1», notLiable),
  ("2016두42487-1", «2016두42487-1», liable),
  ("2019두53075-1", «2019두53075-1», liable),
  ("2019두53075-2", «2019두53075-2», liable),
  ("2020두49324-2", «2020두49324-2», notLiable),
  ("2020두49997-1", «2020두49997-1», liable),
  ("2025두33790-1", «2025두33790-1», notLiable),
  ("2025두33508-1", «2025두33508-1», liable),
  ("2025두34929-1", «2025두34929-1», notLiable),
  ("2025두35008-1", «2025두35008-1», notLiable),
  ("2025두35070-1", «2025두35070-1», notLiable),
  ("2025두35801-1", «2025두35801-1», notLiable)
]

end VJK.LocalTax.Acquisition.Validation
