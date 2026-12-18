import VerifiedJudgeKr.NTS.Substance

/-!
# 실질과세 보정용 판례 (2000~2014년 선고)

`scripts/nts14/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Substance.Calibration

open Verdict

/-- 98두13102-1 (선고 20000118). 원고가 소외 회사 주식을 타인 명의로 취득하였으나 과세관청은 원고의 보유로 보아 차입금 지급이자를 손금불산입하였다. 대법원은 실질과세 원칙상 주식 보유 여부는 명의에 불구하고 실질내용에 따라야 한다며 원심의 처분 적법 판단을 유지하였다. -/
def «98두13102-1» : Facts := { date := 19901231, type := some .attribution, bySubstance := some true, gap := some true, specificRule := some false }

/-- 97누18462-1 (선고 20000929). 과세관청은 사채 명의 발행자인 원고를 채무자로 보고 사채자금을 특수관계자인 영풍산업에 대여한 것으로 보아 지급이자 손금불산입·인정이자 익금산입을 하였고, 원고는 실질 발행자가 영풍산업이라고 다투었다. 대법원은 사채 발행에 요구되는 회사법상 절차와 지위에 비추어 영풍산업이 사용·주도하였더라도 원고의 사채발행행위의 사법상 효과를 무시할 수 없다며 원심을 지지하 -/
def «97누18462-1» : Facts := { date := 19930413, type := some .attribution, bySubstance := some false, gap := some false, specificRule := some false }

/-- 98두17937-1 (선고 20001128). 원고들은 부동산이 망 소외 2의 소유로서 피상속인에게 명의신탁되었다고 주장하였으나, 원심은 피상속인 소유로 인정하였다. 대법원은 원심의 사실인정에 채증법칙 위배 등이 없다며 원고들의 주장을 배척하였다. -/
def «98두17937-1» : Facts := { date := 20001128, type := some .attribution, bySubstance := some false, gap := some false, specificRule := some false }

/-- 98두17937-2 (선고 20001128). 상속인들이 상속세를 회피하기 위하여 명의신탁해지 형식으로 제3자 앞으로 등기를 넘겼고 제3자에게는 증여의제 증여세가 확정되었다. 대법원은 증여세와 상속세는 과세물건을 달리하여 중복과세가 아니고 상속세는 재산상속을 과세요건으로 하므로 실질과세 원칙에 반하지 않는다며 원심을 지지하였다. -/
def «98두17937-2» : Facts := { date := 20001128, type := some .content, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2001두7855-1 (선고 20030905). 원고들은 변리사업무 소득을 주식회사에 귀속시켜 법인세를 신고하고 근로소득세를 원천징수해 왔으나, 과세관청은 회사 수입을 원고들의 사업수입으로 보아 종합소득세를 부과하였다. 대법원은 구 변리사법상 법인 형태의 변리사업무 수행 근거가 없고 국세기본법 제14조 제1항에 비추어 그 소득은 변리사 개인에게 귀속된다며 원심을 지지하였다. -/
def «2001두7855-1» : Facts := { date := 19941231, type := some .attribution, bySubstance := some true, gap := some true, specificRule := some false }

/-- 2006두18522-4 (선고 20070906). 과세관청은 원고 명의 세금계산서에도 불구하고 실제 광고용역 제공자는 디지틀조선애드이고 원고는 매체사용료를 받은 것으로 보아 누락 매체사용료 매출을 과세표준에 가산하였다. 대법원은 원고가 직접 광고용역을 제공하였다는 것과 매체사용료를 받았다는 것은 양립할 수 없으므로 매체사용료 매출을 가산하는 이상 원고가 신고한 광고용역 매출액은 감액되어야 하는데, 원심이  -/
def «2006두18522-4» : Facts := { date := 19970630, type := some .content, bySubstance := some true, gap := some true, specificRule := some false }

/-- 2005두8030-1 (선고 20080118). 원고는 지배주주가 따로 있으므로 자신은 명목상 대표이사라고 주장하였다. 대법원은 원고가 이해관계 조정과 준공검사 업무를 실제 수행하고 보수를 받는 등 대표이사 권한을 일부 실제 행사하여 경영에 실질적으로 관여하였다는 원심 판단에 위법이 없다고 보았다. -/
def «2005두8030-1» : Facts := { date := 20001231, type := some .attribution, bySubstance := some false, gap := some false, specificRule := some false }

/-- 2005두8030-2 (선고 20080118). 원고는 상여처분 금액이 실제로는 지배주주들에게 귀속되었다고 주장하였다. 대법원은 대표자 인정상여는 그 실질에 관계없이 대표자 상여로 간주하는 제도이고, 추계결정의 경우 사외유출 여부나 실제 귀속자를 묻지 않으므로 실제 귀속 여부는 처분의 위법 여부와 무관하다며 주장을 배척하였다. -/
def «2005두8030-2» : Facts := { date := 20001231, type := some .attribution, bySubstance := some false, specificRule := some true }

/-- 2008두19628-1 (선고 20101028). 형식상 매매계약으로 회사가 망인의 주식을 취득하였으나, 과세관청은 이를 자본감소 절차의 일환인 주식 소각·출자금 환급으로 보아 의제배당 원천징수분 배당소득세를 고지하였다. 대법원은 계약 경위, 명의개서·감자결의·재단 출연의 시간적 근접성 등 거래 전체 과정을 실질적으로 파악하면 자본환급 목적이라고 본 원심을 지지하였다. -/
def «2008두19628-1» : Facts := { date := 20021008, type := some .content, bySubstance := some true, gap := some true, specificRule := some false }

/-- 2009두19564-1 (선고 20101125). 과세관청은 경매 매수인 명의자인 원고에게 양도소득세를 부과하였고, 원고는 소외 1의 자금으로 그와의 합의에 따라 낙찰받아 매도대금을 나누었다고 주장하였다. 원심은 원고 명의로 낙찰받은 이상 원고에게 귀속된다고 하였으나, 대법원은 매수대금 부담자가 자신의 의사로 양도하고 대금을 수령한 경우 그가 '사실상 소득을 얻은 자'로서 납세의무를 진다며 실질 귀속을 심 -/
def «2009두19564-1» : Facts := { date := 20021204, type := some .attribution, bySubstance := some false, specificRule := some false }

/-- 2008두10591-1 (선고 20110414). 과세관청은 자본금 1달러의 인적·물적 시설 없는 해외 명목회사가 아니라 대한해운을 나용선계약의 실질 당사자로 보아 용선료를 과세표준으로 취득세 등을 부과하였다. 원심은 명목회사가 실질 당사자라며 처분을 위법하다고 하였으나, 대법원은 실질과세 원칙(지방세법 제82조로 준용)상 대한해운이 실질 당사자라며 원심을 파기하였다. -/
def «2008두10591-1» : Facts := { date := 20110414, type := some .attribution, bySubstance := some true, gap := some true, specificRule := some false }

/-- 2008두9959-1 (선고 20110526). 원고는 해외수출자로부터 재화를 수입하여 제3국에 수출하는 중계무역 형식을 취하였으나, 과세관청은 이를 자금차입 거래로 보아 유산스 이자를 국내원천 이자소득으로 원천징수 대상이라 하였다. 대법원은 매매조건이 미리 정해진 상태에서 원고가 개입하고 이자 부담만 발생하며 허위 선적서류가 사용된 점 등에 비추어 중계무역의 외관을 띤 자금차입거래라는 원심을 지지하였다 -/
def «2008두9959-1» : Facts := { date := 19991231, type := some .content, bySubstance := some true, gap := some true, specificRule := some false }

/-- 2009두21352-1 (선고 20110714). 과세관청은 명의수탁자인 원고들에게 배정된 무상주에 대해서도 명의신탁 증여의제로 증여세를 부과하였다. 대법원은 위 규정이 실질과세원칙의 예외로서 조세회피 방지 한도에서 제한적으로 적용되고, 무상주 배정으로 순자산·지분비율에 변화가 없어 추가적 조세회피 목적이 없으므로 적용대상이 아니라며 처분을 위법하다고 본 원심을 지지하였다. -/
def «2009두21352-1» : Facts := { date := 20110714, type := some .attribution, bySubstance := some false, gap := some true, avoidance := some false, specificRule := some true }

/-- 2010두11948-1 (선고 20120426). 원고들(영국 LP)은 한·벨 조세조약 제13조 제3항을 적용받기 위하여 룩셈부르크 법인을 거쳐 벨기에 법인을 설립하고 그 명의로 부동산 보유 유동화회사 주식을 매매하였다. 대법원은 벨기에 법인들이 형식상 거래당사자에 불과하고 그 괴리가 오로지 조세회피 목적에서 비롯되었으므로 원고들이 실질 귀속자이고 실질과세 원칙은 조세조약에도 적용된다는 원심을 지지하였다. -/
def «2010두11948-1» : Facts := { date := 20040909, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2008두8499-1 (선고 20120119). 인적·물적 시설 없는 네덜란드 자회사 2곳이 칠봉산업 지분을 50%씩, 아이엔지 주식 잔여 25%를 취득하자 과세관청은 모회사인 원고를 과점주주로 보아 간주취득세를 부과하였다. 원심은 원고가 주주가 아니고 명문 규정 없이 실질과세 원칙만으로 과세할 수 없다고 하였으나, 전원합의체 다수의견은 취득자금 제공·관장 등에 비추어 분산 취득은 오로지 간주취득세 회피 -/
def «2008두8499-1» : Facts := { date := 20030515, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2010두14459-1 (선고 20120614). 과세관청은 보험계약상 보험금수취인인 원고에게 보험금 상당액 증여세를 부과하였다. 대법원은 증여세 과세대상 규정과 국세기본법 제14조 제1항 취지에 비추어 보험금수취인은 보험금이 실질적으로 귀속되는 자를 의미하므로 명목상 수취인을 납세의무자로 볼 수 없다며 처분을 위법하다고 본 원심을 지지하였고, 개정 전 법률이 적용되더라도 결론은 같다고 하였다. -/
def «2010두14459-1» : Facts := { date := 20120614, type := some .attribution, bySubstance := some false, gap := some true, specificRule := some false }

/-- 2010두25466-1 (선고 20121025). CVC 아시아는 조세 감면을 위해 케이만·룩셈부르크·벨기에 법인을 순차 설립하고 벨기에 법인 명의로 원고 주식을 보유하였으며, 원고는 조약상 제한세율로 원천징수하였다. 과세관청은 CVC 아시아를 실질 귀속자로 보아 원천징수의무자인 원고에게 추가 고지하였고, 대법원은 형식과 실질의 괴리가 오로지 조세회피 목적에서 비롯되었다는 원심을 지지하였다. -/
def «2010두25466-1» : Facts := { date := 20041231, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2011두3159-1 (선고 20130411). 네덜란드 법인은 투자준비 완료 직후 설립되어 주식 매각 후 곧바로 청산되었고 직원·독자 사업장이 없었다. 대법원은 형식상 거래당사자에 불과하고 실질 주체는 CVC 아시아 등이며 그 괴리가 조세회피 목적에서 비롯되었다는 원심을 지지하였다. -/
def «2011두3159-1» : Facts := { date := 20030325, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2011두3159-3 (선고 20130411). 대법원은 실질과세 원칙이 원천징수에도 적용되어 지급자는 실질 귀속자를 기준으로 원천징수할 의무가 있으나, 성실히 조사하여도 실질 귀속자를 알 수 없었던 경우까지 의무를 지지는 않는다고 하였다. 원고는 실사 주체, 계약 서명자, 이메일, 배당결의 참가자 등에 비추어 실질 귀속자가 CVC 아시아 등임을 알고 있었다며 원천징수의무 부과가 비례원칙에 반하지 않는다 -/
def «2011두3159-3» : Facts := { date := 20030325, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2010두20966-2 (선고 20130711). 자본금 1달러, 사무실·직원 없이 위탁관리회사가 업무를 대행한 라부안 법인과 케이만 홀딩스는 형식상 거래당사자에 불과하다고 보아, 이들을 양도소득의 실질 귀속자로 볼 수 없다는 원심 판단을 정당하다고 하였다. -/
def «2010두20966-2» : Facts := { date := 20050415, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2010두20966-3 (선고 20130711). 과세관청과 원심은 투자자 281명을 실질 귀속자로 보았으나, 대법원은 케이에프비 엘피가 제일은행 경영 참가를 통한 수익이라는 뚜렷한 사업목적을 가진 영리단체로서 오로지 조세회피 목적으로 설립되었다고 볼 수 없어 명목상 단체가 아니라고 하였다. 따라서 엘피가 구 법인세법상 외국법인인지 심리하여 법인세 또는 구성원 소득세 과세 여부를 판단하여야 한다며 본세 및 -/
def «2010두20966-3» : Facts := { date := 20050415, type := some .attribution, bySubstance := some true, gap := some false, avoidance := some false, specificRule := some false }

/-- 2011두4411-1 (선고 20130711). AIG 라부안법인은 별도 사무실·직원이 없고 이사·대리인이 AIGIC 임원을 겸하며 자산이 해당 주식뿐이었다. 대법원은 이를 양도소득의 실질 귀속자가 아니라고 본 원심 부분에 실질과세 원칙, 조세조약 해석, 무차별원칙에 관한 법리오해가 없다고 하였다. -/
def «2011두4411-1» : Facts := { date := 20000726, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2011두4411-2 (선고 20130711). 과세관청과 원심은 AIG 모펀드의 출자자들을 실질 귀속자로 보았으나, 대법원은 모펀드가 고유한 사업활동과 뚜렷한 사업목적을 가진 영리단체로서 오로지 조세회피 목적으로 설립되었다고 볼 수 없어 명목상 단체가 아니라고 하였다. 모펀드가 구 법인세법상 외국법인인지 심리하여 징수 대상을 판단하라며 파기환송하였다. -/
def «2011두4411-2» : Facts := { date := 20000726, type := some .attribution, bySubstance := some true, gap := some false, avoidance := some false, specificRule := some false }

/-- 2011두22747-1 (선고 20131024). WP 사모펀드들이 라부안에 설립한 소외 회사를 통해 원고 전환사채를 취득하였는데, 원심은 소외 회사가 형식상 거래당사자에 불과하고 그 괴리가 오로지 조세회피 목적에서 비롯되었다고 보아 WPEP와 WPVI를 원천납세의무자로 보았다. 대법원은 한·말 조세조약 해석 등에 관한 법리오해가 없다며 원심을 지지하였다. -/
def «2011두22747-1» : Facts := { date := 20131024, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2011두22747-2 (선고 20131024). 원고는 WP와 협의하여 전환사채 취득을 결정하였고 과세전적부심사청구에서 소외 회사가 명목회사임을 스스로 인정하였으므로 실질 귀속자를 알고 있었다고 보아, 원천징수의무 부과가 비례원칙에 반하지 않는다는 원심을 지지하였다. -/
def «2011두22747-2» : Facts := { date := 20131024, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2011두9935-1 (선고 20140516). 과세관청은 소외 1이 독자 관리한 원고 명의 계좌의 무자료 거래 매출누락 등을 명의자인 원고의 거래로 보아 법인세·부가가치세를 부과하였다. 대법원은 소외 1이 원고로부터 정제유를 공급받아 자기 책임과 계산으로 독립하여 판매하였으므로 그 거래와 소득은 소외 1에게 귀속되어 처분이 실질과세 원칙에 위배된다는 원심을 지지하였다. -/
def «2011두9935-1» : Facts := { date := 20140516, type := some .attribution, bySubstance := some false, gap := some true, specificRule := some false }

/-- 2011두9935-2 (선고 20140516). 원심이 사업명의자에게 증명책임이 전환된다는 종전 판례를 원용한 것은 잘못이나, 원심이 실질 귀속을 적극 인정하였으므로 판결 결과에 영향이 없다고 하였다. 종전 84누68 판결 등은 1996. 1. 1. 폐지된 명의자 과세 제도 시행 당시의 소득세 사건에만 적용된다고 하였다. -/
def «2011두9935-2» : Facts := { date := 20140516, type := some .attribution, bySubstance := some false, gap := some true, specificRule := some false }

/-- 2012두16466-1 (선고 20140710). 과세관청은 CNBV를 명의자에 불과하다고 보고 CSA를 실질 귀속자로 하여 한·불 조세조약 제한세율로 원천징수분 법인세를 고지하였다. 대법원은 CNBV의 설립 경위, 사업활동, 임직원·사무소, 의사결정과정, 매각자금 이동 등에 비추어 CSA로부터 구조적으로 독립된 지주회사로서 실질 귀속자이므로 한·네 조세조약상 과세할 수 없다는 원심을 지지하였다. -/
def «2012두16466-1» : Facts := { date := 20060926, type := some .attribution, bySubstance := some true, gap := some false, specificRule := some false }

/-- 2012두10710-1 (선고 20140904). 과세관청은 명의수탁자 소외 3이 임의로 매도한 토지의 양도소득이 이후 조정 성립으로 명의신탁자인 원고들에게 환원되었다고 보아 원고들에게 양도소득세를 부과하였고 원심도 적법하다고 하였다. 대법원은 소송을 통해 상당한 시간 경과 후 대가 상당액을 회수한 것은 소득의 환원이 아니어서 원고들이 양도소득을 사실상 지배·관리·처분할 지위에 있지 않으므로 납세의무자가  -/
def «2012두10710-1» : Facts := { date := 20040721, type := some .attribution, bySubstance := some true, gap := some false, specificRule := some false }

theorem «98두13102-1_ok» : calibrated «98두13102-1» = lawful := by decide
theorem «97누18462-1_ok» : calibrated «97누18462-1» = lawful := by decide
theorem «98두17937-1_ok» : calibrated «98두17937-1» = lawful := by decide
theorem «98두17937-2_ok» : calibrated «98두17937-2» = lawful := by decide
theorem «2001두7855-1_ok» : calibrated «2001두7855-1» = lawful := by decide
theorem «2006두18522-4_fail» : calibrated «2006두18522-4» ≠ undetermined := by decide
theorem «2005두8030-1_ok» : calibrated «2005두8030-1» = lawful := by decide
theorem «2005두8030-2_fail» : calibrated «2005두8030-2» ≠ lawful := by decide
theorem «2008두19628-1_ok» : calibrated «2008두19628-1» = lawful := by decide
theorem «2009두19564-1_fail» : calibrated «2009두19564-1» ≠ undetermined := by decide
theorem «2008두10591-1_ok» : calibrated «2008두10591-1» = lawful := by decide
theorem «2008두9959-1_ok» : calibrated «2008두9959-1» = lawful := by decide
theorem «2009두21352-1_ok» : calibrated «2009두21352-1» = unlawful := by decide
theorem «2010두11948-1_ok» : calibrated «2010두11948-1» = lawful := by decide
theorem «2008두8499-1_ok» : calibrated «2008두8499-1» = lawful := by decide
theorem «2010두14459-1_ok» : calibrated «2010두14459-1» = unlawful := by decide
theorem «2010두25466-1_ok» : calibrated «2010두25466-1» = lawful := by decide
theorem «2011두3159-1_ok» : calibrated «2011두3159-1» = lawful := by decide
theorem «2011두3159-3_ok» : calibrated «2011두3159-3» = lawful := by decide
theorem «2010두20966-2_ok» : calibrated «2010두20966-2» = lawful := by decide
theorem «2010두20966-3_fail» : calibrated «2010두20966-3» ≠ undetermined := by decide
theorem «2011두4411-1_ok» : calibrated «2011두4411-1» = lawful := by decide
theorem «2011두4411-2_fail» : calibrated «2011두4411-2» ≠ undetermined := by decide
theorem «2011두22747-1_ok» : calibrated «2011두22747-1» = lawful := by decide
theorem «2011두22747-2_ok» : calibrated «2011두22747-2» = lawful := by decide
theorem «2011두9935-1_ok» : calibrated «2011두9935-1» = unlawful := by decide
theorem «2011두9935-2_ok» : calibrated «2011두9935-2» = unlawful := by decide
theorem «2012두16466-1_ok» : calibrated «2012두16466-1» = unlawful := by decide
theorem «2012두10710-1_ok» : calibrated «2012두10710-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두13102-1_literal» : literal «98두13102-1» = lawful := by decide
theorem «97누18462-1_literal» : literal «97누18462-1» = lawful := by decide
theorem «98두17937-1_literal» : literal «98두17937-1» = lawful := by decide
theorem «98두17937-2_literal» : literal «98두17937-2» = lawful := by decide
theorem «2001두7855-1_literal» : literal «2001두7855-1» = lawful := by decide
theorem «2006두18522-4_literal_fails» : literal «2006두18522-4» ≠ undetermined := by decide
theorem «2005두8030-1_literal» : literal «2005두8030-1» = lawful := by decide
theorem «2005두8030-2_literal_fails» : literal «2005두8030-2» ≠ lawful := by decide
theorem «2008두19628-1_literal» : literal «2008두19628-1» = lawful := by decide
theorem «2009두19564-1_literal_fails» : literal «2009두19564-1» ≠ undetermined := by decide
theorem «2008두10591-1_literal» : literal «2008두10591-1» = lawful := by decide
theorem «2008두9959-1_literal» : literal «2008두9959-1» = lawful := by decide
theorem «2009두21352-1_literal» : literal «2009두21352-1» = unlawful := by decide
theorem «2010두11948-1_literal» : literal «2010두11948-1» = lawful := by decide
theorem «2008두8499-1_literal» : literal «2008두8499-1» = lawful := by decide
theorem «2010두14459-1_literal» : literal «2010두14459-1» = unlawful := by decide
theorem «2010두25466-1_literal» : literal «2010두25466-1» = lawful := by decide
theorem «2011두3159-1_literal» : literal «2011두3159-1» = lawful := by decide
theorem «2011두3159-3_literal» : literal «2011두3159-3» = lawful := by decide
theorem «2010두20966-2_literal» : literal «2010두20966-2» = lawful := by decide
theorem «2010두20966-3_literal_fails» : literal «2010두20966-3» ≠ undetermined := by decide
theorem «2011두4411-1_literal» : literal «2011두4411-1» = lawful := by decide
theorem «2011두4411-2_literal_fails» : literal «2011두4411-2» ≠ undetermined := by decide
theorem «2011두22747-1_literal» : literal «2011두22747-1» = lawful := by decide
theorem «2011두22747-2_literal» : literal «2011두22747-2» = lawful := by decide
theorem «2011두9935-1_literal» : literal «2011두9935-1» = unlawful := by decide
theorem «2011두9935-2_literal» : literal «2011두9935-2» = unlawful := by decide
theorem «2012두16466-1_literal» : literal «2012두16466-1» = unlawful := by decide
theorem «2012두10710-1_literal» : literal «2012두10710-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두13102-1", «98두13102-1», lawful),
  ("97누18462-1", «97누18462-1», lawful),
  ("98두17937-1", «98두17937-1», lawful),
  ("98두17937-2", «98두17937-2», lawful),
  ("2001두7855-1", «2001두7855-1», lawful),
  ("2006두18522-4", «2006두18522-4», undetermined),
  ("2005두8030-1", «2005두8030-1», lawful),
  ("2005두8030-2", «2005두8030-2», lawful),
  ("2008두19628-1", «2008두19628-1», lawful),
  ("2009두19564-1", «2009두19564-1», undetermined),
  ("2008두10591-1", «2008두10591-1», lawful),
  ("2008두9959-1", «2008두9959-1», lawful),
  ("2009두21352-1", «2009두21352-1», unlawful),
  ("2010두11948-1", «2010두11948-1», lawful),
  ("2008두8499-1", «2008두8499-1», lawful),
  ("2010두14459-1", «2010두14459-1», unlawful),
  ("2010두25466-1", «2010두25466-1», lawful),
  ("2011두3159-1", «2011두3159-1», lawful),
  ("2011두3159-3", «2011두3159-3», lawful),
  ("2010두20966-2", «2010두20966-2», lawful),
  ("2010두20966-3", «2010두20966-3», undetermined),
  ("2011두4411-1", «2011두4411-1», lawful),
  ("2011두4411-2", «2011두4411-2», undetermined),
  ("2011두22747-1", «2011두22747-1», lawful),
  ("2011두22747-2", «2011두22747-2», lawful),
  ("2011두9935-1", «2011두9935-1», unlawful),
  ("2011두9935-2", «2011두9935-2», unlawful),
  ("2012두16466-1", «2012두16466-1», unlawful),
  ("2012두10710-1", «2012두10710-1», unlawful)
]

end VJK.NTS.Substance.Calibration
