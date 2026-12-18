import VerifiedJudgeKr.PIT.IncomeClass

/-!
# 소득 구분 보정용 판례 (2000~2014년 선고)

`scripts/pit20/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.IncomeClass.Calibration

open Verdict

/-- 98두16682-2 (선고 20000328). [법원 구분 None] 제12호의 경제적 이익은 시행령 제49조 제4항상 법인 자산 등을 무상·저가 이용하여 받은 이익(통상 사용료 상당)에 한정되므로, 차입금 반환 명목으로 지급받은 금원 자체는 기타소득이 될 수 없다. 이를 기타소득으로 본 원심을 법리오해로 파기환송. 지급일은 1987. 12. 31.과 1988. 1. 4.이며, 정당한 소득 구분은 판단 -/
def «98두16682-2» : Facts := { date := 19871231, assessed := .otherIncome, listedOther := some false }

/-- 99두5368-1 (선고 20001128). [법원 구분 other_income] 사행행위법이 규정하는 행위에는 허가받은 적법한 사행행위뿐 아니라 처벌대상인 위법한 사행행위도 포함되고, 투전기에는 슬롯머신이 포함되므로 외국이나 카지노에서 슬롯머신을 이용한 경우도 기타소득에 해당한다는 원심을 지지. 카지노업 소득 과세가 형평에 반한다는 주장도 배척. -/
def «99두5368-1» : Facts := { date := 20001128, assessed := .otherIncome, listedOther := some true }

/-- 2000두5203-1 (선고 20010424). [법원 구분 business] 기타소득으로 열거된 '전속계약금'은 사업소득 이외의 일시적·우발적 소득만을 뜻하고 명칭과 무관하게 사업성이 인정되면 사업소득이다. 원고의 연기자 겸 광고모델 활동 전체가 수익 목적이고 계속성·반복성을 갖추어 자영예술가에 해당하므로 전속계약금은 사업소득이라는 원심을 지지. -/
def «2000두5203-1» : Facts := { date := 20010424, assessed := .business, continuous := some true, listedOther := some false }

/-- 99두5412-1 (선고 20010424). [법원 구분 business] 부동산 취득·보유현황, 조성 유무, 양도 규모·횟수·태양·상대방 등에 비추어 수익목적과 계속성·반복성을 사회통념에 따라 판단하여야 하며, 원심이 판시 사정을 참작하여 1989년 양도한 토지의 양도소득을 사업소득으로 본 것은 정당하다고 하여 원고 상고를 기각. -/
def «99두5412-1» : Facts := { date := 19891231, assessed := .business, continuous := some true }

/-- 99두11936-1 (선고 20010629). [법원 구분 interest] 이행 지체된 중도금·잔금을 이자부 소비대차의 목적으로 약정한 경우 변제기 이내의 약정이율에 의한 돈은 지연손해금이 아니라 이자이므로 이자소득이고, 구 소득세법 제55조 제1항은 이자소득을 열거하지 않아 부당행위계산 부인 대상이 아니다. 실질과세원칙으로도 지연손해금(기타소득)으로 볼 수 없고 준소비대차가 가장행위라는 주장도 배척 -/
def «99두11936-1» : Facts := { date := 19931231, assessed := .otherIncome, listedOther := some false, statutory := some true }

/-- 99두3324-2 (선고 20010914). [법원 구분 employment] 대표이사 또는 실질적 경영자가 지위를 이용하여 법인 수익을 사외유출시켜 자신에게 귀속시킨 금원 중 법인 사업에 사용된 것이 분명하지 않은 것은 특별한 사정이 없는 한 상여 내지 임시적 급여로서 근로소득이고, 횡령은 지출 자체로 사외유출이므로 사후 변제는 성립한 납세의무에 영향이 없다. 1992~1994년분은 현실귀속 소득으 -/
def «99두3324-2» : Facts := { date := 19921231, assessed := .employment }

/-- 2002두3942-1 (선고 20040409). [법원 구분 not_income] 시행령 제41조 제3항상 위약금·배상금은 본래 계약 내용인 지급 자체에 대한 손해를 넘는 손해의 배상에 한한다. 원고들은 명도비용·가옥철거비 등 현실적 손해(주장액 682,186,300원)를 입었고 분쟁을 종결하며 계약금 상당 3억 원으로 합의하였으므로 이는 현실적 손해를 전보하는 손해배상금이지 기타소득이 아니다. 기타소득 -/
def «2002두3942-1» : Facts := { date := 19970714, assessed := .otherIncome, listedOther := some false }

/-- 2003두1059-4 (선고 20040709). [법원 구분 dividend] 출자자가 사외유출된 법인 소득을 확정적으로 자신에게 귀속시켰다면 특별한 사정이 없는 한 주주총회 결의, 배당가능이익 존부, 출자비율에 따른 지급 여부와 관계없이 배당소득으로 추인할 수 있으므로, 고가매입액을 구 소득세법 제18조 제1항 제1호의 배당소득으로 본 원심을 지지(이 부분 원고 상고 기각). -/
def «2003두1059-4» : Facts := { date := 19921231, assessed := .dividend }

/-- 2003두4089-1 (선고 20050415). [법원 구분 employment] 근로소득 해당 여부는 명목이 아니라 성질로 결정되며, 근로의 대가는 물론 근로를 전제로 밀접히 관련되어 근로조건의 내용을 이루고 규칙적으로 지급되는 것도 과세대상이다. 기밀비·업무추진비가 직급별 매월 정액으로 정기 지급되고 사용기준이 없으며 업무 관련 지출 자료도 없으므로 근로소득이라는 원심을 지지. -/
def «2003두4089-1» : Facts := { date := 20050415, assessed := .employment, employmentRel := some true }

/-- 2003두14505-1 (선고 20050819). [법원 구분 business] 금전대여 소득이 비영업대금 이익인지 사업소득인지는 영리성·계속성·반복성, 거래기간, 대여액·이자액 등을 고려하여 사회통념에 따라 정한다. 대금업자인 원고가 1998. 3. 18.~6. 1. 약 69억 원의 예금을 유치하고 약 2억 9,850만 원의 차금수수료를 받은 행위는 우발적·일시적이 아닌 금융업이고 수수료는 사업소득이며, -/
def «2003두14505-1» : Facts := { date := 19981231, assessed := .business, continuous := some true }

/-- 2004두3984-1 (선고 20060112). [법원 구분 other_income] 구 시행령(2000. 12. 29. 대통령령 제17032호로 개정되기 전의 것) 제41조 제3항이 '재산권에 관한 계약'으로 제한한 취지는 인격적·비재산적 이익 침해 배상처럼 원본 채권 자체가 비과세인 경우를 제외하려는 것이다. 근로계약은 근로와 임금이 대가관계인 쌍무계약이고 퇴직금은 그 자체가 퇴직소득으로 과세대상이며 -/
def «2004두3984-1» : Facts := { date := 20060112, assessed := .otherIncome, listedOther := some true, statutory := some false }

/-- 2005두11203-1 (선고 20061013). [법원 구분 employment] 원고회사 대표이사와 이사 대우가 일정기간 근로 제공을 조건으로 주식매수선택권 약정을 맺고 실제로 근로를 제공한 후 행사하였으므로, 행사이익은 제공한 근로와 일정한 상관관계 내지 경제적 합리성에 기한 대가관계가 있어 소득세법 제20조 제1항 제1호 (가)목 후단의 '이와 유사한 성질의 급여'인 근로소득이라는 원심을 지지. -/
def «2005두11203-1» : Facts := { date := 19991029, assessed := .employment, employmentRel := some true }

/-- 2006두12692-1 (선고 20070413). [법원 구분 not_income] 원고들이 주식 118,000주를 주당 130,000원에 매도하였다가 매수인 귀책으로 해제되어 연대보증인으로부터 해제 당시 주가(34,418원)와의 차액 상당을 받은 경우, 그 금액은 가치하락액과 일치하고 약정 매매대금을 초과하지 않아 현실적 손해를 전보한 것이므로 시행령 제41조 제3항의 '본래의 계약의 내용이 되는 지급자 -/
def «2006두12692-1» : Facts := { date := 20070413, assessed := .otherIncome, listedOther := some false }

/-- 2005두1541-2 (선고 20070510). [법원 구분 other_income] 퇴직 후 행사한 경우 근로계약관계가 종료된 상태이므로 행사이익을 근로소득으로 보기 어렵고, 행사 당시 구 소득세법 제21조 제1항 제22호가 '퇴직 전에 부여받은 주식매수선택권을 퇴직 후 행사함으로써 얻은 이익'을 기타소득으로 명시하므로 기타소득이라는 원심을 지지(원천징수의무자인 원고 상고 기각). -/
def «2005두1541-2» : Facts := { date := 20070510, assessed := .otherIncome, employmentRel := some false, listedOther := some true, statutory := some true }

/-- 2007두1415-1 (선고 20071025). [법원 구분 employment] 원고는 국내 자회사 대표이사로 근무하면서 계속 근무·양도금지·10년 내 행사 조건으로 모회사의 모회사로부터 주식매수선택권을 받아 2000. 4. 5. 행사하였다. 행사이익은 자회사 경영에 영향을 미치는 모회사가 지급한 것으로 원고의 근로와 상관관계 내지 경제적 합리성에 기한 대가관계가 있어 을종근로소득이고, 부여자와 직접  -/
def «2007두1415-1» : Facts := { date := 20000405, assessed := .employment, employmentRel := some true }

/-- 2007두1941-1 (선고 20071025). [법원 구분 employment] 원고는 미국법인 한국지점 대표로 근무하며 1년 이상 근무, 고용계약 해지시 자동 해지, 양도불가 조건으로 90% 이상 지분 모회사로부터 주식매수선택권을 부여받아 1998. 4. 8.~2001. 5. 14. 6회 행사하였다. 모회사가 자회사 경영에 영향을 미치고 행사이익이 원고의 근로와 상관관계 내지 경제적 합리성에 기한 대 -/
def «2007두1941-1» : Facts := { date := 19980408, assessed := .employment, employmentRel := some true }

/-- 2007두5172-1 (선고 20071115). [법원 구분 employment] 원고들은 국내 자회사 임직원으로 일정 기간 근무, 고용계약 해지시 실효, 양도금지 조건으로 67~100% 지분 외국 모회사로부터 주식매수선택권을 받아 1996~2000년 행사하였다. 행사이익은 자회사에 제공한 근로와 상관관계 내지 경제적 합리성에 기한 대가관계가 있어 을종근로소득이고, 부여자와 직접 고용관계가 없거나 행사  -/
def «2007두5172-1» : Facts := { date := 20071115, assessed := .employment, employmentRel := some true, statutory := some false }

/-- 2006두9535-1 (선고 20080131). [법원 구분 business] 사업장 수용·양도로 받는 보상금 중 양도소득세 과세대상 자산의 대가보상금은 양도소득, 그 밖의 자산손실·영업·휴폐업·이전보상 등 사업 관련 손실보상금은 사업의 태양에 따른 사업소득이다. 원고는 1993. 11.~2001. 11. 주택을 임대하고 2000. 7. 부동산업 사업자등록을 하였으며 2002. 5. 양도대가와 별도로 영 -/
def «2006두9535-1» : Facts := { date := 20021231, assessed := .business, continuous := some true }

/-- 2007두4506-1 (선고 20080612). [법원 구분 other_income] 피고는 근로소득임을 전제로 상고하였다(판결문에 처분 내용 명시는 없음). 전속계약금은 전속계약 대가로 받는 일시적·우발적 소득이고, 근로소득인지 기타소득인지는 형식·명칭이 아니라 실질과 직업활동 내용 등을 고려해 판단한다. 이 사건 계약금은 고용계약과 별개로 화장품 판매 능력을 가진 원고들이 근로와 무관하게 10년간 경 -/
def «2007두4506-1» : Facts := { date := 20080612, assessed := .employment, employmentRel := some false, listedOther := some true }

/-- 2006두4967-1 (선고 20081224). [법원 구분 None] 근로소득은 근로 제공과 대가관계에 있는 일체의 경제적 이익과 근로를 전제로 밀접히 관련되어 근로조건의 내용을 이루는 급여를 포함하나, 3개 법인의 주주에 불과한 원고가 상계로 얻은 경제적 이익은 근로소득에 해당하지 않는다는 원심을 지지(피고 상고 기각, 원고 상고는 상고이유서 미제출로 기각). 정당한 소득 구분은 판단하지 않음. -/
def «2006두4967-1» : Facts := { date := 20081224, assessed := .employment, employmentRel := some false }

/-- 2008두21768-1 (선고 20100722). [법원 구분 business] 원고 등이 2004. 1. 8. 오피스텔을 신축하여 2005. 12. 29. 전부 매도하여 보유기간이 2년 미만이나 이득이 상당하고, 1996년부터 여러 차례 토지를 취득·신축하여 1~3년 내 매도하였으며 매도 목적으로 신축 후 매도시까지만 임대한 점 등에 비추어 수익목적의 계속성·반복성 있는 사업활동이므로 사업소득이라는 원심 -/
def «2008두21768-1» : Facts := { date := 20051231, assessed := .business, continuous := some true }

/-- 2010두8430-2 (선고 20100909). [법원 구분 business] 사업소득은 영리를 목적으로 독립된 지위에서 계속·반복적으로 행해지는 사업에서 발생하는 소득이고, 관리단이 실비변상적 관리비와 별도로 받은 주차료 수입은 종합소득세 과세대상이라는 원심을 지지. 비영리법인 고유번호증 발급은 공적 견해표명이 아니어서 신의칙·비과세관행 위반도 아님. -/
def «2010두8430-2» : Facts := { date := 20100909, assessed := .business, continuous := some true }

/-- 2010두29192-1 (선고 20130228). [법원 구분 business] 원고는 1991년부터 2002년까지 6회에 걸쳐 분당 소재 토지를 취득하여 상가를 신축하고 3개월~1년 6개월 임대 후 양도하거나 매수인 지위를 2~9개월 만에 양도하였으므로 되팔아 수익을 얻기 위한 계속·반복 거래로서 부동산매매업의 사업소득이라는 원심을 지지. 시행규칙상 판매횟수 기준은 예시에 불과하다. -/
def «2010두29192-1» : Facts := { date := 20011231, assessed := .business, continuous := some true }

/-- 2010두29192-4 (선고 20130228). [법원 구분 business] 구 소득세법 제19조 제1항 제12호와 시행령 제34조는 부동산매매업을 한국표준산업분류상 부동산공급업 등으로 정하고, 표준산업분류는 '구입한 부동산을 임대·운영하지 않고 재판매하는 경우'를 포함하므로, 대금 청산 전 재판매인 매수인 지위 양도도 부동산공급업에 포함된다. 매수인 지위는 부동산이 아닌 권리에 불과하다며 부동산매매업 -/
def «2010두29192-4» : Facts := { date := 20021231, assessed := .business, continuous := some true, statutory := some true }

/-- 2012두29172-2 (선고 20130524). [법원 구분 business] 휴·폐업보상금은 그 사업의 태양에 따른 사업소득이고, 농민의 축산소득은 전업·부업을 불문하고 시행령 제9조 제1항 각 호가 정한 범위(돼지 500마리 규모 축산소득, 그 외 연 1,200만 원 이하) 내에서는 비과세 농가부업소득이므로, 2006년 개업하여 2008년 월평균 847마리를 사육한 원고의 폐업보상금 319,286,6 -/
def «2012두29172-2» : Facts := { date := 20081231, assessed := .business, continuous := some true, statutory := some true }

/-- 2010두27288-1 (선고 20130913). [법원 구분 other_income] 사례금은 사무처리·역무제공 등과 관련하여 사례의 뜻으로 지급되는 금품으로 수수의 동기·목적, 상대방과의 관계, 금액 등을 종합하여 판단한다. 원고가 2004. 7. 9. 약정하고 2004. 9. 16. 사임하여 받은 보상금 6,999,990,000원은 교회가 학교법인 실제 운영자 지위를 물려받을 절차를 밟아 준 데 대한 -/
def «2010두27288-1» : Facts := { date := 20041231, assessed := .otherIncome, listedOther := some true }

/-- 2010두27288-4 (선고 20130913). [법원 구분 None] 약정서 제16조상 원고가 보상금으로 학교 경영상 필요한 미승인 부채를 법인 분리 전에 상환하기로 한 것이라면, 그 상당액은 교회로부터 지급을 위탁받거나 보상금에서 상환하기로 예정된 것으로서 실질과세원칙상 사례금으로 보기 어렵다. 약정 취지, 학교 경영상 필요 채무의 범위, 실제 상환 여부를 심리하지 않은 원심을 파기환송(금액 미확정) -/
def «2010두27288-4» : Facts := { date := 20041231, assessed := .otherIncome, listedOther := some false }

/-- 2011두6493-1 (선고 20130913). [법원 구분 capital_gain] 임목 양도소득이 사업소득이면 원칙적으로 그 부분을 제외한 나머지만 임지 양도소득세 대상이나, 육림활동이 없거나 사업성이 없으면 임목이 별도 거래대상이 된 특별한 사정이 없는 한 전부 양도소득이다. 매매계약서에 수목에 관한 내용이 없어 별도 거래대상으로 보기 어렵고 원고가 임업을 영위하거나 사업자등록을 한 자료도 없으므로 -/
def «2011두6493-1» : Facts := { date := 20130913, assessed := .capitalGain, continuous := some false }

/-- 2012두23853-1 (선고 20130913). [법원 구분 capital_gain] '매매대금은 임목 가액을 포함한다'는 특약이 있었으나 계약서상 목적물은 임야뿐이고 토지만 거래로 신고하였으며 매수인이 전원주택부지로 개발하고 대금 전액을 토지로 계상한 점, 원고가 산림경영계획 인가나 사업자등록을 한 적이 없는 점, 임목의 수종·수령·수량 등에 비추어 임업(육림업)의 일환으로 양도한 것이 아니라 임야의  -/
def «2012두23853-1» : Facts := { date := 20130913, assessed := .capitalGain, continuous := some false }

/-- 2012두3446-1 (선고 20140123). [법원 구분 None] 구 소득세법 제21조 제1항 제10호와 시행령 제41조 제7항의 '계약' 내지 '재산권에 관한 계약'은 엄격한 의미의 계약만을 가리키므로, 재산권에 관한 계약을 원인으로 성립하였다는 등의 특별한 사정이 없는 한 소송상 화해는 포함되지 않는다. 소유권이전등기 분쟁의 소송상 화해에서 비로소 발생한 처분대금분배 화해조항 위반을 이유로 20 -/
def «2012두3446-1» : Facts := { date := 20080312, assessed := .otherIncome, listedOther := some false, statutory := some true }

/-- 2012두7370-2 (선고 20140313). [법원 구분 business] 원고는 1991년부터 주택신축판매업을 해 온 자로서 1998. 12. 21. 토지를 취득하여 1999. 9. 2. 주택 신축 건축허가를 받고 건축 도중 소외 회사에 양도하였으므로 신축·분양 목적으로 취득한 것으로 보이고, 토지와 건물을 일괄 양도하는 거래관행상 주택은 사업소득, 토지는 양도소득으로 구분하는 것이 부적절하므로 토 -/
def «2012두7370-2» : Facts := { date := 20140313, assessed := .business, continuous := some true }

theorem «98두16682-2_ok» : calibrated «98두16682-2» = unlawful := by decide
theorem «99두5368-1_ok» : calibrated «99두5368-1» = lawful := by decide
theorem «2000두5203-1_ok» : calibrated «2000두5203-1» = lawful := by decide
theorem «99두5412-1_ok» : calibrated «99두5412-1» = lawful := by decide
theorem «99두11936-1_ok» : calibrated «99두11936-1» = unlawful := by decide
theorem «99두3324-2_ok» : calibrated «99두3324-2» = lawful := by decide
theorem «2002두3942-1_ok» : calibrated «2002두3942-1» = unlawful := by decide
theorem «2003두1059-4_ok» : calibrated «2003두1059-4» = lawful := by decide
theorem «2003두4089-1_ok» : calibrated «2003두4089-1» = lawful := by decide
theorem «2003두14505-1_ok» : calibrated «2003두14505-1» = lawful := by decide
theorem «2004두3984-1_ok» : calibrated «2004두3984-1» = lawful := by decide
theorem «2005두11203-1_ok» : calibrated «2005두11203-1» = lawful := by decide
theorem «2006두12692-1_ok» : calibrated «2006두12692-1» = unlawful := by decide
theorem «2005두1541-2_ok» : calibrated «2005두1541-2» = lawful := by decide
theorem «2007두1415-1_ok» : calibrated «2007두1415-1» = lawful := by decide
theorem «2007두1941-1_ok» : calibrated «2007두1941-1» = lawful := by decide
theorem «2007두5172-1_ok» : calibrated «2007두5172-1» = lawful := by decide
theorem «2006두9535-1_ok» : calibrated «2006두9535-1» = lawful := by decide
theorem «2007두4506-1_ok» : calibrated «2007두4506-1» = unlawful := by decide
theorem «2006두4967-1_ok» : calibrated «2006두4967-1» = unlawful := by decide
theorem «2008두21768-1_ok» : calibrated «2008두21768-1» = lawful := by decide
theorem «2010두8430-2_ok» : calibrated «2010두8430-2» = lawful := by decide
theorem «2010두29192-1_ok» : calibrated «2010두29192-1» = lawful := by decide
theorem «2010두29192-4_ok» : calibrated «2010두29192-4» = lawful := by decide
theorem «2012두29172-2_fail» : calibrated «2012두29172-2» ≠ undetermined := by decide
theorem «2010두27288-1_ok» : calibrated «2010두27288-1» = lawful := by decide
theorem «2010두27288-4_fail» : calibrated «2010두27288-4» ≠ undetermined := by decide
theorem «2011두6493-1_ok» : calibrated «2011두6493-1» = lawful := by decide
theorem «2012두23853-1_ok» : calibrated «2012두23853-1» = lawful := by decide
theorem «2012두3446-1_ok» : calibrated «2012두3446-1» = unlawful := by decide
theorem «2012두7370-2_ok» : calibrated «2012두7370-2» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두16682-2_literal» : literal «98두16682-2» = unlawful := by decide
theorem «99두5368-1_literal» : literal «99두5368-1» = lawful := by decide
theorem «2000두5203-1_literal» : literal «2000두5203-1» = lawful := by decide
theorem «99두5412-1_literal» : literal «99두5412-1» = lawful := by decide
theorem «99두11936-1_literal» : literal «99두11936-1» = unlawful := by decide
theorem «99두3324-2_literal» : literal «99두3324-2» = lawful := by decide
theorem «2002두3942-1_literal» : literal «2002두3942-1» = unlawful := by decide
theorem «2003두1059-4_literal» : literal «2003두1059-4» = lawful := by decide
theorem «2003두4089-1_literal» : literal «2003두4089-1» = lawful := by decide
theorem «2003두14505-1_literal» : literal «2003두14505-1» = lawful := by decide
theorem «2004두3984-1_literal» : literal «2004두3984-1» = lawful := by decide
theorem «2005두11203-1_literal» : literal «2005두11203-1» = lawful := by decide
theorem «2006두12692-1_literal» : literal «2006두12692-1» = unlawful := by decide
theorem «2005두1541-2_literal» : literal «2005두1541-2» = lawful := by decide
theorem «2007두1415-1_literal» : literal «2007두1415-1» = lawful := by decide
theorem «2007두1941-1_literal» : literal «2007두1941-1» = lawful := by decide
theorem «2007두5172-1_literal» : literal «2007두5172-1» = lawful := by decide
theorem «2006두9535-1_literal» : literal «2006두9535-1» = lawful := by decide
theorem «2007두4506-1_literal» : literal «2007두4506-1» = unlawful := by decide
theorem «2006두4967-1_literal» : literal «2006두4967-1» = unlawful := by decide
theorem «2008두21768-1_literal» : literal «2008두21768-1» = lawful := by decide
theorem «2010두8430-2_literal» : literal «2010두8430-2» = lawful := by decide
theorem «2010두29192-1_literal» : literal «2010두29192-1» = lawful := by decide
theorem «2010두29192-4_literal» : literal «2010두29192-4» = lawful := by decide
theorem «2012두29172-2_literal_fails» : literal «2012두29172-2» ≠ undetermined := by decide
theorem «2010두27288-1_literal» : literal «2010두27288-1» = lawful := by decide
theorem «2010두27288-4_literal_fails» : literal «2010두27288-4» ≠ undetermined := by decide
theorem «2011두6493-1_literal» : literal «2011두6493-1» = lawful := by decide
theorem «2012두23853-1_literal» : literal «2012두23853-1» = lawful := by decide
theorem «2012두3446-1_literal» : literal «2012두3446-1» = unlawful := by decide
theorem «2012두7370-2_literal» : literal «2012두7370-2» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두16682-2", «98두16682-2», unlawful),
  ("99두5368-1", «99두5368-1», lawful),
  ("2000두5203-1", «2000두5203-1», lawful),
  ("99두5412-1", «99두5412-1», lawful),
  ("99두11936-1", «99두11936-1», unlawful),
  ("99두3324-2", «99두3324-2», lawful),
  ("2002두3942-1", «2002두3942-1», unlawful),
  ("2003두1059-4", «2003두1059-4», lawful),
  ("2003두4089-1", «2003두4089-1», lawful),
  ("2003두14505-1", «2003두14505-1», lawful),
  ("2004두3984-1", «2004두3984-1», lawful),
  ("2005두11203-1", «2005두11203-1», lawful),
  ("2006두12692-1", «2006두12692-1», unlawful),
  ("2005두1541-2", «2005두1541-2», lawful),
  ("2007두1415-1", «2007두1415-1», lawful),
  ("2007두1941-1", «2007두1941-1», lawful),
  ("2007두5172-1", «2007두5172-1», lawful),
  ("2006두9535-1", «2006두9535-1», lawful),
  ("2007두4506-1", «2007두4506-1», unlawful),
  ("2006두4967-1", «2006두4967-1», unlawful),
  ("2008두21768-1", «2008두21768-1», lawful),
  ("2010두8430-2", «2010두8430-2», lawful),
  ("2010두29192-1", «2010두29192-1», lawful),
  ("2010두29192-4", «2010두29192-4», lawful),
  ("2012두29172-2", «2012두29172-2», undetermined),
  ("2010두27288-1", «2010두27288-1», lawful),
  ("2010두27288-4", «2010두27288-4», undetermined),
  ("2011두6493-1", «2011두6493-1», lawful),
  ("2012두23853-1", «2012두23853-1», lawful),
  ("2012두3446-1", «2012두3446-1», unlawful),
  ("2012두7370-2", «2012두7370-2», lawful)
]

end VJK.PIT.IncomeClass.Calibration
