import VerifiedJudgeKr.CIT.Timing

/-!
# 손익 귀속시기 보정용 판례 (2000~2014년 선고)

`scripts/cit40/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.Timing.Calibration

open Verdict

/-- 98두1826-1 (선고 20000225). 과세관청은 과세소득의 존재와 그 소득이 당해 사업연도에 귀속된 사실을 입증해야 하는데, 채무면제익이 있었는지 또는 1993 사업연도에 귀속되었는지에 관한 입증이 부족하다는 원심 판단을 지지하였다(rights_fixed=false는 입증 부족에 따른 것). 소득을 숨겨 귀속연도 확정이 곤란하면 조사·확인한 연도에 귀속시켜야 한다는 피고 주장은 확정시기와 무관 -/
def «98두1826-1» : Facts := { date := 19931231, claimedYear := false, item := some .other, fixed := some false }

/-- 99두12069-1 (선고 20020125). 신탁출연금 납입은 사외에 신탁예치금 같은 자산을 적립한 것이고, 5년 이상 근속 종업원의 퇴직으로 주식매각대금 지급이 확정될 때 비로소 인건비로 손금 확정된다. 납입한 각 사업연도(1992~1994)의 손금이라는 원고 주장을 배척한 원심을 지지하여 손금부인 처분이 적법하다고 보았다. -/
def «99두12069-1» : Facts := { date := 20020125, claimedYear := true, item := some .expense, fixed := some false }

/-- 2001두7657-1 (선고 20021011). 장부 불비로 실제 공사원가를 확인할 수 없어 작업진행률이 분명하지 않고, 기성공사금 정산도 시공자가 공사를 마무리한다는 전제하에 도급자가 일방적으로 수용한 것이어서 기성고가 확인되었다고 할 수 없다. 공사계약 해제 당시 신고분을 초과하는 권리가 실현가능성이 상당히 높은 정도로 성숙·확정되었다고 볼 자료가 없어 법인세 부과처분이 위법하다는 원심을 지지하였다. -/
def «2001두7657-1» : Facts := { date := 20021011, claimedYear := false, item := some .service, fixed := some false, statutory := some false }

/-- 2001두7961-1 (선고 20021108). 금융기관이 수입하는 이자를 실제 수입 사업연도에 귀속시키는 규정은 현금주의에 입각한 것이고, 지연손해금도 약정이자·연체이자와 유사한 성질이므로 실제로 수입한 때가 속하는 사업연도의 익금이다. 판결 확정 연도에 귀속되어야 한다는 피고 주장을 배척한 원심을 지지하였다. -/
def «2001두7961-1» : Facts := { date := 20021108, claimedYear := false, item := some .interest, statutory := some false }

/-- 2002두7227-1 (선고 20031211). 인정이자는 회수불능 여부와 관계없이 먼저 익금에 산입되고, 회수불능을 사유로 하는 대손은 법인이 대손이 발생하였다고 회계처리한 때에 한하여 대손 확정 사업연도의 손금이 된다. 원고가 대손으로 회계처리하지 않았는데도 1998 사업연도에 회수불능이라는 이유만으로 인정이자를 익금산입할 수 없다고 본 원심은 법리오해라며 파기환송하였다(대법원 법리 방향은 처분 적법 -/
def «2002두7227-1» : Facts := { date := 20031211, claimedYear := true, item := some .loss, accounting := some false }

/-- 2002두11479-1 (선고 20040213). 정리회사와 차주들 사이에 회계처리된 것과 같은 이자지급 약정(소외 2 회사는 명시적 약정)이 있었으므로 약정 이자지급일이 속하는 사업연도에 이자수입이 귀속된다. 과세처분 후 차주의 자산 부족으로 이자채권 실현 가능성이 없어졌더라도 회수불능 확정 시 대손 사유일 뿐 귀속시기에 영향이 없다는 원심을 지지하였다. -/
def «2002두11479-1» : Facts := { date := 20040213, claimedYear := false, item := some .interest, fixed := some true, statutory := some true, laterEvent := some true }

/-- 2003두5624-1 (선고 20040722). 구 법인세법 제17조 제3항은 계속 적용한 공정·타당한 기업회계기준·관행을 권리의무확정주의에 우선 적용하도록 하였고, 규정손실금을 잔여 리스기간에 균등 환입한 것은 리스회계처리기준에 따른 것이며 법령상 다른 규정이 없어 원고의 회계처리와 신고가 적법하다는 원심을 지지하였다. 리스계약이 1995. 1. 1. 전에 체결되어 개정 전 규정이 적용된다는 피고의 부 -/
def «2003두5624-1» : Facts := { date := 20040722, claimedYear := false, item := some .other, accounting := some true }

/-- 2003두6870-2 (선고 20040923). 전기오류수정손익을 기업회계기준에 따라 당해 사업연도에 산입하여 귀속연도가 달라지는 경우는 기업회계 우선 적용의 예외이므로 권리의무확정주의에 따른다. 가지급금은 1980 사업연도 정리손실로 손금산입하고 1980~1990 인정이자는 계상한 각 사업연도 익금에 불산입하여야 하며 1998 사업연도 손금이 아니라는 원심을 지지하였다. -/
def «2003두6870-2» : Facts := { date := 20040923, claimedYear := true, item := some .loss, fixed := some false, accounting := some false }

/-- 2003두14802-1 (선고 20041125). 결산일 당시 리스료 채권은 이미 발생하였고, 정리계획인가결정상 원금 일부를 2004~2018년 분할상환받기로 되어 있으며, 정리계획인가로 회수불능 확정된 채권은 대손금으로 처리하도록 되어 있는 점 등에 비추어 정리개시결정과 재정상태 악화만으로 객관적 회수불능이라 할 수 없다. 리스료가 성숙·확정되지 않았다고 본 원심을 권리의무확정주의 및 대손금 법리 오해로 -/
def «2003두14802-1» : Facts := { date := 19980331, claimedYear := false, item := some .rent, fixed := some true }

/-- 2003두278-2 (선고 20041209). 사채인수수수료는 상환기간에 안분하여 손금처리하는 사채할인발행차금 내지 선지급이자이므로 법령에 따른 적법한 상각액을 각 해당 사업연도 손금에 산입하여야 한다. 1990~1992 사업연도는 제척기간 경과로 증액경정할 수 없을 뿐이고 그로 인해 덜 납부하게 되어도 제척기간 제도가 예정한 것이므로, 1993 사업연도 이후 상각액을 손금부인한 처분은 위법하다는 원심 -/
def «2003두278-2» : Facts := { date := 20041209, claimedYear := true, item := some .expense, statutory := some true }

/-- 2004두3328-1 (선고 20050513). 채권 행사에 법률상 제한이 없으면 권리가 확정된 것으로 당해 사업연도 익금이고, 이후 채무자 무자력 등으로 회수가능성이 없게 되어도 대손 사유일 뿐 귀속시기에 영향이 없다. 실제 회수가능액만 익금산입해야 한다는 원고 주장을 배척하고 손해배상채권은 해지일 사업연도, 지연손해금은 해당 기간 사업연도의 익금이라는 원심을 지지하였다. -/
def «2004두3328-1» : Facts := { date := 20050513, claimedYear := false, item := some .loss, fixed := some true, laterEvent := some true }

/-- 2004두3328-5 (선고 20050513). 원고측 회계처리가 업계에 형성된 관행이라는 증거가 없고, 금융리스를 운용리스처럼, 할부매매를 리스회계기준에 따라 처리하며 회수액이 정산위약금에 미달하면 가수금으로 계상하는 등 관련 법규와 회계기준에 반하였으므로 공정·타당한 기업회계기준이나 관행의 계속 적용에 해당하지 않는다는 원심을 지지하였다. -/
def «2004두3328-5» : Facts := { date := 20050513, claimedYear := false, item := some .loss, accounting := some false }

/-- 2003두797-1 (선고 20050526). 원고는 잔대금 정산 및 연 18% 지연이자 약정과 근저당권·지상권 취득으로 소득을 얻었고, 매수인 폐업에도 지상권 행사 등으로 채권최고액 초과 변제 가능성을 배제할 수 없으며, 원고 스스로 미수수익으로 계상해 왔고 경영상 이유로 대손처리하지 않은 사실 등에 비추어 각 사업연도 결산일에 권리확정이 되지 않았다고 보기 어렵다. 근저당 담보 범위 밖 부분은 권리 -/
def «2003두797-1» : Facts := { date := 20050526, claimedYear := false, item := some .interest, fixed := some true }

/-- 2004두5638-1 (선고 20050609). 손해배상채권 익금산입시기에 관한 기업회계기준이나 관행이 있다는 증거가 없으므로 권리의무확정주의에 따르고, 채권 행사에 법률상 제한이 없으면 권리가 확정되며 이후 회수가능성이 없게 되더라도 대손 사유일 뿐이다. 회수가능성이 낮아 회수일 기준으로 익금산입해야 한다는 원고 주장을 배척한 원심을 지지하였고, 소득세법상 기타소득처럼 지급일에 익금산입된다는 주장도 배 -/
def «2004두5638-1» : Facts := { date := 20050609, claimedYear := false, item := some .loss, fixed := some true, accounting := some false, laterEvent := some true }

/-- 2004두8170-2 (선고 20060908). 과세관청은 부외부채의 귀속사업연도를 조사하여 해당 사업연도에 손금 및 익금산입하여야 하므로 1992 사업연도에 모두 지출된 3,533,990,000원을 1993 사업연도에 산입한 것은 부당하다. 다만 손금과 익금에 동액이 산입되어 1993 사업연도 과세표준이 결과적으로 동일하므로 부과처분은 적법하다는 원심을 지지하였다. -/
def «2004두8170-2» : Facts := { date := 19931231, claimedYear := false, item := some .other, fixed := some false }

/-- 2005두50-3 (선고 20060908). 비영업대금의 이익의 귀속사업연도는 약정에 의한 이자지급일인데, 원고는 택지공급계약 체결 시 선납금이자를 택지공급대금으로 대체하여 정산할 수 있을 뿐 매 사업연도별로 이자를 청구할 수 없으므로, 정산일이 속한 사업연도는 별론으로 하고 정산 전인 1997 사업연도의 익금에는 산입할 수 없다. 처분을 정당하다고 본 원심을 파기환송하였다. -/
def «2005두50-3» : Facts := { date := 20060908, claimedYear := false, item := some .interest, fixed := some false, statutory := some false }

/-- 2005두11234-3 (선고 20070628). 부외자산의 익금산입시기는 조사·확인한 사업연도가 아니라 실제 취득한 사업연도인데, 원고가 1998 사업연도에 부외자산을 취득하였다고 볼 증거가 없으므로 1998 사업연도 귀속을 전제로 한 처분은 위법하다는 원심을 지지하였다(rights_fixed=false는 입증 부족에 따른 것). -/
def «2005두11234-3» : Facts := { date := 20070628, claimedYear := false, item := some .other, fixed := some false }

/-- 2005두4755-3 (선고 20071115). 렌탈계약의 실질이 운용리스와 같지 않고 구 리스회계처리기준이 그대로 적용될 수 없으며, 채권의 회수가능성은 원칙적으로 익금산입 고려 대상이 아니므로 손해배상채권과 지연손해금채권은 발생한 사업연도의 익금이라는 원심을 지지하였다. 대응 손금 및 원금 공제 주장은 상고심에서 처음 내세운 것이어서 배척하였다. -/
def «2005두4755-3» : Facts := { date := 20071115, claimedYear := false, item := some .loss, fixed := some true, accounting := some false, laterEvent := some true }

/-- 2006두16496-2 (선고 20081009). 자산의 위탁매매로 인한 익금과 손금의 귀속사업연도는 수탁자가 위탁자산을 매매한 날이 속하는 사업연도이고, 위탁매매인이 1997년도에 회원권을 판매하며 약정에 따라 공제한 판촉비 등은 원고가 부담할 비용으로서 1997 사업연도 손금이라는 원심을 지지하였다. -/
def «2006두16496-2» : Facts := { date := 20081009, claimedYear := true, item := some .expense, statutory := some true }

/-- 2007두1439-2 (선고 20090820). 상품 판매로 인한 익금·손금의 귀속사업연도는 인도일이 속하는 사업연도이고 판매 수익은 판매함으로써 비로소 발생하므로, 선급금 상당 상품을 공급받지 못한 이상 대응 비용인 매입가액도 발생할 여지가 없어 2002 사업연도 손금에 산입할 수 없다는 원심을 지지하였다. -/
def «2007두1439-2» : Facts := { date := 20090820, claimedYear := true, item := some .saleGoods, statutory := some false }

/-- 2007두19683-1 (선고 20091210). 구 법인세법 제42조 제1항은 자산·부채 평가에 따른 미실현 손익을 반영하지 않고 처분·상환 등으로 확정·실현되는 시점에 반영하게 하는 취지이므로, 기업회계기준에 따른 현재가치 평가가 법인세법상 인정되지 않는 이상 상환 시 평가 전 장부가액을 기준으로 소득금액을 계산해야 한다. 미상각잔액 익금산입은 적절하다며 경정청구 거부처분을 위법하다고 본 원심을 파기환 -/
def «2007두19683-1» : Facts := { date := 20091210, claimedYear := false, item := some .other, fixed := some true, accounting := some false }

/-- 2008두12320-2 (선고 20110127). 상품 판매의 익금·손금 귀속사업연도는 인도일이 속하는 사업연도인데, 원고는 계약금을 상품 인도 시 매출로 인식하면서 판매수수료는 계약금 수령 시 먼저 비용으로 계상하여 수익과 비용이 대응되지 않으므로, 매출 미실현분 판매수수료를 선급비용으로 보아 손금불산입한 처분이 적법하다는 원심을 지지하였다. -/
def «2008두12320-2» : Facts := { date := 20110127, claimedYear := true, item := some .expense, statutory := some false }

/-- 2008두2330-1 (선고 20110210). 합병구주가 합병신주로 대체되는 것은 자산의 대체에 불과하여 그 차액은 평가차손일 뿐이고, 의제배당 외에 주식 교체를 손실 실현의 계기로 삼는 명문 규정이 없으므로 1998 사업연도 손금에 산입할 수 없다. 원고의 회계처리도 공정·타당한 기업회계기준이나 관행에 따른 것이 아니라는 원심을 지지하였다. -/
def «2008두2330-1» : Facts := { date := 20110210, claimedYear := true, item := some .loss, fixed := some false, accounting := some false }

/-- 2009두11157-1 (선고 20110929). 구상채권은 수익행위로 취득하는 채권이 아니라 보험금 지출과 동시에 비용 회수를 위해 민법 제441조 등에 따라 취득하는 채권으로 실질적 자산가치 평가가 어렵고, 과거 회수율에 따른 추정액도 추정치에 불과하여 취득 사업연도에 실현가능성이 성숙되었다고 볼 수 없다. 경정청구 거부처분이 적법하다는 원심을 지지하였다. -/
def «2009두11157-1» : Facts := { date := 20110929, claimedYear := true, item := some .other, fixed := some false }

/-- 2010두17847-1 (선고 20130411). 부동산이 상품으로 판매되는 경우 매입가액은 현금 지급이든 매입채무 부담이든 가액이 확정되면 양도금액이 익금으로 귀속되는 사업연도의 손금이고 현실 지출을 요하지 않는다. 미지급 잔금은 매입채무로 부담하는 것이어서 2002 사업연도 손금이므로, 실질 소요 비용이 아니라며 손금불산입을 적법하다고 본 원심을 파기환송하였다. -/
def «2010두17847-1» : Facts := { date := 20130411, claimedYear := true, item := some .realEstate, fixed := some true, statutory := some true }

/-- 2010두17847-2 (선고 20130411). 원고가 소외인에게 별도 13억 원 채무를 부담하지 않는다는 원심 사실인정을 다투는 상고이유는 부적법하다. 공제받은 계약금은 나중에 지급하도록 확정되더라도 그 채무가 확정된 때의 손금으로 볼 수 있을지언정 2002 사업연도 손금은 아니라고 보았다. -/
def «2010두17847-2» : Facts := { date := 20130411, claimedYear := true, item := some .realEstate, fixed := some false }

/-- 2011두1245-2 (선고 20131226). 제3차 매매계약은 용도변경 전 상태로 1,100억 원에 양도하고 용도변경 성사 시 사후정산하기로 한 것이고, 2004. 12. 28. 용도변경이 사실상 불가능한 상황으로 일단락되었으므로 추가 매매대금은 권리 발생이 불확정적이어서 2004 사업연도 익금이 아니라는 원심을 지지하였다. -/
def «2011두1245-2» : Facts := { date := 20131226, claimedYear := false, item := some .realEstate, fixed := some false }

/-- 2011두1245-4 (선고 20131226). 권리가 확정되어 납세의무가 성립하였더라도 후발적 사유로 소득이 실현되지 않는 것으로 확정되면 원칙적으로 법인세를 부과할 수 없고, 사업상 정당한 사유로 대금을 감액한 경우도 이에 포함된다. 감액 합의가 계약 해제 등 불이익을 피하기 위한 것으로 정당한 사유가 있을 여지가 있는데도 심리 없이 사후 약정에 의한 조세회피라며 원고 주장을 배척한 원심을 파기환송하 -/
def «2011두1245-4» : Facts := { date := 20131226, claimedYear := false, item := some .realEstate, fixed := some true, laterEvent := some true }

/-- 2011두18120-2 (선고 20131226). 사업상 정당한 사유로 대금을 감액하면 특별한 사정이 없는 한 감액분을 당초 권리확정 사업연도 소득에 포함할 수 없다. 제1 수수료는 용역 제공 사업연도 중에 감액되었고 정당한 사유도 인정되므로 감액분 익금산입 및 소득금액변동통지가 위법하다는 원심을 지지하여 피고 상고를 기각하였다. -/
def «2011두18120-2» : Facts := { date := 20131226, claimedYear := false, item := some .service, laterEvent := some true }

/-- 2011두18120-3 (선고 20131226). 원심은 사업연도 경과 후의 감액은 정당한 사유 여부와 무관하게 당초 사업연도 처분의 위법사유가 될 수 없다고 보았으나, 대법원은 감액에 사업상 정당한 사유가 있었는지 심리하여 익금산입 가부를 판단하였어야 한다며 심리미진으로 파기환송하였다(정당한 사유 인정 시 위법 방향). -/
def «2011두18120-3» : Facts := { date := 20131226, claimedYear := false, item := some .service, fixed := some true, laterEvent := some true }

/-- 2012두10611-1 (선고 20140313). 권리확정주의상 권리가 확정되어 납세의무가 성립하였더라도 후발적 사유로 소득이 실현되지 않는 것으로 확정되면 원칙적으로 법인세를 부과할 수 없으므로, 법인세에서도 해제권 행사나 부득이한 사유로 인한 계약 해제는 원칙적으로 후발적 경정청구사유이다. 수분양자의 조건 미이행 등으로 인한 분양계약 해제는 후발적 경정청구사유에 해당하여 경정거부처분과 재부과처분이 위법 -/
def «2012두10611-1» : Facts := { date := 20140313, claimedYear := false, item := some .realEstate, fixed := some true, laterEvent := some true }

/-- 2013두21076-1 (선고 20140516). 소외 3 회사와의 매매계약은 통모에 의한 가장행위로 무효이므로 소외 4 회사에 매각한 대금은 원고의 수익이고, 2001. 8. 31. 자산관리자가 그 중 5,867,000,000원을 보유하고 있는 이상 2001년 8월말 사업연도 익금이라는 원심을 지지하였다. -/
def «2013두21076-1» : Facts := { date := 20010831, claimedYear := false, item := some .other, fixed := some true }

/-- 2013두21076-2 (선고 20140516). 가장 매매와 배임적 대리행위·반사회적 법률행위로 상환대금 이전이 무효여서 원고는 사업연도 종료일인 2002. 11. 30. 당시 소외 6 회사에 대한 손해배상채권 또는 부당이득반환채권을 취득하였고 그 권리가 곧바로 성숙·확정되었으므로 채권 회수이익은 2002년 11월말 사업연도 익금이라는 원심을 지지하였다. -/
def «2013두21076-2» : Facts := { date := 20021130, claimedYear := false, item := some .loss, fixed := some true }

/-- 2013두21076-4 (선고 20140516). 매매계약은 가장행위로 무효이고, 2003년 2월말 사업연도에 회수가능권리가 15,920,480,000원으로 확정되었음을 인정할 증거가 없으므로 회수이익은 실제 회수일(2003. 5. 23.)이 속한 2003년 8월말 사업연도 익금이라는 원심을 지지하여 피고 부대상고를 기각하였다. -/
def «2013두21076-4» : Facts := { date := 20030228, claimedYear := false, item := some .other, fixed := some false }

/-- 2013두21076-5 (선고 20140516). 매매계약은 가장행위 또는 반사회적 법률행위로 무효이므로 회수이익은 매수인이 채권을 회수한 2003. 9. 8.이 속한 2003년 11월말 사업연도에 산입하여야 하고 2003년 8월말 사업연도 귀속을 전제로 한 처분은 위법하다는 원심을 지지하였다. -/
def «2013두21076-5» : Facts := { date := 20030831, claimedYear := false, item := some .other, fixed := some false }

theorem «98두1826-1_ok» : calibrated «98두1826-1» = unlawful := by decide
theorem «99두12069-1_ok» : calibrated «99두12069-1» = lawful := by decide
theorem «2001두7657-1_ok» : calibrated «2001두7657-1» = unlawful := by decide
theorem «2001두7961-1_ok» : calibrated «2001두7961-1» = unlawful := by decide
theorem «2002두7227-1_ok» : calibrated «2002두7227-1» = lawful := by decide
theorem «2002두11479-1_ok» : calibrated «2002두11479-1» = lawful := by decide
theorem «2003두5624-1_ok» : calibrated «2003두5624-1» = unlawful := by decide
theorem «2003두6870-2_ok» : calibrated «2003두6870-2» = lawful := by decide
theorem «2003두14802-1_ok» : calibrated «2003두14802-1» = lawful := by decide
theorem «2003두278-2_ok» : calibrated «2003두278-2» = unlawful := by decide
theorem «2004두3328-1_ok» : calibrated «2004두3328-1» = lawful := by decide
theorem «2004두3328-5_ok» : calibrated «2004두3328-5» = lawful := by decide
theorem «2003두797-1_ok» : calibrated «2003두797-1» = lawful := by decide
theorem «2004두5638-1_ok» : calibrated «2004두5638-1» = lawful := by decide
theorem «2004두8170-2_fail» : calibrated «2004두8170-2» ≠ lawful := by decide
theorem «2005두50-3_ok» : calibrated «2005두50-3» = unlawful := by decide
theorem «2005두11234-3_ok» : calibrated «2005두11234-3» = unlawful := by decide
theorem «2005두4755-3_ok» : calibrated «2005두4755-3» = lawful := by decide
theorem «2006두16496-2_ok» : calibrated «2006두16496-2» = unlawful := by decide
theorem «2007두1439-2_ok» : calibrated «2007두1439-2» = lawful := by decide
theorem «2007두19683-1_ok» : calibrated «2007두19683-1» = lawful := by decide
theorem «2008두12320-2_ok» : calibrated «2008두12320-2» = lawful := by decide
theorem «2008두2330-1_ok» : calibrated «2008두2330-1» = lawful := by decide
theorem «2009두11157-1_ok» : calibrated «2009두11157-1» = lawful := by decide
theorem «2010두17847-1_ok» : calibrated «2010두17847-1» = unlawful := by decide
theorem «2010두17847-2_ok» : calibrated «2010두17847-2» = lawful := by decide
theorem «2011두1245-2_ok» : calibrated «2011두1245-2» = unlawful := by decide
theorem «2011두1245-4_fail» : calibrated «2011두1245-4» ≠ undetermined := by decide
theorem «2011두18120-2_fail» : calibrated «2011두18120-2» ≠ unlawful := by decide
theorem «2011두18120-3_fail» : calibrated «2011두18120-3» ≠ undetermined := by decide
theorem «2012두10611-1_fail» : calibrated «2012두10611-1» ≠ unlawful := by decide
theorem «2013두21076-1_ok» : calibrated «2013두21076-1» = lawful := by decide
theorem «2013두21076-2_ok» : calibrated «2013두21076-2» = lawful := by decide
theorem «2013두21076-4_ok» : calibrated «2013두21076-4» = unlawful := by decide
theorem «2013두21076-5_ok» : calibrated «2013두21076-5» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두1826-1_literal» : literal «98두1826-1» = unlawful := by decide
theorem «99두12069-1_literal» : literal «99두12069-1» = lawful := by decide
theorem «2001두7657-1_literal» : literal «2001두7657-1» = unlawful := by decide
theorem «2001두7961-1_literal» : literal «2001두7961-1» = unlawful := by decide
theorem «2002두7227-1_literal_fails» : literal «2002두7227-1» ≠ lawful := by decide
theorem «2002두11479-1_literal» : literal «2002두11479-1» = lawful := by decide
theorem «2003두5624-1_literal_fails» : literal «2003두5624-1» ≠ unlawful := by decide
theorem «2003두6870-2_literal» : literal «2003두6870-2» = lawful := by decide
theorem «2003두14802-1_literal» : literal «2003두14802-1» = lawful := by decide
theorem «2003두278-2_literal» : literal «2003두278-2» = unlawful := by decide
theorem «2004두3328-1_literal» : literal «2004두3328-1» = lawful := by decide
theorem «2004두3328-5_literal» : literal «2004두3328-5» = lawful := by decide
theorem «2003두797-1_literal» : literal «2003두797-1» = lawful := by decide
theorem «2004두5638-1_literal» : literal «2004두5638-1» = lawful := by decide
theorem «2004두8170-2_literal_fails» : literal «2004두8170-2» ≠ lawful := by decide
theorem «2005두50-3_literal» : literal «2005두50-3» = unlawful := by decide
theorem «2005두11234-3_literal» : literal «2005두11234-3» = unlawful := by decide
theorem «2005두4755-3_literal» : literal «2005두4755-3» = lawful := by decide
theorem «2006두16496-2_literal» : literal «2006두16496-2» = unlawful := by decide
theorem «2007두1439-2_literal» : literal «2007두1439-2» = lawful := by decide
theorem «2007두19683-1_literal» : literal «2007두19683-1» = lawful := by decide
theorem «2008두12320-2_literal» : literal «2008두12320-2» = lawful := by decide
theorem «2008두2330-1_literal» : literal «2008두2330-1» = lawful := by decide
theorem «2009두11157-1_literal» : literal «2009두11157-1» = lawful := by decide
theorem «2010두17847-1_literal» : literal «2010두17847-1» = unlawful := by decide
theorem «2010두17847-2_literal» : literal «2010두17847-2» = lawful := by decide
theorem «2011두1245-2_literal» : literal «2011두1245-2» = unlawful := by decide
theorem «2011두1245-4_literal_fails» : literal «2011두1245-4» ≠ undetermined := by decide
theorem «2011두18120-2_literal_fails» : literal «2011두18120-2» ≠ unlawful := by decide
theorem «2011두18120-3_literal_fails» : literal «2011두18120-3» ≠ undetermined := by decide
theorem «2012두10611-1_literal_fails» : literal «2012두10611-1» ≠ unlawful := by decide
theorem «2013두21076-1_literal» : literal «2013두21076-1» = lawful := by decide
theorem «2013두21076-2_literal» : literal «2013두21076-2» = lawful := by decide
theorem «2013두21076-4_literal» : literal «2013두21076-4» = unlawful := by decide
theorem «2013두21076-5_literal» : literal «2013두21076-5» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두1826-1", «98두1826-1», unlawful),
  ("99두12069-1", «99두12069-1», lawful),
  ("2001두7657-1", «2001두7657-1», unlawful),
  ("2001두7961-1", «2001두7961-1», unlawful),
  ("2002두7227-1", «2002두7227-1», lawful),
  ("2002두11479-1", «2002두11479-1», lawful),
  ("2003두5624-1", «2003두5624-1», unlawful),
  ("2003두6870-2", «2003두6870-2», lawful),
  ("2003두14802-1", «2003두14802-1», lawful),
  ("2003두278-2", «2003두278-2», unlawful),
  ("2004두3328-1", «2004두3328-1», lawful),
  ("2004두3328-5", «2004두3328-5», lawful),
  ("2003두797-1", «2003두797-1», lawful),
  ("2004두5638-1", «2004두5638-1», lawful),
  ("2004두8170-2", «2004두8170-2», lawful),
  ("2005두50-3", «2005두50-3», unlawful),
  ("2005두11234-3", «2005두11234-3», unlawful),
  ("2005두4755-3", «2005두4755-3», lawful),
  ("2006두16496-2", «2006두16496-2», unlawful),
  ("2007두1439-2", «2007두1439-2», lawful),
  ("2007두19683-1", «2007두19683-1», lawful),
  ("2008두12320-2", «2008두12320-2», lawful),
  ("2008두2330-1", «2008두2330-1», lawful),
  ("2009두11157-1", «2009두11157-1», lawful),
  ("2010두17847-1", «2010두17847-1», unlawful),
  ("2010두17847-2", «2010두17847-2», lawful),
  ("2011두1245-2", «2011두1245-2», unlawful),
  ("2011두1245-4", «2011두1245-4», undetermined),
  ("2011두18120-2", «2011두18120-2», unlawful),
  ("2011두18120-3", «2011두18120-3», undetermined),
  ("2012두10611-1", «2012두10611-1», unlawful),
  ("2013두21076-1", «2013두21076-1», lawful),
  ("2013두21076-2", «2013두21076-2», lawful),
  ("2013두21076-4", «2013두21076-4», unlawful),
  ("2013두21076-5", «2013두21076-5», unlawful)
]

end VJK.CIT.Timing.Calibration
