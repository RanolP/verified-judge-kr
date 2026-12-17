import VerifiedJudgeKr.NTS.PenaltyKind

/-!
# 가산세 종류·요건 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/nts47/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.PenaltyKind.Validation

open Verdict

/-- 2014두11618-2 (선고 20150115). 원심은 원고가 사실과 다른 세금계산서임을 알았거나 중대한 과실로 몰랐으므로 부당한 방법의 과소신고라며 부당과소신고가산세를 적법하다고 보았다. 대법원은 거짓 증명을 중과실로 알지 못한 것은 부당한 방법이 아니고, 발급자의 납부의무 면탈로 국가 조세수입 감소를 가져오리라는 인식까지 필요하다며, 원고의 인식 여부를 심리하지 않은 원심을 파기환송했다. -/
def «2014두11618-2» : Facts := { date := 20110725, penalty := some .underReturn, heavy := some true, breached := some true }

/-- 2014두11618-3 (선고 20150115). 원심은 원고가 부가가치세 납부의무를 이행하지 않은 데 정당한 사유가 없다며 납부불성실가산세 부과처분을 적법하다고 보았고, 대법원은 이를 정당하다고 보아 이 부분 상고를 기각했다. -/
def «2014두11618-3» : Facts := { date := 20110725, penalty := some .latePayment, heavy := some false, breached := some true }

/-- 2015두1243-2 (선고 20160218). 원심은 원고가 조세전문가 조언을 받아 주소지를 은폐하고 국내 자산을 처분하며 대표이사에서 물러난 점 등을 들어 부당한 방법의 무신고로 보아 가산세를 적법하다고 했다. 대법원은 원고가 거주지 이전 의사가 없었다고 단정하기 어렵고 자산 처분 등이 허위·가장행위가 아니어서 위계 기타 부정한 적극적 행위로 볼 수 없다며 원심을 파기환송했다. -/
def «2015두1243-2» : Facts := { date := 20160218, penalty := some .noReturn, heavy := some true, fraud := some false, breached := some true }

/-- 2015두59259-1 (선고 20160428). 원심은 시행령 제27조의2 제2항 제2호 (다)목 예외사유가 적용될 수 없다고 보아 과소신고가산세를 적법하다고 했다. 대법원은 원고들이 양도대금 채권을 상속재산에 포함하여 신고했고 피고가 보충적 평가방법으로 상표권을 재평가한 차액에 따른 과소신고는 평가방법의 차이로 인한 것이므로 예외사유에 해당한다며 원심을 파기환송했다(과소신고 자체는 있었으나 가산세 예외 -/
def «2015두59259-1» : Facts := { date := 20110228, penalty := some .underReturn, heavy := some false, breached := some true }

/-- 2016두35335-2 (선고 20160714). 원심은 원고가 경남상사의 납부의무 면탈을 인식하였다고 보기 어렵다며 부당과소신고가산세가 위법하다고 보았고, 대법원은 이 판단을 정당하다고 보았다. 다만 취소 범위는 쟁점 3에서 일반과소신고가산세 부분을 제외하도록 정정했다. -/
def «2016두35335-2» : Facts := { date := 20160714, penalty := some .underReturn, heavy := some true, fraud := some false, breached := some true }

/-- 2016두35335-3 (선고 20160714). 원심은 부당과소신고가산세 전부를 취소했으나, 대법원은 부당과소신고가산세는 일반과소신고가산세와 별개 처분이 아니라 세율만 가중한 것이므로 일반과소신고가산세 상당액(2010년 1기 37,047,925원, 2기 28,089,499원)은 적법하다고 보아 그 부분을 파기하고 자판하여 원고의 항소를 기각했다. -/
def «2016두35335-3» : Facts := { date := 20160714, penalty := some .underReturn, heavy := some false, fraud := some false, breached := some true }

/-- 2015두46963-2 (선고 20170215). 원고 8, 9는 재차 증여분을 과소신고하고 종전 증여분도 과소 합산신고하였다. 피고는 재차 증여 과소분에는 제47조의3 제1항 산식을, 종전 증여 합산 미이행분에는 수정 산식을 따로 적용해 합산하였고 원심은 이를 적법하다고 했으나, 대법원은 전체를 수정 산식[(산출세액-종전 증여 산출세액)×(과소신고분 과세표준÷과세표준)]으로 계산해야 한다며 원심을 파기환 -/
def «2015두46963-2» : Facts := { date := 20170215, penalty := some .underReturn, heavy := some false, breached := some true }

/-- 2015두44158-1 (선고 20170413). 원심은 명의신탁이 누진세율 회피 등 조세포탈 목적에서 비롯되었다고 볼 사정이 없고 수탁자 명의 증권계좌 개설·일반적 방법의 양도는 통상적 부수행위라며 부당무신고가산세 중 일반무신고가산세액 초과 부분을 위법하다고 했다. 대법원은 이유 설시에 다소 부적절한 부분은 있으나 결론이 정당하다며 피고의 상고를 기각했다. -/
def «2015두44158-1» : Facts := { date := 20170413, penalty := some .noReturn, heavy := some true, fraud := some false, breached := some true }

/-- 2015두44158-2 (선고 20170413). 이자·배당소득이 수탁자 명의로 자동 입금·원천공제되어 수탁자 명의로 신고된 것이고, 세율 구간 차이로 산출세액 차이가 생겼더라도 조세포탈 목적의 적극적 행위로 볼 수 없어 일반과소신고가산세액 초과 부분은 위법하다는 원심 판단을 수긍했다. -/
def «2015두44158-2» : Facts := { date := 20170413, penalty := some .underReturn, heavy := some true, fraud := some false, breached := some true }

/-- 2015두44158-3 (선고 20170413). 원고들이 차명계좌 잔액을 상속재산에 포함해 신고했고 명의신탁 사실을 세무조사 후에야 알게 된 점 등에 비추어 사용처 불분명 인출금 누락은 단순 누락에 불과하다며 일반과소신고가산세액 초과 부분을 위법하다고 본 원심 판단을 대법원이 수긍했다. -/
def «2015두44158-3» : Facts := { date := 20170413, penalty := some .underReturn, heavy := some true, fraud := some false, breached := some true }

/-- 2015두56120-1 (선고 20181129). 항공기 부분품에 대해 적법한 감면신청을 한 원고에게는 부가가치세 본세 납세의무가 인정되지 않으므로, 이를 전제로 하는 과소신고·납부불성실 가산세 납세의무도 인정될 수 없다. 원심 판단을 수긍하여 피고 상고를 기각했다. -/
def «2015두56120-1» : Facts := { date := 20181129, penalty := some .underReturn, heavy := some false, breached := some false }

/-- 2015두56120-2 (선고 20181129). 관세법 시행령 제112조 제2항 제1호에 따라 납부고지 후 기한 내 감면신청이 허용되므로 사전신고 여부에 따라 가산세 납세의무를 달리 볼 근거가 없고, 감면이 유효하게 이루어진 이상 '부족한 관세액'이 없어 가산세를 부과할 수 없다. 원심 판단을 수긍했다. -/
def «2015두56120-2» : Facts := { date := 20181129, penalty := some .other, heavy := some false, breached := some false }

/-- 2016두53180-1 (선고 20181129). 원고가 원산지증명 보완자료를 적법하게 제출하여 관세 납부의무가 없는 것으로 확정되었으므로 '부족한 관세액'을 전제로 한 가산세 부과처분은 기초를 상실하여 위법하다. 원심이 가산세 부과를 위법하다고 본 판단을 대법원이 수긍하고, 적법성 판단 기준시점도 변론종결 시까지의 자료에 의한다고 하여 피고의 상고를 기각했다. -/
def «2016두53180-1» : Facts := { date := 20181129, penalty := some .other, heavy := some false, breached := some false }

/-- 2015두52616-1 (선고 20190214). 관세법 제106조에 따라 위약물품을 수출자에게 되돌려 보낸 경우 관세와 부가가치세 납세의무가 없으므로, 본세 납세의무를 전제로 하는 국세기본법 제47조의3 과소신고 가산세와 제47조의4 납부불성실 가산세의 납세의무는 인정될 수 없다. 원심의 위법 판단을 수긍하여 피고 상고를 기각했다. -/
def «2015두52616-1» : Facts := { date := 20190214, penalty := some .underReturn, heavy := some false, breached := some false }

/-- 2015두52616-2 (선고 20190214). 관세 가산세는 본세 납세의무가 최종적으로 존재함을 전제로 하므로 '부족한 관세액'이 없는 이상 따로 인정될 수 없다. 처분 적법성은 변론종결 시까지의 자료로 판단한다는 원심 판단도 수긍했다. -/
def «2015두52616-2» : Facts := { date := 20190214, penalty := some .other, heavy := some false, breached := some false }

/-- 2018두34848-1 (선고 20190516). 원심은 사업소득 신고서 제출을 근로소득에 관한 적법한 신고로 볼 수 없어 무신고라며 무신고가산세를 적법하다고 했다. 대법원은 근로소득을 사업소득에 포함하여 종합소득 과세표준을 신고한 것으로 볼 수 있어 무신고가 아니고, 그 하자는 중대·명백하여 당연무효라며 원심을 파기환송했다. -/
def «2018두34848-1» : Facts := { date := 20190516, penalty := some .noReturn, heavy := some false, breached := some false }

/-- 2018두34848-2 (선고 20190516). 원심은 원고의 기납부세액 납부 효과는 원고에게 귀속되고 실제사업자가 원고 명의로 납부했어도 달리 볼 수 없으며, 기납부세액이 체납세액을 초과하여 금융이익이 없으므로 납부의무 없는 자에 대한 처분으로 당연무효라고 했고, 대법원은 이를 정당하다고 보아 피고 상고를 기각했다. -/
def «2018두34848-2» : Facts := { date := 20190516, penalty := some .latePayment, heavy := some false, breached := some false }

/-- 2017두68417-1 (선고 20190711). 원심은 법정신고기한 내 증여세 과세표준을 신고한 이상 증여자를 잘못 신고했더라도 무신고로 볼 수 없으므로 부당한 방법 여부를 판단할 필요 없이 무신고 가산세 부과처분이 위법하다고 했고, 대법원은 이를 수긍했다. -/
def «2017두68417-1» : Facts := { date := 20190711, penalty := some .noReturn, heavy := some true, breached := some false }

/-- 2017두68417-2 (선고 20190711). 원심은 원고 2의 증여세 신고가 유효한 이상 증여세 납부의 효력도 유지되므로 납부불성실 가산세 부과처분이 위법하다고 보았고, 대법원은 이를 수긍했다. 평가차액분 납부불성실 가산세는 적법하다는 피고 주장은 상고심에서 처음 한 것이라 적법한 상고이유가 아니라고 했다. -/
def «2017두68417-2» : Facts := { date := 20190711, penalty := some .latePayment, heavy := some false, breached := some false }

/-- 2017두65159-2 (선고 20190725). 원고 1은 2007. 8. 10. 증여받고 법정신고기한인 2007. 11. 10.까지 신고하지 않았다. 원심은 기한 후 신고로 무신고 사실이 변하지 않고, 증액경정 시 무신고 가산세 추가 부과를 제한하는 규정이나 평가차이 예외 규정이 없으며 과소신고 가산세 예외규정을 유추할 수도 없다며 일반무신고 가산세가 적법하다고 했고, 대법원은 결론을 수긍했다. -/
def «2017두65159-2» : Facts := { date := 20071110, penalty := some .noReturn, heavy := some false, breached := some true }

/-- 2017두65159-4 (선고 20190725). 원심은 증여자가 허위로 기재된 증여계약서 작성만으로는 사기 기타 부정한 행위로 보기 어렵고(증여를 매매로 조작하지 않았고, 수증자가 원고 1로 명시되었으며, 물납으로 본세 징수가 이루어짐), 명의신탁자·수탁자의 은폐 행위를 원고 1의 행위로 평가할 수 없다며 부당무신고 가산세를 위법하다고 했다. 대법원은 이를 수긍하여 피고 상고를 기각했다. -/
def «2017두65159-4» : Facts := { date := 20071110, penalty := some .noReturn, heavy := some true, fraud := some false, breached := some true }

/-- 2017두65159-5 (선고 20190725). 원고들은 2002. 12. 26. 증여자를 소외 3으로 하여 기한 내 증여세를 신고·납부하였으므로 무신고로 볼 수 없다. 따라서 2013년 각 신고불성실 가산세 부과처분은 부과제척기간 경과 후의 처분으로 무효 확인의 의미로 취소되어야 한다는 원심 판단을 대법원이 수긍했다. -/
def «2017두65159-5» : Facts := { date := 20190725, penalty := some .noReturn, heavy := some false, breached := some false }

/-- 2017두65159-6 (선고 20190725). 원심은 2005. 8. 4.자 납부불성실 가산세액을 초과하는 부분이 부과제척기간 경과 후의 처분이라 취소되어야 한다고 했다. 피고들은 사기 기타 부정한 행위로 장기 제척기간이 적용된다고 다투었으나, 대법원은 원고들이 사기 기타 부정한 행위로 증여세를 과소신고하였다고 보기 어려워 판단누락이 있더라도 결과에 영향이 없다고 했다. -/
def «2017두65159-6» : Facts := { date := 20190725, penalty := some .latePayment, heavy := some false, fraud := some false, breached := some true }

/-- 2019두31730-2 (선고 20190909). 원심은 원고가 국가 조세수입 감소를 충분히 인식했다는 전제에서 매입거래 관련 부정과소신고가산세를 적법하다고 했다. 대법원은 매입거래와 매출누락은 별개 거래이고, 아스텍스가 세금계산서상 매출세액을 모두 납부했으며, 아스텍스에 대한 사후 환급은 원고 인식과 무관하다며 조세수입 감소에 대한 인식을 부정하여 원심을 파기했다. -/
def «2019두31730-2» : Facts := { date := 20190909, penalty := some .underReturn, heavy := some true, fraud := some false, breached := some true }

/-- 2019두31730-4 (선고 20190909). 원심은 배우자 명의 계좌 이용 매출누락이 부정행위인지 직접 판단하지 않고 부정과소신고가산세 및 장기 제척기간 적용을 적법하다고 했다. 대법원은 차명계좌 이용 외에 다른 은닉행위나 적극적 매출은닉 의도가 있는지 심리하여 판단해야 한다며 심리미진·판단누락으로 파기환송했다. -/
def «2019두31730-4» : Facts := { date := 20190909, penalty := some .underReturn, heavy := some true, breached := some true }

/-- 2017두40235-2 (선고 20200611). 원심은 가산세율 위임은 연체대출이자율 변화를 감안하기 위한 것이고 부칙 제4조는 적용 시기를 명확히 정한 것이며, 양도소득세는 종합소득세와 과세단위가 달라 부칙 제13조와 달리 정해도 차별·재산권 침해가 아니라며 원고 주장을 배척했다. 대법원은 이를 정당하다고 보아 상고를 기각했다. -/
def «2017두40235-2» : Facts := { date := 20200611, penalty := some .latePayment, heavy := some false, breached := some true }

/-- 2019두58896-1 (선고 20201210). 원심은 처분 전부를 적법하다고 보았으나, 대법원은 명의신탁이 양도소득세 포탈 목적에서 비롯되었다고 볼 사정이 없고 수탁자 명의 신고는 명의신탁의 통상적 부수행위이며 세액 차이도 명의신탁과 무관한 사정으로 발생했다며 부정행위를 부정했다. 일반무신고가산세액을 초과하는 부분만 위법하므로 정당한 일반가산세액을 심리하도록 파기환송했다. -/
def «2019두58896-1» : Facts := { date := 20201210, penalty := some .noReturn, heavy := some true, fraud := some false, breached := some true }

/-- 2019두58896-2 (선고 20201210). 명의신탁으로 기본공제·누진공제가 중복 적용되어 일부 세액이 회피되었으나 이는 기간과세 원칙에 따른 합산의 결과일 뿐 조세포탈 목적의 적극적 행위로 볼 수 없다. 일반과소신고가산세액을 초과하는 부분은 위법하다며 원심을 파기했다. -/
def «2019두58896-2» : Facts := { date := 20201210, penalty := some .underReturn, heavy := some true, fraud := some false, breached := some true }

/-- 2019두58896-3 (선고 20201210). 원심은 소외인 명의로 신고·납부한 양도소득세액이 구 국세기본법 제47조의2 제5항의 기납부세액이 아니어서 무신고가산세 산정 시 공제할 수 없다고 했고, 대법원은 이유 설시에 부적절한 점이 있으나 결론은 정당하다고 보았다. -/
def «2019두58896-3» : Facts := { date := 20201210, penalty := some .noReturn, breached := some true }

/-- 2017두38959-3 (선고 20210218). 원심은 원고가 사용인들의 부정행위 방지를 위한 주의·감독을 다하였다고 인정하기 부족하다며 부당과소신고가산세를 적법하다고 했다. 대법원 전원합의체는 대표자가 아닌 사용인의 부정행위가 법인의 이익·의사에 반하여 법인을 피해자로 한 사기 등 범행의 수단으로 행하여지고 거래 상대방도 가담하여 법인이 쉽게 인식·예상할 수 없었으므로 '납세자가 부당한 방법으로 과소신 -/
def «2017두38959-3» : Facts := { date := 20210218, penalty := some .underReturn, heavy := some true, fraud := some false, breached := some true }

/-- 2017두69977-3 (선고 20210708). 원심은 명의신탁 당시의 자금거래가 부정행위에 해당한다며 부당무신고가산세를 적법하다고 했다. 대법원은 매매 등 외관 형성은 명의신탁에 통상 뒤따르는 부수행위이고 수탁자들이 증여세 포탈 목적의 적극적 행위를 했다고 보기 어렵다며 부당무신고가산세 부분을 위법하다고 보아 원심을 파기환송했다. -/
def «2017두69977-3» : Facts := { date := 20210708, penalty := some .noReturn, heavy := some true, fraud := some false, breached := some true }

/-- 2018두37755-2 (선고 20220915). 원심은 명의신탁자인 원고가 다수 차명계좌 사용 등 부정행위를 하였다며 부당무신고가산세 부분을 적법하다고 했다. 대법원은 증여세 납세의무자이자 신고의무자는 명의수탁자이므로 명의수탁자가 무신고와 관련해 부정행위를 했는지 심리해야 한다며, 일반무신고가산세 초과 부분을 파기환송했다. -/
def «2018두37755-2» : Facts := { date := 20220915, penalty := some .noReturn, heavy := some true, breached := some true }

/-- 2018두37755-4 (선고 20220915). 원심은 수탁자 명의의 배당소득세 신고·납부를 원고의 적법한 신고·납부로 볼 수 없어 가산세를 부과할 수 있고, 수탁자별 배당소득이 4,000만 원을 초과해도 원고 명의 보유보다 세부담이 적어지는 등의 사정으로 원고의 종합소득세 무신고에 관한 부정행위를 인정할 수 있다고 했으며, 대법원은 이를 정당하다고 보았다. 차명주주·계좌 수, 거래횟수, 관리방법 등에  -/
def «2018두37755-4» : Facts := { date := 20220915, penalty := some .noReturn, heavy := some true, fraud := some true, breached := some true }

/-- 2018두37755-5 (선고 20220915). 원심은 원고가 계획적으로 명의신탁 사실을 은닉하였다는 등의 이유로 양도소득세 무신고에 관한 부정행위를 인정하고, 일부 대주주인 명의수탁자에게 양도소득세가 부과되었다는 사정만으로 달리 볼 수 없다고 했으며, 대법원은 이를 수긍했다. -/
def «2018두37755-5» : Facts := { date := 20220915, penalty := some .noReturn, heavy := some true, fraud := some true, breached := some true }

/-- 2018두37755-6 (선고 20220915). 원심은 1999. 1. 1. 전에 차명 취득한 주식을 실명전환 없이 양도한 사정만으로는 양도소득세 무신고에 관한 부정행위를 인정하기 어렵다고 했고(무상주도 같음), 대법원은 이를 정당하다고 보아 피고들의 상고를 기각했다. -/
def «2018두37755-6» : Facts := { date := 20220915, penalty := some .noReturn, heavy := some true, fraud := some false, breached := some true }

/-- 2024두57262-1 (선고 20250227). 영세율과세표준 부정과소신고가산세는 영세율과세표준 신고의무 위반에 대한 제재로서 본세 납세의무와 무관한 별도의 가산세이고 제26조의2 제1항 제1호의2의 10년 제척기간 대상 가산세에도 포함되지 않아 제척기간이 5년이다. 원심이 이 가산세 부과처분을 5년 제척기간 경과 후의 처분으로 위법하다고 본 것을 수긍하여 피고 상고를 기각했다. -/
def «2024두57262-1» : Facts := { date := 20250227, penalty := some .underReturn, heavy := some true }

/-- 2024두54935-2 (선고 20250313). 원심은 대리징수계약서 소급 작성과 판매자·수취계좌 명의의 해외관계법인 변경이 거짓 문서의 작성·수취, 소득·거래의 조작 또는 은폐에 해당하여 부정행위라고 판단했고, 대법원은 장기부과제척기간 및 부당과소신고가산세 요건인 부정행위 판단에 법리오해가 없다고 했다. -/
def «2024두54935-2» : Facts := { date := 20250313, penalty := some .underReturn, heavy := some true, fraud := some true, breached := some true }

/-- 2024두54935-3 (선고 20250313). 구 국세기본법 제26조의2 제1항 제1호의 10년 제척기간이 적용되는 '국세'에는 본세 확정을 전제로 한 무신고·과소신고·납부불성실가산세도 포함되므로, 본세에 10년 제척기간이 적용되면 부당과소신고가산세와 납부불성실가산세에도 10년이 적용된다는 원심을 수긍했다. 과소신고·납부불성실 가산세가 함께 문제되어 penalty_type은 other로 했다. -/
def «2024두54935-3» : Facts := { date := 20250313, penalty := some .other, fraud := some true, breached := some true }

/-- 2023두41314-2 (선고 20250529). 원심은 각 가산세 부과요건이 충족되지 않았다고 보았으나, 대법원은 세금계산서 발급·수취 주체가 자회사로 귀결되므로 모회사들은 세금계산서·계산서를 발급하지 않은 경우에 해당하고 자회사 명의 세금계산서는 공급 없는 가공 발급·수취에 해당하여 각 가산세 부과요건을 충족했다고 볼 소지가 크다며 파기환송했다(법리 방향상 적법). -/
def «2023두41314-2» : Facts := { date := 20250529, penalty := some .other, heavy := some false, breached := some true }

/-- 2023두41314-3 (선고 20250529). 원심은 위 가산세들이 제척기간 연장 대상 가산세에 해당하지 않아 5년 제척기간이 적용된다며 당연무효라 했으나, 대법원은 제26조의2 제1항 제1호의 '국세'에 무신고·과소신고·납부불성실가산세도 포함되므로 법인세 본세에 부정행위로 10년이 적용되면 이 가산세들도 10년이 적용된다며 원심을 파기했다. -/
def «2023두41314-3» : Facts := { date := 20250529, penalty := some .other, fraud := some true, breached := some true }

/-- 2023두41314-4 (선고 20250529). 원고 1 회사가 부정행위로 위장세금계산서를 수취한 이상 본세 포탈 여부와 상관없이 세금계산서위장수취가산세에 제26조의2 제1항 제1호의2 (다)목의 10년 제척기간이 적용된다는 원심을 수긍했다. -/
def «2023두41314-4» : Facts := { date := 20250529, penalty := some .other, heavy := some false, fraud := some true, breached := some true }

/-- 2023두41314-6 (선고 20250529). 내부거래 부분 세금계산서는 재화 등의 공급 없이 발급·수취된 것이어서 세금계산서가공발급·수취가산세 부과가 적법하다는 원심을 수긍하여 원고 2, 4 회사의 상고를 기각했다. -/
def «2023두41314-6» : Facts := { date := 20250529, penalty := some .other, heavy := some false, breached := some true }

/-- 2025두33285-1 (선고 20250814). 제1심은 취득세 본세·납부불성실 가산세 부분을 고지서 필요적 기재사항(산출근거) 누락으로 취소하면서 과소신고 가산세 부분은 유지했고, 원심도 이를 유지했다. 대법원은 과소신고 가산세는 본세 세액의 유효한 확정을 전제로 하므로 본세가 소송으로 취소된 이상 처분의 기초를 상실하여 위법하다며 원심을 파기하고 과소신고 가산세 102,878,520원 부분을 취소(자 -/
def «2025두33285-1» : Facts := { date := 20250814, penalty := some .underReturn, heavy := some false }

/-- 2023두41055-2 (선고 20260108). 원심은 본세 확정 여부와 상관없이 납부불성실가산세를 독자적으로 부과할 수 있다는 전제에서 가산세 부분을 적법하다고 했다. 대법원은 납부불성실가산세는 본세가 유효하게 확정되어 납세의무가 인정됨을 전제로 하므로 본세의 위법 여부와 직결된다며, 본세와 함께 본안 심리를 하도록 파기환송했다. -/
def «2023두41055-2» : Facts := { date := 20260108, penalty := some .latePayment, heavy := some false }

theorem «2014두11618-2_fail» : calibrated «2014두11618-2» ≠ undetermined := by decide
theorem «2014두11618-3_ok» : calibrated «2014두11618-3» = lawful := by decide
theorem «2015두1243-2_ok» : calibrated «2015두1243-2» = unlawful := by decide
theorem «2015두59259-1_fail» : calibrated «2015두59259-1» ≠ unlawful := by decide
theorem «2016두35335-2_ok» : calibrated «2016두35335-2» = unlawful := by decide
theorem «2016두35335-3_ok» : calibrated «2016두35335-3» = lawful := by decide
theorem «2015두46963-2_fail» : calibrated «2015두46963-2» ≠ unlawful := by decide
theorem «2015두44158-1_ok» : calibrated «2015두44158-1» = unlawful := by decide
theorem «2015두44158-2_ok» : calibrated «2015두44158-2» = unlawful := by decide
theorem «2015두44158-3_ok» : calibrated «2015두44158-3» = unlawful := by decide
theorem «2015두56120-1_ok» : calibrated «2015두56120-1» = unlawful := by decide
theorem «2015두56120-2_ok» : calibrated «2015두56120-2» = unlawful := by decide
theorem «2016두53180-1_ok» : calibrated «2016두53180-1» = unlawful := by decide
theorem «2015두52616-1_ok» : calibrated «2015두52616-1» = unlawful := by decide
theorem «2015두52616-2_ok» : calibrated «2015두52616-2» = unlawful := by decide
theorem «2018두34848-1_ok» : calibrated «2018두34848-1» = unlawful := by decide
theorem «2018두34848-2_ok» : calibrated «2018두34848-2» = unlawful := by decide
theorem «2017두68417-1_ok» : calibrated «2017두68417-1» = unlawful := by decide
theorem «2017두68417-2_ok» : calibrated «2017두68417-2» = unlawful := by decide
theorem «2017두65159-2_ok» : calibrated «2017두65159-2» = lawful := by decide
theorem «2017두65159-4_ok» : calibrated «2017두65159-4» = unlawful := by decide
theorem «2017두65159-5_ok» : calibrated «2017두65159-5» = unlawful := by decide
theorem «2017두65159-6_fail» : calibrated «2017두65159-6» ≠ unlawful := by decide
theorem «2019두31730-2_ok» : calibrated «2019두31730-2» = unlawful := by decide
theorem «2019두31730-4_fail» : calibrated «2019두31730-4» ≠ undetermined := by decide
theorem «2017두40235-2_ok» : calibrated «2017두40235-2» = lawful := by decide
theorem «2019두58896-1_ok» : calibrated «2019두58896-1» = unlawful := by decide
theorem «2019두58896-2_ok» : calibrated «2019두58896-2» = unlawful := by decide
theorem «2019두58896-3_ok» : calibrated «2019두58896-3» = lawful := by decide
theorem «2017두38959-3_ok» : calibrated «2017두38959-3» = unlawful := by decide
theorem «2017두69977-3_ok» : calibrated «2017두69977-3» = unlawful := by decide
theorem «2018두37755-2_fail» : calibrated «2018두37755-2» ≠ undetermined := by decide
theorem «2018두37755-4_ok» : calibrated «2018두37755-4» = lawful := by decide
theorem «2018두37755-5_ok» : calibrated «2018두37755-5» = lawful := by decide
theorem «2018두37755-6_ok» : calibrated «2018두37755-6» = unlawful := by decide
theorem «2024두57262-1_fail» : calibrated «2024두57262-1» ≠ unlawful := by decide
theorem «2024두54935-2_ok» : calibrated «2024두54935-2» = lawful := by decide
theorem «2024두54935-3_ok» : calibrated «2024두54935-3» = lawful := by decide
theorem «2023두41314-2_ok» : calibrated «2023두41314-2» = lawful := by decide
theorem «2023두41314-3_ok» : calibrated «2023두41314-3» = lawful := by decide
theorem «2023두41314-4_ok» : calibrated «2023두41314-4» = lawful := by decide
theorem «2023두41314-6_ok» : calibrated «2023두41314-6» = lawful := by decide
theorem «2025두33285-1_fail» : calibrated «2025두33285-1» ≠ unlawful := by decide
theorem «2023두41055-2_fail» : calibrated «2023두41055-2» ≠ undetermined := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014두11618-2_literal_fails» : literal «2014두11618-2» ≠ undetermined := by decide
theorem «2014두11618-3_literal» : literal «2014두11618-3» = lawful := by decide
theorem «2015두1243-2_literal» : literal «2015두1243-2» = unlawful := by decide
theorem «2015두59259-1_literal_fails» : literal «2015두59259-1» ≠ unlawful := by decide
theorem «2016두35335-2_literal» : literal «2016두35335-2» = unlawful := by decide
theorem «2016두35335-3_literal» : literal «2016두35335-3» = lawful := by decide
theorem «2015두46963-2_literal_fails» : literal «2015두46963-2» ≠ unlawful := by decide
theorem «2015두44158-1_literal» : literal «2015두44158-1» = unlawful := by decide
theorem «2015두44158-2_literal» : literal «2015두44158-2» = unlawful := by decide
theorem «2015두44158-3_literal» : literal «2015두44158-3» = unlawful := by decide
theorem «2015두56120-1_literal» : literal «2015두56120-1» = unlawful := by decide
theorem «2015두56120-2_literal» : literal «2015두56120-2» = unlawful := by decide
theorem «2016두53180-1_literal» : literal «2016두53180-1» = unlawful := by decide
theorem «2015두52616-1_literal» : literal «2015두52616-1» = unlawful := by decide
theorem «2015두52616-2_literal» : literal «2015두52616-2» = unlawful := by decide
theorem «2018두34848-1_literal» : literal «2018두34848-1» = unlawful := by decide
theorem «2018두34848-2_literal» : literal «2018두34848-2» = unlawful := by decide
theorem «2017두68417-1_literal» : literal «2017두68417-1» = unlawful := by decide
theorem «2017두68417-2_literal» : literal «2017두68417-2» = unlawful := by decide
theorem «2017두65159-2_literal» : literal «2017두65159-2» = lawful := by decide
theorem «2017두65159-4_literal» : literal «2017두65159-4» = unlawful := by decide
theorem «2017두65159-5_literal» : literal «2017두65159-5» = unlawful := by decide
theorem «2017두65159-6_literal_fails» : literal «2017두65159-6» ≠ unlawful := by decide
theorem «2019두31730-2_literal» : literal «2019두31730-2» = unlawful := by decide
theorem «2019두31730-4_literal_fails» : literal «2019두31730-4» ≠ undetermined := by decide
theorem «2017두40235-2_literal» : literal «2017두40235-2» = lawful := by decide
theorem «2019두58896-1_literal» : literal «2019두58896-1» = unlawful := by decide
theorem «2019두58896-2_literal» : literal «2019두58896-2» = unlawful := by decide
theorem «2019두58896-3_literal» : literal «2019두58896-3» = lawful := by decide
theorem «2017두38959-3_literal» : literal «2017두38959-3» = unlawful := by decide
theorem «2017두69977-3_literal» : literal «2017두69977-3» = unlawful := by decide
theorem «2018두37755-2_literal_fails» : literal «2018두37755-2» ≠ undetermined := by decide
theorem «2018두37755-4_literal» : literal «2018두37755-4» = lawful := by decide
theorem «2018두37755-5_literal» : literal «2018두37755-5» = lawful := by decide
theorem «2018두37755-6_literal» : literal «2018두37755-6» = unlawful := by decide
theorem «2024두57262-1_literal_fails» : literal «2024두57262-1» ≠ unlawful := by decide
theorem «2024두54935-2_literal» : literal «2024두54935-2» = lawful := by decide
theorem «2024두54935-3_literal» : literal «2024두54935-3» = lawful := by decide
theorem «2023두41314-2_literal» : literal «2023두41314-2» = lawful := by decide
theorem «2023두41314-3_literal» : literal «2023두41314-3» = lawful := by decide
theorem «2023두41314-4_literal» : literal «2023두41314-4» = lawful := by decide
theorem «2023두41314-6_literal» : literal «2023두41314-6» = lawful := by decide
theorem «2025두33285-1_literal_fails» : literal «2025두33285-1» ≠ unlawful := by decide
theorem «2023두41055-2_literal_fails» : literal «2023두41055-2» ≠ undetermined := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014두11618-2", «2014두11618-2», undetermined),
  ("2014두11618-3", «2014두11618-3», lawful),
  ("2015두1243-2", «2015두1243-2», unlawful),
  ("2015두59259-1", «2015두59259-1», unlawful),
  ("2016두35335-2", «2016두35335-2», unlawful),
  ("2016두35335-3", «2016두35335-3», lawful),
  ("2015두46963-2", «2015두46963-2», unlawful),
  ("2015두44158-1", «2015두44158-1», unlawful),
  ("2015두44158-2", «2015두44158-2», unlawful),
  ("2015두44158-3", «2015두44158-3», unlawful),
  ("2015두56120-1", «2015두56120-1», unlawful),
  ("2015두56120-2", «2015두56120-2», unlawful),
  ("2016두53180-1", «2016두53180-1», unlawful),
  ("2015두52616-1", «2015두52616-1», unlawful),
  ("2015두52616-2", «2015두52616-2», unlawful),
  ("2018두34848-1", «2018두34848-1», unlawful),
  ("2018두34848-2", «2018두34848-2», unlawful),
  ("2017두68417-1", «2017두68417-1», unlawful),
  ("2017두68417-2", «2017두68417-2», unlawful),
  ("2017두65159-2", «2017두65159-2», lawful),
  ("2017두65159-4", «2017두65159-4», unlawful),
  ("2017두65159-5", «2017두65159-5», unlawful),
  ("2017두65159-6", «2017두65159-6», unlawful),
  ("2019두31730-2", «2019두31730-2», unlawful),
  ("2019두31730-4", «2019두31730-4», undetermined),
  ("2017두40235-2", «2017두40235-2», lawful),
  ("2019두58896-1", «2019두58896-1», unlawful),
  ("2019두58896-2", «2019두58896-2», unlawful),
  ("2019두58896-3", «2019두58896-3», lawful),
  ("2017두38959-3", «2017두38959-3», unlawful),
  ("2017두69977-3", «2017두69977-3», unlawful),
  ("2018두37755-2", «2018두37755-2», undetermined),
  ("2018두37755-4", «2018두37755-4», lawful),
  ("2018두37755-5", «2018두37755-5», lawful),
  ("2018두37755-6", «2018두37755-6», unlawful),
  ("2024두57262-1", «2024두57262-1», unlawful),
  ("2024두54935-2", «2024두54935-2», lawful),
  ("2024두54935-3", «2024두54935-3», lawful),
  ("2023두41314-2", «2023두41314-2», lawful),
  ("2023두41314-3", «2023두41314-3», lawful),
  ("2023두41314-4", «2023두41314-4», lawful),
  ("2023두41314-6", «2023두41314-6», lawful),
  ("2025두33285-1", «2025두33285-1», unlawful),
  ("2023두41055-2", «2023두41055-2», undetermined)
]

end VJK.NTS.PenaltyKind.Validation
