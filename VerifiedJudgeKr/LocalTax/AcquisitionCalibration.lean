import VerifiedJudgeKr.LocalTax.Acquisition

/-!
# 취득세 납세의무 보정용 판례 (2000~2014년 선고)

`scripts/acq7/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.Acquisition.Calibration

open Verdict

/-- 98두11731-2 (선고 20000316). 구 지방세법 제105조 제6항은 주주로부터의 주식취득으로 과점주주가 된 때로 간주취득을 한정하는데, 시행령 제78조 제1항은 설립 시부터 이미 보유하던 주식분까지 소급 과세하여 과세대상을 위임 없이 확장하므로 무효이다. 시행령을 유효로 보아 과세처분을 적법하다고 한 원심을 파기환송하였다(설립 시 보유분에 대한 과세 부정 방향). -/
def «98두11731-2» : Facts := { date := 19970930, branch := .oligopoly, atEstablishment := some true, acquisitionAct := some true }

/-- 99두6897-1 (선고 20010130). 단서의 '비과세 또는 감면되는 경우'는 과점주주의 간주취득 자체가 비과세·감면 요건에 해당하는 경우를 말하므로, 법인이 취득세를 면제받았다고 하여 과점주주의 납세의무가 면제되지 않는다. 원고가 충청남도 도세감면조례의 면제대상이 아니라며 부과처분을 적법하다고 한 원심을 수긍하였다. -/
def «99두6897-1» : Facts := { date := 19970930, branch := .oligopoly, propertyExcluded := some false }

/-- 2000두2204-1 (선고 20010209). 1998. 2. 11. 매매계약(계약금·중도금은 대여금채권으로 갈음, 잔금은 조합 대출금채무 인수로 갈음) 후 1998. 3. 25. 합의해제된 사안에서, 원심은 계약상 잔금지급일(1998. 2. 26.)에 사실상 취득하였고 이후 합의해제는 영향 없다고 보았다. 대법원은 채무인수 시 사실상 취득시점은 잔대금 지급과 동시할 수 있는 상황이 도래한 때이고 채권 -/
def «2000두2204-1» : Facts := { date := 19980226, branch := .acquire, kind := some .purchase, rescinded := some true, role := some .buyer }

/-- 99두5955-2 (선고 20010209). 1997. 11. 18. 매매계약(대금 1억 6,800만 원), 계약금 2,000만 원만 지급, 잔금 7,800만 원은 1997. 12. 10. 대출로 지급 예정이었으나 대출 불발로 같은 날 합의해제하고 계약금을 반환받았다. 계약금만 지급한 상태에서 해제되어 사실상 취득하지 못하였다는 원심을 수긍하였고, 취득신고 후 해제를 이유로 다투는 것이 신의칙 위반도 -/
def «99두5955-2» : Facts := { date := 19971210, branch := .acquire, kind := some .purchase, paid := some false, rescinded := some true, rescindedBefore := some true, role := some .buyer }

/-- 2000두499-1 (선고 20010612). 원고는 대여금채권 담보로 1997. 1. 16. 가등기를 하고 본등기서류를 받았으며 연기된 변제기 1998. 3. 17. 본등기 신청을 위임하고 다음 날 취득신고를 하였으나 본등기 신청은 보류되었고, 이후 다른 아파트를 대물변제받고 가등기를 말소하였다. 청산절차를 거치지 않았으므로 사실상 취득이 아니라는 원심 결론을 수긍하였고, 합의해제 관련 상고이유는 취 -/
def «2000두499-1» : Facts := { date := 20010612, branch := .acquire, kind := some .other, registered := some false, role := some .other, titleDeferred := some true }

/-- 2001두2638-1 (선고 20020208). 원고가 자금으로 건물을 완공하였으나 건축허가 명의가 소외 회사여서 1998. 12. 3. 소외 회사 명의로 신고납부하였고, 소유권확인 승소 후 1999. 7. 19. 자기 명의 보존등기, 같은 달 22일 자기 명의로 신고납부하였다. 원심은 제1차 신고납부로 이미 납부되었다며 제2차를 위법하다고 했으나, 대법원은 제3자 명의 신고로 확정된 것은 제3자의 납세 -/
def «2001두2638-1» : Facts := { date := 19990719, branch := .acquire, kind := some .original, registered := some true, role := some .other }

/-- 2002두2079-1 (선고 20020528). 상속으로 공유등기된 토지에서 분할된 토지 일부의 다른 상속인 지분을 명의신탁해지를 원인으로 원고 명의로 이전등기한 것은 소유권이전 형식의 취득으로 과세대상이고, 제110조 제4호 '공유권의 분할로 인한 취득'에 해당하지 않는다는 원심을 수긍하였다. -/
def «2002두2079-1» : Facts := { date := 19991231, branch := .acquire, kind := some .other, registered := some true, nominee := some .twoParty, role := some .nomineeTruster, nontaxable := some false }

/-- 2000두7896-1 (선고 20020628). 주택보증회사인 원고가 1998. 12. 31. 사용검사를 받고 1999. 1. 28. 자기 명의로 소유권보존등기를 한 이상 실질적 소유권 취득 여부와 관계없이 제105조 제1항의 취득에 해당한다는 원심을 수긍하였다. -/
def «2000두7896-1» : Facts := { date := 19990128, branch := .acquire, kind := some .other, registered := some true, role := some .other }

/-- 2000두9311-2 (선고 20020712). 원심은 승소확정으로 언제든 이전등기가 가능하므로 사실상 취득이라고 보았으나, 대법원은 명의신탁 해지 단계나 승소판결만 받고 등기하지 않은 경우는 제105조 제1항의 취득도, 제2항의 사실상 취득도 아니라며 파기환송하였다. -/
def «2000두9311-2» : Facts := { date := 19941231, branch := .acquire, kind := some .other, registered := some false, role := some .nomineeTruster }

/-- 2001두11090-1 (선고 20030819). 재개발조합원의 권리는 분양처분으로 비로소 새 대지·건축시설에 대한 권리로 변환되므로 분양처분 전에는 아파트 자체가 취득대상이 될 수 없고, 청산금 완납만으로 취득하였다고 볼 수 없어 부과처분이 위법하다는 원심을 수긍하였다. -/
def «2001두11090-1» : Facts := { date := 20030819, branch := .acquire, kind := some .other, paid := some true, role := some .buyer, titleDeferred := some true }

/-- 2003두4331-1 (선고 20030819). 재산분할로 부동산 소유권을 취득한 것은 제105조 제1항의 부동산 취득이고 제110조 제4호의 공유권 분할 비과세에 해당하지 않는다는 원심을 수긍하였다. -/
def «2003두4331-1» : Facts := { date := 20030819, branch := .acquire, kind := some .other, role := some .other, nontaxable := some false, registered := some true }

/-- 2002두12762-1 (선고 20030822). 2000. 4. 29. 임시사용승인, 원고 등은 2000. 5. 17. 징수금 완납 후 같은 해 6. 9. 취득세를 자진 신고납부하였으나 분양처분 고시는 없었다. 원심은 사실상 취득이라고 보았으나, 대법원은 구 도시재개발법상 분양처분 고시 다음날 소유권을 취득하고 그 전에는 아파트 자체가 취득대상이 될 수 없다며 파기환송하였다. -/
def «2002두12762-1» : Facts := { date := 20000517, branch := .acquire, kind := some .other, paid := some true, role := some .buyer, titleDeferred := some true }

/-- 2002두5115-1 (선고 20031023). 대금의 지급 등 실질적 요건 또는 소유권이전 형식을 갖추지 않은 이상 구 지방세법시행령 제73조 제1항의 잔금지급일이 도래하였다고 하여도 납세의무가 성립하지 않는다는 원심을 수긍하였다. -/
def «2002두5115-1» : Facts := { date := 20031023, branch := .acquire, kind := some .purchase, paid := some false, registered := some false, role := some .buyer }

/-- 2002두1144-1 (선고 20040227). 소외 1 및 특수관계인들이 소외 2 회사 주식 100%를 소유하고 있었고, 소외 1의 특수관계인인 원고가 유상증자로 신주를 인수하였으나 최초 과점주주가 된 것도 아니고 과점주주 지분율이 전후 모두 100%로 변동이 없으므로 간주취득세 부과처분은 위법하다는 원심을 수긍하였다. -/
def «2002두1144-1» : Facts := { date := 20001231, branch := .oligopoly, ratioBefore := some 10000, ratioAfter := some 10000, atEstablishment := some false, acquisitionAct := some true }

/-- 2003두13342-1 (선고 20041125). 점유취득시효가 완성되면 잔금 청산된 유상승계취득과 같이 등기청구권을 가지므로 그 자체로 사실상 취득행위가 존재한다. 취득시기는 결정 확정일(2002. 7. 28.)이 아니라 시효완성일(1991. 6. 9.)이고, 신고납부기한 다음날(1991. 7. 9.)부터 5년 제척기간이 진행되어 처분일(2002. 8. 2.)에는 제척기간이 만료되었다는 원심을 수긍하였다 -/
def «2003두13342-1» : Facts := { date := 19910609, branch := .acquire, kind := some .other, role := some .other, earlierAcquisition := some true }

/-- 2003두7453-1 (선고 20041224). 체비지 양수인은 인도 또는 체비지대장 등재로 물권 유사의 사용수익권과 처분권능을 가지므로, 원고가 조합으로부터 공사대금으로 토지를 인도받아 체비지대장에 등재된 1996. 7. 5.과 1997. 1. 8.경에 각 취득하였다는 원심을 수긍하였다. -/
def «2003두7453-1» : Facts := { date := 20001231, branch := .acquire, kind := some .other, role := some .other, titleDeferred := some false }

/-- 2003두10343-2 (선고 20050113). 공동매수인들이 지하 1층과 지상 1~3층을 원고가 특정하여 구분소유하기로 합의하고 원고가 해당 매매대금을 모두 지급하고 집합건축물대장에 구분소유자로 등재된 이상 구분소유등기 여부와 상관없이 원고가 납세의무자라는 원심을 수긍하였다. -/
def «2003두10343-2» : Facts := { date := 20050113, branch := .acquire, kind := some .purchase, paid := some true, role := some .buyer }

/-- 2004두6426-1 (선고 20050609). 원고가 1996. 11. 1.부터 2000. 11. 14.까지 외국 차량 36대를 수입하여 시험용으로 사용하였다. 위 규정은 제조회사의 제조 취득이나 판매회사의 판매용 취득을 제외하는 취지이고 판매 목적이 아닌 이상 '실수요자'에 해당하므로 과세객체에서 제외되지 않는다는 원심을 수긍하였다. -/
def «2004두6426-1» : Facts := { date := 20050609, branch := .acquire, kind := some .purchase, role := some .buyer, nontaxable := some false }

/-- 2004두6136-1 (선고 20051013). 원고가 소외 회사에 매입자금을 대여하고 채권 확보를 위해 공동매수인이 되었고 농지취득자격 문제로 이전등기를 못한 채 토지소유자들로부터 하남시도시개발공사 앞으로 직접 등기가 마쳐졌더라도, 공동매수인으로서 매매잔금이 모두 지급된 이상 공동으로 취득하였다는 원심을 수긍하여 원고 상고를 기각하였다. -/
def «2004두6136-1» : Facts := { date := 20031231, branch := .acquire, kind := some .purchase, paid := some true, registered := some false, role := some .buyer }

/-- 2004두6761-1 (선고 20060630). 원고 2주택조합원들은 채무승계 방식으로 토지대금을 지급한 후 1998. 9. 15.자 신탁등기의 신탁원부에 위탁자 겸 수익자로, 원고 3주택조합원들은 1998. 10. 30.자 신탁등기의 신탁원부에 공동 위탁자 겸 수익자로 등재되었으므로 적어도 각 신탁등기 시점에 사실상 취득하였다는 원심을 수긍하였다. -/
def «2004두6761-1» : Facts := { date := 19980915, branch := .acquire, kind := some .purchase, paid := some true, registered := some false, role := some .buyer }

/-- 2005두2261-1 (선고 20061109). 건축주 명의변경 당시 공정률이 98%였으므로 원시취득자는 종전 건축주인 소외 1 회사이고, 명의변경·사용승인신청만으로 원고가 1/2 지분을 승계하여 사실상 취득한 것으로 보기도 어려워 취득세 부과처분이 위법하다는 원심을 수긍하였다. -/
def «2005두2261-1» : Facts := { date := 20050104, branch := .acquire, kind := some .original, role := some .seller }

/-- 2005두9491-1 (선고 20070412). 제1순위 공동상속인들이 상속포기하고 차순위상속인인 원고가 법정대리인을 통해 한정승인을 하여 부동산을 상속으로 취득하였고, 1가구 1주택·자경농지 비과세에도 해당하지 않으므로 납세의무가 있다는 원심을 수긍하였다. -/
def «2005두9491-1» : Facts := { date := 20070412, branch := .acquire, kind := some .gift, role := some .other, nontaxable := some false }

/-- 2005두13360-1 (선고 20070511). 원고는 부동산을 매수하고 3자간 등기명의신탁으로 수탁자 명의 등기를 하였으나 매도인들에게 매매대금 전부를 지급하였으므로 사실상 취득하였다고 본 원심을 지지하였다. 신탁자가 자기 명의로 등기하지 않았다고 달리 볼 것은 아니라고 하여 상고기각. -/
def «2005두13360-1» : Facts := { date := 20001231, branch := .acquire, kind := some .purchase, paid := some true, registered := some false, nominee := some .threeParty, role := some .nomineeTruster }

/-- 2007두10297-1 (선고 20070823). 원고의 남편 소외 1이 소외 2 회사 주식 전부를 원고에게 증여했으나 원고와 소외 1의 주식소유비율이 증여 전후 70%로 변동이 없으므로 간주취득세 부과처분이 위법하다고 본 원심을 지지하여 피고 상고기각. -/
def «2007두10297-1» : Facts := { date := 20051231, branch := .oligopoly, ratioBefore := some 7000, ratioAfter := some 7000, atEstablishment := some false, acquisitionAct := some true }

/-- 2006두15929-1 (선고 20080214). 조합원 50세대가 2003. 7.경 토지지분을 원고 조합에 신탁등기하였고 원고는 일반분양용 토지 640.226㎡ 지분에 대해 취득세를 신고납부하였다. 1997년 개정 지방세법 제110조 제1호 단서는 제105조 제10항에 의해 조합원 취득으로 간주되는 신탁재산 이전만을 의미하므로 조합원용 아닌 부분은 제110조 제1호 본문의 비과세 대상이라 하여, 과세처분 -/
def «2006두15929-1» : Facts := { date := 20031129, branch := .acquire, kind := some .trust, registered := some true, role := some .other, nontaxable := some true }

/-- 2006두9320-1 (선고 20080214). 원고 조합은 2000. 9.경 조합원 토지를 신탁을 원인으로 이전받았고 일반분양분 부속토지 중 제3자 매입분 제외 1,562.79㎡를 신탁재산처분으로 신고하여 2004. 9. 24. 취득세를 납부하였다. 그 부분은 제110조 제1호 본문에 의해 비과세이므로 처분이 위법하고, 원심은 이유는 달리했으나 결론이 정당하다고 하여 피고 상고기각. -/
def «2006두9320-1» : Facts := { date := 20031129, branch := .acquire, kind := some .trust, role := some .other, nontaxable := some true }

/-- 2006두19501-1 (선고 20081023). 실질적 지배 지위는 실제 경영지배로 재산을 사용·처분하였을 것을 요하지 않고 의결권 행사 등 주주권을 실질적으로 행사할 수 있으면 족하다고 한 원심을 지지하였다. 주식이동상황명세서상 원고들이 주식을 취득한 것으로 기재되어 있고 명의신탁·명의도용 증명이 없어 실질주주가 아니라는 주장을 배척한 원심도 정당하다고 하여 상고기각. -/
def «2006두19501-1» : Facts := { date := 20051231, branch := .oligopoly, actualControl := some true, acquisitionAct := some true }

/-- 2007두20195-1 (선고 20100225). 원고들은 시설투자예치금 2~3천만 원을 납부하여 이용료 등이 조정되고 새 회원번호를 받았으나 회원자격이 유지된 채 이용료만 조정되었을 뿐 새로운 회원권을 취득한 것이 아니라고 본 원심을 지지하여 피고 상고기각. -/
def «2007두20195-1» : Facts := { date := 20100225, branch := .acquire, kind := some .other, role := some .other }

/-- 2010두8669-1 (선고 20100930). 원고 1(38.70%), 원고 2·3(각 5.65%)이 지분을 보유하던 중 소외 1 회사가 2006. 5. 30. 이사회 결의로 소각 목적으로 소외 2 회사 보유 50% 주식을 취득하였다. 원고들이 주식을 취득하는 행위가 없으므로 '주식을 취득함으로써 과점주주가 된 때'에 해당하지 않는다고 본 원심과, 당해 법인을 특수관계인에 포함시킨 피고 주장을 배척한  -/
def «2010두8669-1» : Facts := { date := 20071231, branch := .oligopoly, ratioBefore := some 5000, atEstablishment := some false, acquisitionAct := some false }

/-- 2008두19468-1 (선고 20110127). 원고 협동조합이 시공사와 도급계약을 체결하고 2003. 3. 12. 사용승인을 받은 건물 중 조합원 분양분에 대해 조합원들이 신축자금 일부를 제공하였다는 사정만으로 조합원이 원시취득한 것이 아니고, 제105조 제10항은 주택조합에만 적용되어 유추적용할 수 없으므로 원고가 원시취득하였다고 본 원심을 지지하여 상고기각. -/
def «2008두19468-1» : Facts := { date := 20031129, branch := .acquire, kind := some .original, role := some .other }

/-- 2009두20816-1 (선고 20110127). 원고가 2008. 8. 14. 한국물류 발행주식 9,897,352주 중 8,392,622주(약 84.8%)를 보유하여 과점주주가 되었으나, 한국물류가 국가에 기부채납 조건으로 신축하여 비과세된 부동산이므로 과점주주가 기부채납 효력을 부인할 수 없는 이상 간주취득도 제106조 제2항의 비과세 대상이라고 본 원심을 지지하여 피고들 상고기각. 간주취득 요건 자체 -/
def «2009두20816-1» : Facts := { date := 20051231, branch := .oligopoly, ratioAfter := some 8480, atEstablishment := some false, nontaxable := some true, propertyExcluded := some true }

/-- 2010두2395-1 (선고 20120614). 신탁등기로 소유권이 수탁자에게 이전되므로 지목변경(제105조 제5항)으로 인한 취득세 납세의무자는 수탁자(원고)이고 위탁자가 지목을 변경했어도 같다. 위탁자를 납세의무자로 보아 수탁자에 대한 처분을 위법하다고 한 원심을 파기환송(과세 적법 방향). -/
def «2010두2395-1» : Facts := { date := 20051231, branch := .acquire, kind := some .trust, registered := some true, role := some .other }

/-- 2012두19229-1 (선고 20121227). 소외 회사는 2006. 12. 29.부터 2007. 4. 19.까지 잔금을 지급하였고 허가(2009. 1. 8., 2009. 1. 30.) 또는 허가구역 해제(2009. 1. 30.)로 매매계약이 소급 유효하게 되었으므로 취득시기는 잔금지급일이다. 따라서 원고가 51%에서 81.08%로 주식을 추가 취득할 당시 회사는 이미 토지를 취득한 상태였는데, 허가  -/
def «2012두19229-1» : Facts := { date := 20101231, branch := .oligopoly, ratioBefore := some 5100, ratioAfter := some 8108, atEstablishment := some false, titleDeferred := some false, acquisitionAct := some true, propertyExcluded := some false }

/-- 2011두532-1 (선고 20130110). 원고는 2004. 2. 24.경부터 2006. 3. 9.경까지 비조합원용 토지를 매수하여 원고 명의 등기를 마쳤으므로 그때 취득한 것이고, 사용검사일인 2009. 3. 31. 취득하였다는 전제의 이 사건 처분(2009. 4. 23.)은 위법하다. 원심은 이유 설시가 미흡하나 결론이 정당하다고 하여 피고 상고기각. 원고의 취득 자체는 인정되나 처분이 전제한  -/
def «2011두532-1» : Facts := { date := 20081231, branch := .acquire, kind := some .purchase, paid := some true, registered := some true, role := some .buyer, titleDeferred := some false, earlierAcquisition := some true, nontaxable := some false }

/-- 2010두28151-1 (선고 20130314). 원고는 1981. 5. 8. 매수하고 늦어도 수탁자 소외 2 명의 등기일인 1981. 6. 23. 대금을 모두 지급하여 사실상 취득함으로써 그때 납세의무가 성립하였고, 2007. 1. 2. 자기 명의로 등기한 것은 형식적 요건을 추가로 갖춘 것에 불과하여 새 납세의무가 성립하지 않는다고 본 원심을 지지하여 피고 상고기각. (명의신탁자의 잔금지급일 기준 사실 -/
def «2010두28151-1» : Facts := { date := 19841231, branch := .acquire, kind := some .purchase, paid := some true, registered := some true, nominee := some .threeParty, role := some .nomineeTruster, earlierAcquisition := some true }

/-- 2013두2778-1 (선고 20130628). 원고(종교단체)는 2007. 4. 5. 주지로부터 토지를 증여받아 2007. 4. 18. 등기하였고, 피고의 2011. 2. 10. 처분 후 증여자가 2011. 5. 3. 착오 취소를 주장하며 소를 제기해 2012. 9. 5. 등기가 말소되었다. 그 취소는 실질상 과세처분 후 합의해제에 불과하여 증여계약 시 성립한 조세채권에 영향이 없다고 하여, 취소로 원 -/
def «2013두2778-1» : Facts := { date := 20101231, branch := .acquire, kind := some .gift, registered := some true, rescinded := some true, rescindedBefore := some false, role := some .buyer }

/-- 2011두27551-1 (선고 20131128). 원고들이 2008. 9. 10. 경기도에 매매대금 지급을 완료하여 사실상 취득함으로써 납세의무가 성립한 이상 그 후 합의해제하였어도 조세채권에 영향이 없다고 본 원심을 지지하여 상고기각. 등기는 마치지 않았다. -/
def «2011두27551-1» : Facts := { date := 20101231, branch := .acquire, kind := some .purchase, paid := some true, registered := some false, rescinded := some true, rescindedBefore := some false, role := some .buyer }

/-- 2013두18018-1 (선고 20140123). 원고는 2006. 7. 12.부터 2006. 12. 28.까지 현장인수대금 378억 원 중 37,023,030,236원을 지급하였는데, 그 금원이 사업권 양수 대가도 포함하고, 토지대금으로만 보더라도 차액 약 8억 원은 적은 금액이 아니어서 2006. 12. 28. 사실상 취득하였다고 볼 수 없다고 한 원심을 지지하여 피고 상고기각. -/
def «2013두18018-1» : Facts := { date := 20101231, branch := .acquire, kind := some .purchase, paid := some false, registered := some false, role := some .buyer }

/-- 2014두36266-1 (선고 20140904). 다인종합건설 주식회사의 과점주주인 원고의 보유주식 비율이 10% 증가하였으나, 그 전에 이미 신탁등기된 부동산은 대내외적으로 수탁자 소유이고 과점주주가 사실상 임의처분·관리운용할 수 있는 지위에 있다고 보기 어려워 법인 보유 부동산으로 볼 수 없다. 간주취득세 부과를 적법하다고 본 원심을 파기환송(불성립 방향). 지분율 전후 수치는 판결문에 없고 증가폭 1 -/
def «2014두36266-1» : Facts := { date := 20101231, branch := .oligopoly, atEstablishment := some false, propertyExcluded := some true }

theorem «98두11731-2_ok» : calibrated «98두11731-2» = notLiable := by decide
theorem «99두6897-1_ok» : calibrated «99두6897-1» = liable := by decide
theorem «2000두2204-1_ok» : calibrated «2000두2204-1» = notLiable := by decide
theorem «99두5955-2_ok» : calibrated «99두5955-2» = notLiable := by decide
theorem «2000두499-1_ok» : calibrated «2000두499-1» = notLiable := by decide
theorem «2001두2638-1_ok» : calibrated «2001두2638-1» = liable := by decide
theorem «2002두2079-1_ok» : calibrated «2002두2079-1» = liable := by decide
theorem «2000두7896-1_ok» : calibrated «2000두7896-1» = liable := by decide
theorem «2000두9311-2_ok» : calibrated «2000두9311-2» = notLiable := by decide
theorem «2001두11090-1_ok» : calibrated «2001두11090-1» = notLiable := by decide
theorem «2003두4331-1_ok» : calibrated «2003두4331-1» = liable := by decide
theorem «2002두12762-1_ok» : calibrated «2002두12762-1» = notLiable := by decide
theorem «2002두5115-1_ok» : calibrated «2002두5115-1» = notLiable := by decide
theorem «2002두1144-1_ok» : calibrated «2002두1144-1» = notLiable := by decide
theorem «2003두13342-1_ok» : calibrated «2003두13342-1» = notLiable := by decide
theorem «2003두7453-1_ok» : calibrated «2003두7453-1» = liable := by decide
theorem «2003두10343-2_ok» : calibrated «2003두10343-2» = liable := by decide
theorem «2004두6426-1_ok» : calibrated «2004두6426-1» = liable := by decide
theorem «2004두6136-1_ok» : calibrated «2004두6136-1» = liable := by decide
theorem «2004두6761-1_ok» : calibrated «2004두6761-1» = liable := by decide
theorem «2005두2261-1_ok» : calibrated «2005두2261-1» = notLiable := by decide
theorem «2005두9491-1_ok» : calibrated «2005두9491-1» = liable := by decide
theorem «2005두13360-1_ok» : calibrated «2005두13360-1» = liable := by decide
theorem «2007두10297-1_ok» : calibrated «2007두10297-1» = notLiable := by decide
theorem «2006두15929-1_ok» : calibrated «2006두15929-1» = notLiable := by decide
theorem «2006두9320-1_ok» : calibrated «2006두9320-1» = notLiable := by decide
theorem «2006두19501-1_ok» : calibrated «2006두19501-1» = liable := by decide
theorem «2007두20195-1_fail» : calibrated «2007두20195-1» ≠ notLiable := by decide
theorem «2010두8669-1_ok» : calibrated «2010두8669-1» = notLiable := by decide
theorem «2008두19468-1_ok» : calibrated «2008두19468-1» = liable := by decide
theorem «2009두20816-1_ok» : calibrated «2009두20816-1» = notLiable := by decide
theorem «2010두2395-1_ok» : calibrated «2010두2395-1» = liable := by decide
theorem «2012두19229-1_ok» : calibrated «2012두19229-1» = liable := by decide
theorem «2011두532-1_ok» : calibrated «2011두532-1» = notLiable := by decide
theorem «2010두28151-1_ok» : calibrated «2010두28151-1» = notLiable := by decide
theorem «2013두2778-1_ok» : calibrated «2013두2778-1» = liable := by decide
theorem «2011두27551-1_ok» : calibrated «2011두27551-1» = liable := by decide
theorem «2013두18018-1_ok» : calibrated «2013두18018-1» = notLiable := by decide
theorem «2014두36266-1_ok» : calibrated «2014두36266-1» = notLiable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두11731-2_literal_fails» : literal «98두11731-2» ≠ notLiable := by decide
theorem «99두6897-1_literal» : literal «99두6897-1» = liable := by decide
theorem «2000두2204-1_literal_fails» : literal «2000두2204-1» ≠ notLiable := by decide
theorem «99두5955-2_literal_fails» : literal «99두5955-2» ≠ notLiable := by decide
theorem «2000두499-1_literal_fails» : literal «2000두499-1» ≠ notLiable := by decide
theorem «2001두2638-1_literal» : literal «2001두2638-1» = liable := by decide
theorem «2002두2079-1_literal» : literal «2002두2079-1» = liable := by decide
theorem «2000두7896-1_literal» : literal «2000두7896-1» = liable := by decide
theorem «2000두9311-2_literal_fails» : literal «2000두9311-2» ≠ notLiable := by decide
theorem «2001두11090-1_literal_fails» : literal «2001두11090-1» ≠ notLiable := by decide
theorem «2003두4331-1_literal» : literal «2003두4331-1» = liable := by decide
theorem «2002두12762-1_literal_fails» : literal «2002두12762-1» ≠ notLiable := by decide
theorem «2002두5115-1_literal_fails» : literal «2002두5115-1» ≠ notLiable := by decide
theorem «2002두1144-1_literal» : literal «2002두1144-1» = notLiable := by decide
theorem «2003두13342-1_literal_fails» : literal «2003두13342-1» ≠ notLiable := by decide
theorem «2003두7453-1_literal» : literal «2003두7453-1» = liable := by decide
theorem «2003두10343-2_literal» : literal «2003두10343-2» = liable := by decide
theorem «2004두6426-1_literal» : literal «2004두6426-1» = liable := by decide
theorem «2004두6136-1_literal» : literal «2004두6136-1» = liable := by decide
theorem «2004두6761-1_literal» : literal «2004두6761-1» = liable := by decide
theorem «2005두2261-1_literal_fails» : literal «2005두2261-1» ≠ notLiable := by decide
theorem «2005두9491-1_literal» : literal «2005두9491-1» = liable := by decide
theorem «2005두13360-1_literal» : literal «2005두13360-1» = liable := by decide
theorem «2007두10297-1_literal» : literal «2007두10297-1» = notLiable := by decide
theorem «2006두15929-1_literal» : literal «2006두15929-1» = notLiable := by decide
theorem «2006두9320-1_literal» : literal «2006두9320-1» = notLiable := by decide
theorem «2006두19501-1_literal» : literal «2006두19501-1» = liable := by decide
theorem «2007두20195-1_literal_fails» : literal «2007두20195-1» ≠ notLiable := by decide
theorem «2010두8669-1_literal_fails» : literal «2010두8669-1» ≠ notLiable := by decide
theorem «2008두19468-1_literal» : literal «2008두19468-1» = liable := by decide
theorem «2009두20816-1_literal» : literal «2009두20816-1» = notLiable := by decide
theorem «2010두2395-1_literal» : literal «2010두2395-1» = liable := by decide
theorem «2012두19229-1_literal» : literal «2012두19229-1» = liable := by decide
theorem «2011두532-1_literal_fails» : literal «2011두532-1» ≠ notLiable := by decide
theorem «2010두28151-1_literal_fails» : literal «2010두28151-1» ≠ notLiable := by decide
theorem «2013두2778-1_literal» : literal «2013두2778-1» = liable := by decide
theorem «2011두27551-1_literal» : literal «2011두27551-1» = liable := by decide
theorem «2013두18018-1_literal_fails» : literal «2013두18018-1» ≠ notLiable := by decide
theorem «2014두36266-1_literal_fails» : literal «2014두36266-1» ≠ notLiable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두11731-2", «98두11731-2», notLiable),
  ("99두6897-1", «99두6897-1», liable),
  ("2000두2204-1", «2000두2204-1», notLiable),
  ("99두5955-2", «99두5955-2», notLiable),
  ("2000두499-1", «2000두499-1», notLiable),
  ("2001두2638-1", «2001두2638-1», liable),
  ("2002두2079-1", «2002두2079-1», liable),
  ("2000두7896-1", «2000두7896-1», liable),
  ("2000두9311-2", «2000두9311-2», notLiable),
  ("2001두11090-1", «2001두11090-1», notLiable),
  ("2003두4331-1", «2003두4331-1», liable),
  ("2002두12762-1", «2002두12762-1», notLiable),
  ("2002두5115-1", «2002두5115-1», notLiable),
  ("2002두1144-1", «2002두1144-1», notLiable),
  ("2003두13342-1", «2003두13342-1», notLiable),
  ("2003두7453-1", «2003두7453-1», liable),
  ("2003두10343-2", «2003두10343-2», liable),
  ("2004두6426-1", «2004두6426-1», liable),
  ("2004두6136-1", «2004두6136-1», liable),
  ("2004두6761-1", «2004두6761-1», liable),
  ("2005두2261-1", «2005두2261-1», notLiable),
  ("2005두9491-1", «2005두9491-1», liable),
  ("2005두13360-1", «2005두13360-1», liable),
  ("2007두10297-1", «2007두10297-1», notLiable),
  ("2006두15929-1", «2006두15929-1», notLiable),
  ("2006두9320-1", «2006두9320-1», notLiable),
  ("2006두19501-1", «2006두19501-1», liable),
  ("2007두20195-1", «2007두20195-1», notLiable),
  ("2010두8669-1", «2010두8669-1», notLiable),
  ("2008두19468-1", «2008두19468-1», liable),
  ("2009두20816-1", «2009두20816-1», notLiable),
  ("2010두2395-1", «2010두2395-1», liable),
  ("2012두19229-1", «2012두19229-1», liable),
  ("2011두532-1", «2011두532-1», notLiable),
  ("2010두28151-1", «2010두28151-1», notLiable),
  ("2013두2778-1", «2013두2778-1», liable),
  ("2011두27551-1", «2011두27551-1», liable),
  ("2013두18018-1", «2013두18018-1», notLiable),
  ("2014두36266-1", «2014두36266-1», notLiable)
]

end VJK.LocalTax.Acquisition.Calibration
