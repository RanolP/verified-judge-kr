import VerifiedJudgeKr.CIT.Disposition

/-!
# 소득처분 보정용 판례 (2000~2014년 선고)

`scripts/cit67/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.Disposition.Calibration

open Verdict

/-- 98두16682-2 (선고 20000328). 원심은 주주 소외 2·3·4(소외 4는 주주 겸 비상근이사)에게 지급된 금원이 현실귀속된 기타소득이라 보아 징수처분을 적법하다 했다. 대법원은 그 금원 자체는 자산 무상·저가 이용 이익인 '경제적 이익'이 아니어서 기타소득에 해당할 수 없다며 원심을 파기환송하였다. 당초 처분은 상여 소득처분이었고 변경된 처분사유가 기타소득 현실귀속이다. -/
def «98두16682-2» : Facts := { date := 19881231, disposition := .otherIncome, recipient := some .shareholder, outflow := some true, estimated := some false }

/-- 99두3324-2 (선고 20010914). 재처분은 소득처분이 아니라 소외인에게 현실귀속된 갑종근로소득으로 본 것이다. 원심은 대주주이자 실질적 경영자인 소외인의 횡령금이 근로소득이고 사후 변제해도 달리 볼 것이 아니라고 했고, 대법원은 이를 지지했다. recovered=false는 사후 환원이 '특별한 사정'이 아니라는 취지다. -/
def «99두3324-2» : Facts := { date := 19941231, disposition := .bonus, recipient := some .representative, outflow := some true, estimated := some false, realRep := some true, recovered := some false }

/-- 99두3324-3 (선고 20010914). 1995 사업연도분은 개정 법인세법 제32조 제5항 및 시행령 제94조의2 제1항 제1호 단서에 의한 상여 소득처분으로 소득금액변동통지일에 지급 의제되었다. 대법원은 위헌 주장을 배척하고 원심을 유지했다. -/
def «99두3324-3» : Facts := { date := 19951231, disposition := .bonus, recipient := some .representative, outflow := some true, estimated := some false, realRep := some true, recovered := some false }

/-- 2000두3726-1 (선고 20020111). 피고는 매출누락액이 사외유출되어 대표이사에게 현실귀속되었다며 원천징수 갑종근로소득세를 징수했다. 원심은 가공부채 계상 후 회사 자금으로 사용했으니 사외유출이 아니라고 했으나, 대법원은 반제 예정 가수금으로 계상한 이상 매출누락액은 대표이사에게 귀속된 것이고 사업상 사용·징수처분 후 상계 대체처리는 영향이 없다며 파기환송했다. -/
def «2000두3726-1» : Facts := { date := 19941231, disposition := .bonus, recipient := some .representative, outflow := some true, estimated := some false, realRep := some true, recovered := some false }

/-- 2001두2560-2 (선고 20021206). 대표이사가 매출누락금을 모두 개인용도에 사용했다고 진술·확인했고 1987년부터 대표이사로 근무한 점 등에 비추어 매출누락금 전액이 사외유출되어 대표이사에게 현실귀속되었다는 원심을 지지했다(현실귀속 전제 근로소득세 부과). -/
def «2001두2560-2» : Facts := { date := 20021206, disposition := .bonus, recipient := some .representative, outflow := some true, estimated := some false, realRep := some true }

/-- 2002두1854-1 (선고 20030411). 피고는 특수관계 해외법인에 대한 미회수 매출채권 인정이자를 1997·1998 사업연도 익금산입하고 해외법인들의 기타소득으로 처분했다. 대법원은 법인세법 제67조의 '등'은 예시이고 (라)목은 상여·배당·기타사외유출에 속하지 않는 사외유출을 기타소득으로 처분하게 한 것으로 위임범위 내라는 원심을 지지했다. -/
def «2002두1854-1» : Facts := { date := 19981231, disposition := .otherIncome, recipient := some .otherPerson, outflow := some true, estimated := some false }

/-- 2002두1854-2 (선고 20030411). 매출채권을 장기간 방치해 인정이자 상당액이 사외유출된 것과 같은 결과가 된 경우도 사외유출이 분명한 경우라는 원심을 지지했다. -/
def «2002두1854-2» : Facts := { date := 19981231, disposition := .otherIncome, recipient := some .otherPerson, outflow := some true, estimated := some false }

/-- 2001두403-1 (선고 20030905). 원고는 소득금액조정합계표 작성요령 제4호 단서에 따라 카드 수수료 등을 기타사외유출로 처분해 유보소득에서 공제했다. 대법원은 작성요령은 행정규칙에 불과하고 사외유출되지 않은 금액은 기타사외유출로 보아 공제할 수 없다는 원심을 지지했다(과세관청의 유보소득 계산 적법). -/
def «2001두403-1» : Facts := { date := 20030905, disposition := .retained, outflow := some false, estimated := some false }

/-- 2002두9254-1 (선고 20040409). 전임 대표이사가 부지 매입가를 부풀려 약 560억 원을 횡령했고 피고는 대표자 상여로 소득처분했다. 원심은 그가 직함과 달리 실질적으로 까르푸 그룹의 피용자이고 원고가 손해배상채권을 보유하며 국내외 소송·계좌동결 등으로 횡령을 추인하지 않았으므로 사외유출이 아니라고 보았고, 대법원은 이를 지지했다(피고 상고 기각). recovered=true는 회수 의사가 -/
def «2002두9254-1» : Facts := { date := 19971231, disposition := .bonus, recipient := some .employee, outflow := some false, estimated := some false, realRep := some false, recovered := some true }

/-- 2003두1059-1 (선고 20040709). 원심은 가지급금이 토지취득자금 무상대여이므로 인정이자 상당 이익이 주주들에게 현실귀속되었다고 했다. 대법원은 가지급금 실질이 회사가 골프장 부지 취득에 사업상 사용한 것이어서 사외유출·현실귀속으로 보기 어렵다며 파기했다(피고도 이들 주주는 수입이 없다고 자인). -/
def «2003두1059-1» : Facts := { date := 19941231, disposition := .otherIncome, recipient := some .shareholder, outflow := some false, estimated := some false }

/-- 2003두1059-2 (선고 20040709). 피고 주장대로 박성철에게 소요자금 초과 가지급금이나 매수하지 않은 토지 관리비 명목 지급이 있었는지, 그 경위·용도를 심리해 실질에 따라 판단하라며 환송했다. -/
def «2003두1059-2» : Facts := { date := 19941231, disposition := .otherIncome, recipient := some .shareholder, estimated := some false }

/-- 2003두1059-3 (선고 20040709). 원심은 감정결과로 정상시가를 정하고, 주주들이 가지급금 공제 후 대금을 직접 받고 회사 비용으로 취득한 토지 일부를 계속 보유한 점 등으로 고가매입액이 주주들에게 현실귀속되었고 배당소득으로 추인된다고 보았다. 대법원은 이를 지지했다(피고 상고 아닌 원고 상고 기각 부분). -/
def «2003두1059-3» : Facts := { date := 19921231, disposition := .dividend, recipient := some .shareholder, outflow := some true, estimated := some false }

/-- 2003두15300-1 (선고 20050512). 피고는 1998 사업연도 매출누락액을 귀속불분명으로 보아 실질적 대표자인 원고에 대한 상여로 소득처분하고 종합소득세를 부과했으나, 원심은 소득금액변동통지 송달 하자로 그 과세가 위법하다고 보고 변경된 현실귀속 사유로 처분을 적법하다 했다. 대법원은 장부 기재가 임의로 된 것이고 공사대금 상당 부분이 원고 아닌 자에게 지급되었을 여지가 있어 원고에게 현실귀속 -/
def «2003두15300-1» : Facts := { date := 19981231, disposition := .bonus, recipient := some .unclear, estimated := some false, realRep := some true }

/-- 2005두10644-1 (선고 20070426). 원심은 1996 사업연도 결산서상 대지급금 15억 2천만 원을 특수관계 소멸시까지 회수하지 않았으니 사외유출이고 귀속불분명으로 대표이사에게 한 상여처분이 정당하다고 했다. 대법원은 그 사정만으로 익금산입 대상이자 사외유출되었다고 단정할 수 없고 이는 과세관청이 입증해야 한다며 심리미진으로 파기환송했다. -/
def «2005두10644-1» : Facts := { date := 20070426, disposition := .bonus, estimated := some false }

/-- 2005두5666-2 (선고 20070907). 군산세무서장은 임야 매수·매도대금을 익금산입하고 임원인 원고에 대한 상여로 소득처분했다. 대법원은 원고가 장수군 임야를 근로제공이나 대가 없이 사실상 취득했다는 원심 인정을 지지하며 원고의 나머지 상고를 기각했다(피고의 나머지 패소부분은 상고이유 기재 없음). -/
def «2005두5666-2» : Facts := { date := 19971231, disposition := .bonus, recipient := some .officer, outflow := some true, estimated := some false }

/-- 2005두8030-1 (선고 20080118). 법인이 2000·2001 사업연도 법인세를 신고하지 않아 추계결정한 과세표준 상당액을 등기부상 대표이사인 원고에게 상여처분했다. 원고는 지배주주 간 이해조정과 준공검사 등 행정업무를 실제 수행하고 보수를 받았으므로 대표이사 권한을 일정 부분 실제 행사하고 경영에 실질적으로 관여한 대표자이며, 지배주주가 따로 있다는 이유만으로 명목상 대표이사로 볼 수 없다는 -/
def «2005두8030-1» : Facts := { date := 20011231, disposition := .bonus, recipient := some .representative, estimated := some true, realRep := some true }

/-- 2005두8030-2 (선고 20080118). 원고는 상여처분 금액이 실제로는 지배주주 소외 2·3에게 귀속되었으므로 실질과세 원칙 위반이라고 주장했으나, 대법원은 추계 인정상여에서는 실제 귀속자를 묻지 않는다며 배척했다. 소외 2·3은 등기 임원이 아니고 소외 4·5는 경영을 사실상 지배하지 않아 구 시행령 제106조 제1항 제1호 단서 특례규정상 대표자가 아니라는 결론도 유지했다(당기순이익 자료 미 -/
def «2005두8030-2» : Facts := { date := 20011231, disposition := .bonus, recipient := some .representative, estimated := some true, realRep := some true }

/-- 2006두187-1 (선고 20080424). 매출누락액 등을 대표이사인 원고에게 상여처분하고 종합소득세를 부과한 사안이다. 대법원은 법 제67조의 '그 귀속자에 따라'라는 문언에도 위임 범위에 귀속불분명의 경우가 포함된다며 시행령 단서가 유효하다는 원심을 지지했다. -/
def «2006두187-1» : Facts := { date := 20080424, disposition := .bonus, recipient := some .representative, outflow := some true, estimated := some false, realRep := some true }

/-- 2006두187-3 (선고 20080424). 원심은 등기부상 대표이사는 실질적 운영자로 추정되고 명목상 대표이사라는 사실은 이를 주장하는 자가 입증해야 한다며, 원고가 적어도 남편과 함께 회사를 실질적으로 경영했다고 인정했고 대법원은 이를 지지했다. 인정상여를 남편과 1/2씩 안분해야 한다는 주장은 상고심에서 처음 낸 새로운 주장이라 배척했다. -/
def «2006두187-3» : Facts := { date := 20080424, disposition := .bonus, recipient := some .representative, outflow := some true, estimated := some false, realRep := some true }

/-- 2007두23323-1 (선고 20081113). 원심은 소외 2(84억 원)·소외 4(213억여 원)가 대표이사 내지 실질적 경영자이므로 회사의 추인·묵인 여부와 관계없이 횡령금이 사외유출되었다며 상여처분을 적법하다고 했다. 대법원은 소액주주가 45% 이상인 상장법인으로 이들 의사를 회사 의사와 동일시하기 어렵고, 회사가 묵인·추인하지 않았으며 형사고소·손해배상 승소판결로 채권을 확보한 점에서 횡령 당시 -/
def «2007두23323-1» : Facts := { date := 20081113, disposition := .bonus, recipient := some .representative, outflow := some false, estimated := some false, realRep := some true, recovered := some true }

/-- 2006두11620-3 (선고 20081211). 무상양도로 인한 부당행위계산 부인 세무조정소득을 원고 회사 익금에 산입하고 기타사외유출로 처분한 뒤, 그 소득이 임차원고들의 사업소득 또는 수익으로 무상 귀속되었다며 소득세·법인세를 부과한 것이 적법하다는 원심을 지지했다. already_taxed_recipient=true는 이 사건 부과로 귀속자 소득에 포함되었다는 의미다. -/
def «2006두11620-3» : Facts := { date := 20081211, disposition := .otherOutflow, recipient := some .business, outflow := some true, estimated := some false, alreadyTaxed := some true }

/-- 2007두1439-2 (선고 20090820). 원심은 가공 매입액 12억 8,729만여 원과 그 부가가치세 1억 2,872만여 원의 합계가 사외유출되었고 귀속이 불분명하므로 구 시행령 제106조 제1항 제1호 단서에 따라 2002 사업연도 대표자 소외 2에게 귀속된 것으로 보았다. 대법원은 매입세액을 손금산입하지 않아 익금가산은 가공 매입액만 하더라도 사외유출된 매입세액 상당액이 소득처분 대상에서 제외 -/
def «2007두1439-2» : Facts := { date := 20021231, disposition := .bonus, recipient := some .representative, outflow := some true, estimated := some false }

/-- 2007두20959-1 (선고 20100128). 소외 1은 회사를 실질적으로 경영하는 1인 주주 겸 그룹 회장으로 회사 자금 120억 원을 빼돌렸고, 회사는 이를 관계회사 대여금·지정기부금으로 처리했으며 고소·채권보전·손해배상청구 등 회수 노력을 전혀 하지 않았다. 대법원은 사외유출되어 소외 1에게 귀속되었다는 원심 결론을 지지했다(대표자 상여 소득처분). -/
def «2007두20959-1» : Facts := { date := 19981231, disposition := .bonus, recipient := some .representative, outflow := some true, estimated := some false, realRep := some true, recovered := some false }

/-- 2007두11382-1 (선고 20100429). 허위 매입세금계산서(1995~2001 사업연도, 103억여 원) 매입액을 손금불산입하고 사외유출·귀속불분명으로 대표자 소외 3에게 인정상여처분했다. 대법원은 시행령 단서가 위임범위 내라는 원심 전제를 지지했다. -/
def «2007두11382-1» : Facts := { date := 20100429, disposition := .bonus, recipient := some .representative, outflow := some true, estimated := some false, realRep := some true }

/-- 2007두11382-2 (선고 20100429). 원심은 소외 1·2는 명목상 대표이사일 뿐 실질적으로 소외 3이 원고를 운영했으므로 소외 3이 대표자 인정상여처분 대상인 대표자라고 판단했고, 대법원은 이를 지지했다(인정상여 상대방인 소외 3 기준 real_representative=true). -/
def «2007두11382-2» : Facts := { date := 20100429, disposition := .bonus, recipient := some .representative, outflow := some true, estimated := some false, realRep := some true }

/-- 2010두11108-2 (선고 20101028). 원심은 소외 4가 원고 1의 등기부상 대표이사였거나 괄호 안 주주 등 임원 요건을 갖추었다는 증거가 없어 대표자가 아니라고 판단했고, 대법원은 경영을 사실상 지배하더라도 이 경우 대표자에 해당하지 않는다며 피고 상고를 기각했다(소외 4에 대한 인정상여 위법). 소외 4의 사실상 지배 여부는 확정되지 않았다. -/
def «2010두11108-2» : Facts := { date := 20101028, disposition := .bonus, recipient := some .unclear, outflow := some true, estimated := some false, realRep := some false }

/-- 2009두9307-1 (선고 20111110). 원고는 2003 사업연도 사외유출액을 2005. 5. 17. 대표이사로부터 회수하고 수정신고하며 사내유보로 처리했으나, 이는 2005. 4. 6.경 과세자료 해명안내문을 받아 경정을 미리 안 뒤의 회수라 시행령 제106조 제4항 단서에 따라 자기시정 기회를 상실했다. 대법원은 대표이사 상여 처분과 원천징수 근로소득세 고지가 적법하다는 원심을 지지했다(rec -/
def «2009두9307-1» : Facts := { date := 20031231, disposition := .bonus, recipient := some .representative, outflow := some true, estimated := some false, recovered := some true }

/-- 2009두2887-2 (선고 20120509). 원심은 회사가 손해배상 승소·형사고소를 했고 금융당국이 공적자금을 투입한 점 등을 들어 사외유출이 아니라며 1997년 귀속 726억여 원 통지를 위법하다고 했다. 대법원은 횡령 무렵 소외 1이 회사를 사실상 지배해 그 의사를 회사 의사와 동일시할 수 있고 회사가 사실상 묵인·추인했으며, 1년 6개월 후 금융감독원 고발과 관리명령 이후 타의에 의한 회수조치는 -/
def «2009두2887-2» : Facts := { date := 19971231, disposition := .bonus, recipient := some .representative, outflow := some true, estimated := some false, realRep := some true, recovered := some false }

/-- 2011두30205-1 (선고 20120628). 원심은 폐업으로 특수관계가 소멸하고 대여금을 회수하지 않아 원고에게 확정 귀속되었다며 상여처분과 종합소득세 부과를 적법하다고 했다. 대법원은 원고 가족만 주주인 회사가 폐업하며 청산절차의 일환으로 대여금 상당액을 잔여재산으로 분배했을 여지가 크고 사외유출이 분명하다고 보기 어렵다며 파기환송했다. 피고가 근거로 삼은 법인세법 기본통칙은 행정규칙으로 처분 근거 -/
def «2011두30205-1» : Facts := { date := 20071231, disposition := .bonus, outflow := some false, estimated := some false }

/-- 2010두382-1 (선고 20120726). 허위 매입세금계산서 매입액 중 2억 9,722만 원은 대응 미지급금 채무가 명목상 계상되어 있었다. 원심은 가공경비로 손금산입되었다는 사유만으로 사외유출로 보아 그 중 2억 5,575만 원을 대표이사 원고에 대한 인정상여로 처분하고 종합소득세를 부과한 처분을 적법하다 했으나, 대법원은 순자산 변화가 없어 다른 사정이 없는 한 사외유출이 아니라며 파기환송했다 -/
def «2010두382-1» : Facts := { date := 20041231, disposition := .bonus, recipient := some .representative, outflow := some false, estimated := some false }

/-- 2010두7796-1 (선고 20121129). 원고들은 컨설팅 용역비(가공경비 등)를 손금불산입하며 기타소득으로 스스로 소득처분하고 추가배당 후 소득공제를 신청했는데, 피고는 이를 불인정해 증액경정했다. 원심은 원고들이 자산관리회사 등에 손해배상청구권 등을 가지고 결국 회수한 이상 소득증가분은 원고들에게 유보되어 있어 추가배당이 적법하고 소득공제 대상이라며 증액경정을 위법하다 했고, 대법원은 이를 수긍 -/
def «2010두7796-1» : Facts := { date := 20031231, disposition := .otherIncome, recipient := some .otherPerson, outflow := some false, estimated := some false, recovered := some true }

/-- 2010두20805-1 (선고 20130328). 원심은 매출누락액이 사외유출되었다고 보고 대표자 소외 2에 대한 소득처분과 소득금액변동통지를 적법하다 했다. 대법원은 귀속이 분명하다는 증명책임은 납세의무자에게 있고 매출누락액이 소외 1에게 귀속되었음이 분명하다고 인정되기 어려워 원고 주장은 배척될 것이 분명하다며 판단누락 주장을 배척했다. -/
def «2010두20805-1» : Facts := { date := 20001231, disposition := .bonus, recipient := some .unclear, outflow := some true, estimated := some false }

/-- 2013두611-1 (선고 20130523). 원심은 4억 6,000만 원은 회사가 미수금채권으로 보유하다 명의신탁으로 부외자산(상가)으로 보유해 사외유출이 아니라며 이 부분 2005년 귀속 종합소득세 부과를 위법하다 했다. 대법원은 일부 사원만 채권을 알았고, 회사가 선순위 근저당 이자를 부담할 이유가 없었으며 대물변제 명의가 원고 동생인 점 등으로 장부 미기장 시점에 이미 사외유출되었을 여지가 크다 -/
def «2013두611-1» : Facts := { date := 20051231, disposition := .bonus, recipient := some .representative, estimated := some false }

/-- 2013두611-2 (선고 20130523). 원심은 원고에게 현실귀속된 것은 2006년 배당 9,200만 원뿐이라며 이를 초과하는 상여 부분을 위법하다 했다. 대법원은 배당금지급서 등에 원고 8,000만 원 수령, 원고 가지급금 2억 원 회수, 사용처 불명 4,000만 원 등이 나타나 3억 2,000만 원 상당이 원고에게 귀속되었거나 귀속불명일 여지가 있다며, 실제 귀속자·귀속불명 여부·귀속시기 등을 -/
def «2013두611-2» : Facts := { date := 20061231, disposition := .bonus, recipient := some .unclear, outflow := some true, estimated := some false }

/-- 2012두25248-1 (선고 20141127). 원심은 고가 양수액을 귀속자(완전자회사 주주들)에게 상여나 기타소득으로 처분할 수 있다며 소득금액변동통지를 적법하다 했다. 대법원은 직권으로, 완전자회사 주주가 얻은 이익은 구 상증세법 제42조 제1항 제3호로 증여세가 과세되므로 시행령 제88조 제1항 제8호에 준해 기타사외유출로 처분해야 하고 귀속자에게 배당·상여·기타소득 처분을 할 수 없다며 파기환송했 -/
def «2012두25248-1» : Facts := { date := 20141127, disposition := .bonus, recipient := some .shareholder, outflow := some true, estimated := some false, alreadyTaxed := some true }

theorem «98두16682-2_ok» : calibrated «98두16682-2» = unlawful := by decide
theorem «99두3324-2_ok» : calibrated «99두3324-2» = lawful := by decide
theorem «99두3324-3_ok» : calibrated «99두3324-3» = lawful := by decide
theorem «2000두3726-1_ok» : calibrated «2000두3726-1» = lawful := by decide
theorem «2001두2560-2_ok» : calibrated «2001두2560-2» = lawful := by decide
theorem «2002두1854-1_ok» : calibrated «2002두1854-1» = lawful := by decide
theorem «2002두1854-2_ok» : calibrated «2002두1854-2» = lawful := by decide
theorem «2001두403-1_ok» : calibrated «2001두403-1» = lawful := by decide
theorem «2002두9254-1_ok» : calibrated «2002두9254-1» = unlawful := by decide
theorem «2003두1059-1_ok» : calibrated «2003두1059-1» = unlawful := by decide
theorem «2003두1059-2_ok» : calibrated «2003두1059-2» = undetermined := by decide
theorem «2003두1059-3_ok» : calibrated «2003두1059-3» = lawful := by decide
theorem «2003두15300-1_fail» : calibrated «2003두15300-1» ≠ unlawful := by decide
theorem «2005두10644-1_ok» : calibrated «2005두10644-1» = undetermined := by decide
theorem «2005두5666-2_ok» : calibrated «2005두5666-2» = lawful := by decide
theorem «2005두8030-1_ok» : calibrated «2005두8030-1» = lawful := by decide
theorem «2005두8030-2_ok» : calibrated «2005두8030-2» = lawful := by decide
theorem «2006두187-1_ok» : calibrated «2006두187-1» = lawful := by decide
theorem «2006두187-3_ok» : calibrated «2006두187-3» = lawful := by decide
theorem «2007두23323-1_ok» : calibrated «2007두23323-1» = unlawful := by decide
theorem «2006두11620-3_ok» : calibrated «2006두11620-3» = lawful := by decide
theorem «2007두1439-2_ok» : calibrated «2007두1439-2» = lawful := by decide
theorem «2007두20959-1_ok» : calibrated «2007두20959-1» = lawful := by decide
theorem «2007두11382-1_ok» : calibrated «2007두11382-1» = lawful := by decide
theorem «2007두11382-2_ok» : calibrated «2007두11382-2» = lawful := by decide
theorem «2010두11108-2_ok» : calibrated «2010두11108-2» = unlawful := by decide
theorem «2009두9307-1_ok» : calibrated «2009두9307-1» = lawful := by decide
theorem «2009두2887-2_ok» : calibrated «2009두2887-2» = lawful := by decide
theorem «2011두30205-1_ok» : calibrated «2011두30205-1» = unlawful := by decide
theorem «2010두382-1_ok» : calibrated «2010두382-1» = unlawful := by decide
theorem «2010두7796-1_ok» : calibrated «2010두7796-1» = unlawful := by decide
theorem «2010두20805-1_ok» : calibrated «2010두20805-1» = lawful := by decide
theorem «2013두611-1_ok» : calibrated «2013두611-1» = undetermined := by decide
theorem «2013두611-2_fail» : calibrated «2013두611-2» ≠ undetermined := by decide
theorem «2012두25248-1_ok» : calibrated «2012두25248-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두16682-2_literal» : literal «98두16682-2» = unlawful := by decide
theorem «99두3324-2_literal» : literal «99두3324-2» = lawful := by decide
theorem «99두3324-3_literal» : literal «99두3324-3» = lawful := by decide
theorem «2000두3726-1_literal» : literal «2000두3726-1» = lawful := by decide
theorem «2001두2560-2_literal» : literal «2001두2560-2» = lawful := by decide
theorem «2002두1854-1_literal» : literal «2002두1854-1» = lawful := by decide
theorem «2002두1854-2_literal» : literal «2002두1854-2» = lawful := by decide
theorem «2001두403-1_literal» : literal «2001두403-1» = lawful := by decide
theorem «2002두9254-1_literal» : literal «2002두9254-1» = unlawful := by decide
theorem «2003두1059-1_literal» : literal «2003두1059-1» = unlawful := by decide
theorem «2003두1059-2_literal_fails» : literal «2003두1059-2» ≠ undetermined := by decide
theorem «2003두1059-3_literal» : literal «2003두1059-3» = lawful := by decide
theorem «2003두15300-1_literal_fails» : literal «2003두15300-1» ≠ unlawful := by decide
theorem «2005두10644-1_literal_fails» : literal «2005두10644-1» ≠ undetermined := by decide
theorem «2005두5666-2_literal» : literal «2005두5666-2» = lawful := by decide
theorem «2005두8030-1_literal» : literal «2005두8030-1» = lawful := by decide
theorem «2005두8030-2_literal» : literal «2005두8030-2» = lawful := by decide
theorem «2006두187-1_literal» : literal «2006두187-1» = lawful := by decide
theorem «2006두187-3_literal» : literal «2006두187-3» = lawful := by decide
theorem «2007두23323-1_literal» : literal «2007두23323-1» = unlawful := by decide
theorem «2006두11620-3_literal» : literal «2006두11620-3» = lawful := by decide
theorem «2007두1439-2_literal» : literal «2007두1439-2» = lawful := by decide
theorem «2007두20959-1_literal» : literal «2007두20959-1» = lawful := by decide
theorem «2007두11382-1_literal» : literal «2007두11382-1» = lawful := by decide
theorem «2007두11382-2_literal» : literal «2007두11382-2» = lawful := by decide
theorem «2010두11108-2_literal» : literal «2010두11108-2» = unlawful := by decide
theorem «2009두9307-1_literal» : literal «2009두9307-1» = lawful := by decide
theorem «2009두2887-2_literal» : literal «2009두2887-2» = lawful := by decide
theorem «2011두30205-1_literal» : literal «2011두30205-1» = unlawful := by decide
theorem «2010두382-1_literal» : literal «2010두382-1» = unlawful := by decide
theorem «2010두7796-1_literal» : literal «2010두7796-1» = unlawful := by decide
theorem «2010두20805-1_literal» : literal «2010두20805-1» = lawful := by decide
theorem «2013두611-1_literal_fails» : literal «2013두611-1» ≠ undetermined := by decide
theorem «2013두611-2_literal_fails» : literal «2013두611-2» ≠ undetermined := by decide
theorem «2012두25248-1_literal» : literal «2012두25248-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두16682-2", «98두16682-2», unlawful),
  ("99두3324-2", «99두3324-2», lawful),
  ("99두3324-3", «99두3324-3», lawful),
  ("2000두3726-1", «2000두3726-1», lawful),
  ("2001두2560-2", «2001두2560-2», lawful),
  ("2002두1854-1", «2002두1854-1», lawful),
  ("2002두1854-2", «2002두1854-2», lawful),
  ("2001두403-1", «2001두403-1», lawful),
  ("2002두9254-1", «2002두9254-1», unlawful),
  ("2003두1059-1", «2003두1059-1», unlawful),
  ("2003두1059-2", «2003두1059-2», undetermined),
  ("2003두1059-3", «2003두1059-3», lawful),
  ("2003두15300-1", «2003두15300-1», unlawful),
  ("2005두10644-1", «2005두10644-1», undetermined),
  ("2005두5666-2", «2005두5666-2», lawful),
  ("2005두8030-1", «2005두8030-1», lawful),
  ("2005두8030-2", «2005두8030-2», lawful),
  ("2006두187-1", «2006두187-1», lawful),
  ("2006두187-3", «2006두187-3», lawful),
  ("2007두23323-1", «2007두23323-1», unlawful),
  ("2006두11620-3", «2006두11620-3», lawful),
  ("2007두1439-2", «2007두1439-2», lawful),
  ("2007두20959-1", «2007두20959-1», lawful),
  ("2007두11382-1", «2007두11382-1», lawful),
  ("2007두11382-2", «2007두11382-2», lawful),
  ("2010두11108-2", «2010두11108-2», unlawful),
  ("2009두9307-1", «2009두9307-1», lawful),
  ("2009두2887-2", «2009두2887-2», lawful),
  ("2011두30205-1", «2011두30205-1», unlawful),
  ("2010두382-1", «2010두382-1», unlawful),
  ("2010두7796-1", «2010두7796-1», unlawful),
  ("2010두20805-1", «2010두20805-1», lawful),
  ("2013두611-1", «2013두611-1», undetermined),
  ("2013두611-2", «2013두611-2», undetermined),
  ("2012두25248-1", «2012두25248-1», unlawful)
]

end VJK.CIT.Disposition.Calibration
