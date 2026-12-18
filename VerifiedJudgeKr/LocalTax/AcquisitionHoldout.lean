import VerifiedJudgeKr.LocalTax.Acquisition

/-!
# 취득세 납세의무 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/acq7/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.Acquisition.Holdout

open Verdict

/-- 64누84-1 (선고 19641124). 원고는 무권리자(소외 2)로부터 위조서류로 매수하여 등기를 마쳤으나 실체법상 소유권을 취득하지 못하였다. 등기부상 명의만 있을 뿐인 원인무효 등기명의자는 취득세 납세의무자가 아니라는 원심 판단을 지지하고 피고의 상고를 기각하였다. -/
def «64누84-1» : Facts := { date := 19630810, branch := .acquire, kind := some .purchase, paid := some true, registered := some true, rescinded := some false, role := some .buyer }

/-- 75누233-1 (선고 19770524). 원고는 제105조 제6항이 비로소 과점주주가 된 경우만 규율한다고 주장하였으나, 대법원은 문리상 그렇게 볼 수 없고 제2차 납세의무와의 균형상 추가취득분에도 과세할 수 있다고 보아 원심 판단을 지지하였다. 시행령 제78조 제2항도 무효가 아니라고 하였다. -/
def «75누233-1» : Facts := { date := 19770524, branch := .oligopoly, acquisitionAct := some true }

/-- 78누204-1 (선고 19780926). 원심은 납기개시 전 과세객체 소멸을 이유로 도세조례에 따라 부과처분을 취소해야 한다고 보았다. 대법원은 취득세는 취득행위를 과세객체로 하는 행위세로서 취득으로 조세채권이 성립하고 이후 물건 소멸은 영향이 없다고 하여 원심을 파기환송하였다(과세 적법 방향). -/
def «78누204-1» : Facts := { date := 19751227, branch := .acquire, kind := some .original }

/-- 75누253-1 (선고 19790227). 제105조 제6항, 제111조 제4항은 최초 취득과 추가 취득을 모두 과세요건으로 규정한 취지이고 시행령 제78조 제2항은 이를 명백히 한 것에 불과하다는 원심 판단을 정당하다고 하였다(75누233 참조). -/
def «75누253-1» : Facts := { date := 19790227, branch := .oligopoly, acquisitionAct := some true }

/-- 78누288-1 (선고 19790515). 원심은 설립 당시부터 과점주주였고 부동산은 그 후 취득된 것이라며 처분을 위법하다고 보았다. 대법원은 주식 취득에는 원시주주의 자본금 납입에 의한 취득도 포함되므로 설립 시 과점주주도 과점주주가 된 때 현재의 법인 기존재산을 취득한 것으로 보아야 하는데, 부동산 취득이 설립과 동시인지 그 후인지 불분명하다며 법리오해·이유불비로 파기환송하였다. 결론은 사실관 -/
def «78누288-1» : Facts := { date := 19730829, branch := .oligopoly, atEstablishment := some true, acquisitionAct := some true }

/-- 78누333-1 (선고 19791226). 원고는 수임변호사로서 타인 채권 담보조로 형식상 주권을 배서받았을 뿐 주주명부 명의변경도 없었고 실질상 주식 소유권을 취득하지 않았다. 과점주주로서 법인 운영을 실질적으로 지배할 위치에 있어야 한다는 원심 판단을 지지하고 피고 상고를 기각하였다. -/
def «78누333-1» : Facts := { date := 19791226, branch := .oligopoly, actualControl := some false, acquisitionAct := some false }

/-- 79누305-1 (선고 19800129). 원고가 대여금 채권의 양도담보조로 채무자 소유 부동산의 소유권이전등기를 받은 경우도 제105조의 부동산 취득에 해당한다는 원심 판단을 지지하였다. -/
def «79누305-1» : Facts := { date := 19800129, branch := .acquire, kind := some .other, registered := some true, role := some .other }

/-- 79누257-1 (선고 19800212). 원고는 증자 신주 81.96%를 인수하여 과점주주가 되었다. 당시 법령상 주식 취득에는 신주 인수취득도 포함되고, 이후 개정된 시행령 제78조 제1항(주주로부터의 취득으로 한정)은 그 이전 사안의 해석기준이 될 수 없다는 원심 판단을 지지하였다. -/
def «79누257-1» : Facts := { date := 19730922, branch := .oligopoly, ratioAfter := some 8196, atEstablishment := some false, acquisitionAct := some true }

/-- 79누136-1 (선고 19800722). 현대조선중공업이 1974.1.1. 자산을 양수하여 현실 인도받고 사실상 소유자로 관리운영하였으므로 그날 사실상 취득하였고, 양도허가(1974.6.10.)는 사후 조건 성취에 불과하다는 원심 결론을 지지하였다. 시행령 제73조 제1항은 취득시기가 불분명한 경우의 의제규정으로 이 사건에 적용되지 않는다고 하였다. -/
def «79누136-1» : Facts := { date := 19740101, branch := .acquire, kind := some .purchase, role := some .buyer, titleDeferred := some false }

/-- 79누136-2 (선고 19800722). 원고가 증자 신주를 인수하여 과점주주가 된 것도 주식 취득에 해당하고, 정관변경 결의 하자가 있어도 신주발행무효의 소가 없으므로 과점주주로 인정된다. 제105조 제6항은 사실상 법인 지배를 요건으로 하지 않으므로 단 하루 과점주주라도 과점주주라는 원심 판단을 지지하였다. -/
def «79누136-2» : Facts := { date := 19740107, branch := .oligopoly, atEstablishment := some false, acquisitionAct := some true }

/-- 81누242-1 (선고 19830322). 원고가 1976.1.15.까지 지급한 5,000만원은 대금 일부이고 정산 분담금 완납일인 1978.2.25.이 취득일이라고 보았다. 원심이 취득일을 1976.1.15.로 본 것은 잘못이나 결론에 영향이 없다고 하였다. -/
def «81누242-1» : Facts := { date := 19780225, branch := .acquire, kind := some .purchase, paid := some true, role := some .buyer }

/-- 82누215-1 (선고 19830628). 지하도 시설공사의 사업주체는 광주시장이고 원고는 공사비 투자자에 불과하여 시설물 소유권은 준공과 동시에 광주시에 직접 귀속되며, 기부채납 약정은 소유권 불주장을 확인하는 의미에 불과하다. 원고의 원시취득을 전제로 한 처분이 위법하다는 원심을 지지하였다. -/
def «82누215-1» : Facts := { date := 19830628, branch := .acquire, kind := some .original, role := some .other }

/-- 82누515-1 (선고 19831011). 원고가 1980.8.1.과 12.26. 두 차례 매수한 나무 28,407본이 전체의 70~80%로 밀집된 하나의 숲을 이루므로 입목에 해당한다는 원심을 지지하였다. -/
def «82누515-1» : Facts := { date := 19831011, branch := .acquire, kind := some .purchase, role := some .buyer }

/-- 84누188-1 (선고 19840821). 원심의 사실인정(시 주관 시공)에 채증법칙 위반이 있으나, 원고가 시공업자를 선정해 공사했더라도 시설물이 준공과 동시에 부산직할시에 직접 귀속되기로 한 이상 원고가 소유권을 취득한 바 없다는 결론은 같다고 보아 상고를 기각하였다(82누215 참조). -/
def «84누188-1» : Facts := { date := 19840821, branch := .acquire, kind := some .original, role := some .other }

/-- 84누52-1 (선고 19841127). 원심은 원고가 명목상 취득자일 뿐 실질 취득자는 조합이라며 실질과세원칙상 처분이 위법하다고 보았다. 대법원은 취득세는 유통세로서 소유권이전 형식에 의한 모든 취득을 포함하고, 명의수탁자도 대외적으로 완전한 소유권을 취득하며 제110조의 신탁 비과세는 명의신탁에 확대 적용되지 않는다며 원심을 파기환송하였다. -/
def «84누52-1» : Facts := { date := 19790927, branch := .acquire, kind := some .purchase, paid := some true, registered := some true, nominee := some .contract, role := some .nomineeHolder, nontaxable := some false }

/-- 84누131-1 (선고 19841211). 도시계획법 제83조 제2항, 제5항상 행정청이 아닌 시행자가 설치한 공공시설은 관리청에 직접 귀속되고, 점포부분도 지하통로와 불가분 일체인 공공시설이다. 기부채납 약정은 소유권 불주장의 확인일 뿐이므로 원고의 원시취득을 전제로 한 처분은 위법하다는 원심 결론을 지지하였다. -/
def «84누131-1» : Facts := { date := 19841211, branch := .acquire, kind := some .original, role := some .other }

/-- 85누1008-1 (선고 19860325). 원고(매도인)는 매수인에게 소유권이전등기를 선이행(1984.1.31.)한 뒤 매수인의 의무 불이행으로 합의해제하고, 후순위 등기 때문에 말소 대신 매매형식의 이전등기(1984.9.1.)로 원상회복하였다. 합의해제가 계약의 소급적 소멸을 목적으로 한 이상 소유권은 당연히 매도인에게 복귀하므로 이는 매도인의 새로운 취득이 아니라는 원심을 지지하였다. -/
def «85누1008-1» : Facts := { date := 19840901, branch := .acquire, kind := some .purchase, registered := some true, rescinded := some true, rescindedBefore := some false, role := some .seller }

/-- 85누10-1 (선고 19870623). 원고(경락취득자)는 토지를 연부매도하였고 매수인이 최초 연부금 지급일에 전부 취득하였다고 주장하였으나, 연부취득은 계약상·사실상 연부금 지급일에 지급 비율만큼 취득하는 것이므로 원고가 나머지 지분의 취득자로서 추징 대상이라는 원심을 지지하였다. -/
def «85누10-1» : Facts := { date := 19841231, branch := .acquire, kind := some .purchase, paid := some false, role := some .seller }

/-- 87누22-1 (선고 19870707). 원심은 ⑥토지를 신탁자 엄진우가 취득한 것이라고 보았으나, 대법원은 원고가 명의신탁을 받아 자기 명의로 계약하고 대금을 납부하였으면 특단의 사정이 없는 한 원고가 사실상 취득한 것이고 중간생략등기로 신탁자 앞으로 직접 등기된 경우도 같다며 원심 중 피고 패소부분을 파기환송하였다. -/
def «87누22-1» : Facts := { date := 19841012, branch := .acquire, kind := some .purchase, paid := some true, nominee := some .contract, role := some .nomineeHolder, nontaxable := some false }

/-- 87누581-1 (선고 19871013). 원고가 양도담보로 제공해 채권자 명의로 이전등기하였다가 담보대체약정으로 양도담보계약을 해제하고 다시 원고 명의로 이전등기를 받은 것은 취득세 과세대상인 부동산 취득에 해당한다는 원심을 지지하였다(84누52 참조). -/
def «87누581-1» : Facts := { date := 19871013, branch := .acquire, kind := some .other, registered := some true, rescinded := some true, role := some .other }

/-- 87누917-1 (선고 19871222). 명의수탁자는 대외적으로 완전한 권리를 취득하고 유효한 처분행위도 할 수 있으므로 명의신탁에 의한 취득도 제110조에 불구하고 과세대상이라는 원심을 지지하였다. 판결문에 구체적 사실관계는 거의 없다. -/
def «87누917-1» : Facts := { date := 19871222, branch := .acquire, role := some .nomineeHolder, nontaxable := some false }

/-- 88누919-1 (선고 19880425). 원고가 명의신탁에 의하여 소유권이전등기를 경료한 것도 부동산 취득이고, 신탁 비과세 조항은 신탁법상 신탁에만 적용되어 명의신탁에 확대할 수 없다는 원심을 지지하였다. -/
def «88누919-1» : Facts := { date := 19880425, branch := .acquire, registered := some true, role := some .nomineeHolder, nontaxable := some false }

/-- 87누377-1 (선고 19881011). 원고는 1983.3.6. 잔금까지 지급한 뒤 1983.5.4. 등기 없이 합의해제하고 반환하였다. 취득세는 행위세로서 취득행위로 등기 여부와 상관없이 조세채권이 성립하고 이후 합의해제는 영향이 없다며 이 부분 상고이유를 배척하였다(사건 전체는 감면 추징 쟁점으로 파기환송). -/
def «87누377-1» : Facts := { date := 19861231, branch := .acquire, kind := some .purchase, paid := some true, registered := some false, rescinded := some true, rescindedBefore := some false, role := some .buyer }

/-- 89누3489-1 (선고 19900309). 원고가 소외인들 명의의 토지 지분과 건물에 관하여 신탁해지를 원인으로 자기 앞으로 이전등기를 마친 것은 제110조 제1항 제4호의 비과세 취득이 아니라 새로운 부동산 취득이라는 원심을 지지하였다. 명의신탁 유형은 판결문에 명시되지 않았으나 수탁자 명의에서 신탁자로 직접 환원된 형태다. -/
def «89누3489-1» : Facts := { date := 19900309, branch := .acquire, kind := some .other, registered := some true, nominee := some .twoParty, role := some .nomineeTruster, nontaxable := some false }

/-- 89누6853-1 (선고 19900622). 개축은 주요구조부를 개축하거나 특수한 부대설비 공사로 가액이 증가한 경우에만 취득이고, 화단·소방·위생·전기설비, 공기구·비품 등 그 밖의 부대설비 공사는 과세대상 개축이 아니므로 그 부분 처분은 위법하다는 원심을 지지하였다(주요구조부 개축분 350,043,732원은 과세대상). -/
def «89누6853-1» : Facts := { date := 19861231, branch := .acquire, kind := some .other, role := some .other }

/-- 90누5016-1 (선고 19901109). 원고가 경락인으로부터 부동산을 양수하여 자기 명의로 소유권이전등기를 마친 이상, 원래 원고 소유였다가 채무 변제로 소유권을 환원받는 방법이었더라도 취득세 과세대상인 취득에 해당한다는 원심을 지지하였다. -/
def «90누5016-1» : Facts := { date := 19901109, branch := .acquire, kind := some .purchase, registered := some true, role := some .buyer, nontaxable := some false }

/-- 90누7906-1 (선고 19910514). 취득세는 취득행위를 과세객체로 하는 행위세이므로 증여를 원인으로 소유권이전등기를 하여 취득한 후 합의해제로 등기를 말소하더라도 이미 성립한 조세채권에 영향이 없다는 원심을 지지하였다. 증여세 판례는 이 사건에 적절하지 않다고 하였다. -/
def «90누7906-1» : Facts := { date := 19910514, branch := .acquire, kind := some .gift, registered := some true, rescinded := some true, rescindedBefore := some false, role := some .buyer }

/-- 91누6399-1 (선고 19920211). 발행회사 직원은 원고와 특수관계자가 아니므로 원고가 1988. 8. 31. 비로소 과점주주가 되어 그 당시 법인 부동산 등에 대한 과점비율 77.33% 상당을 취득한 것으로 보아 한 부과처분이 적법하다는 원심을 지지하였다. -/
def «91누6399-1» : Facts := { date := 19901231, branch := .oligopoly, ratioAfter := some 7733, atEstablishment := some false, acquisitionAct := some true }

/-- 91누10411-1 (선고 19920512). 원심은 구분소유적 공유관계 해소를 위한 명의신탁해지 지분이전등기가 실질상 공유물분할로 비과세라 보았으나, 대법원은 명의신탁해지로 인한 소유권이전등기도 취득에 해당하고 제110조는 비과세를 한정적으로 열거한 것이므로 지분이전등기 형식으로 취득한 이상 공유권 분할로 인한 취득이 아니라며 파기환송하였다. -/
def «91누10411-1» : Facts := { date := 19901231, branch := .acquire, kind := some .other, registered := some true, nominee := some .twoParty, role := some .nomineeTruster, nontaxable := some false }

/-- 92누16843-1 (선고 19930928). 원심은 금융리스라 하여 사실상 취득자는 대여시설 이용자라고 보아 처분을 취소했으나, 대법원은 원고(시설대여회사)가 제조자와 매매계약을 체결하고 대금을 지급하여 중기를 유상승계취득하였으므로 자기 명의 등록이 없어도 사실상 취득자로서 납세의무가 있다며 파기환송하였다. 이용자는 대여기간 종료 후 약정대금 지급시 비로소 실질적 요건을 갖춘다. -/
def «92누16843-1» : Facts := { date := 19930928, branch := .acquire, kind := some .purchase, paid := some true, registered := some false, role := some .buyer }

/-- 92누11138-1 (선고 19940524). 정리절차개시(1989. 7. 19.) 후 1989. 9. 11. 주식 추가취득으로 과점주주가 된 원고들은 경영·재산관리처분권이 관리인에게 전속되어 주주권을 행사할 수 없어 법인 운영을 실질적으로 지배할 지위에 있지 않으므로 과점주주 요건에 해당하지 않는다. 사실상 지배가능성은 과세요건이 아니라고 본 원심을 배척하고 파기환송하였다. -/
def «92누11138-1» : Facts := { date := 19901231, branch := .oligopoly, atEstablishment := some false, actualControl := some false, acquisitionAct := some true }

/-- 94누10627-1 (선고 19950124). 원심은 실질적 취득자가 계열회사(주)부영이라 원고의 취득을 부인했으나, 대법원은 원고가 스스로 매매본계약을 체결하고 잔금을 지급했으며 매수인 명의변경은 잔금지급일 이후이므로 내부약정·실질 출연자와 관계없이 원고가 잔금지급일인 1989. 2. 25. 취득하였다고 보아 원심의 이 부분 판단을 법리오해로 지적하였다. 다만 중과 부분에서 결론이 정당하여 상고기각. -/
def «94누10627-1» : Facts := { date := 19890225, branch := .acquire, kind := some .purchase, paid := some true, registered := some false, role := some .buyer }

/-- 94누910-2 (선고 19950203). 부동산을 이혼 위자료조로 취득한 이상 조세채권은 당연히 발생하고, 이후 반환을 약정하고 원인무효 말소소송 형식으로 등기를 말소하였더라도 이미 성립한 조세채권에 영향이 없다며 가산세 처분 부분에 대한 원고 상고를 기각하였다. -/
def «94누910-2» : Facts := { date := 19950203, branch := .acquire, kind := some .other, registered := some true, rescinded := some true, rescindedBefore := some false, role := some .buyer }

/-- 94누12241-1 (선고 19950228). 원심은 원고(대여시설이용자) 명의 등기만으로 소유권이전 형식의 취득이라 보았으나, 대법원은 매매계약을 체결하고 대금을 지급한 시설대여회사가 등기 없이도 소유권을 취득하여 납세의무를 지고, 편의상 이용자 명의로 한 등기는 취득에 해당하지 않으며 이용자는 대여기간 종료 후 약정 취득금액 지급시 비로소 취득한다며 파기환송하였다. -/
def «94누12241-1» : Facts := { date := 19931231, branch := .acquire, kind := some .other, paid := some false, registered := some true, role := some .other }

/-- 94누4356-1 (선고 19950512). 원심은 신주 인수도 주식 취득에 포함된다며 과점주주가 된 당시 보유비율 전체(88.28%)를 과세표준으로 한 처분을 적법하다 했으나, 대법원은 증자 신주 인수는 '주주 또는 사원으로부터 취득'한 것이 아니어서 그로써 과점주주가 되었더라도 제105조 제6항이 적용되지 않는다며 파기환송하였다. -/
def «94누4356-1» : Facts := { date := 19901231, branch := .oligopoly, ratioAfter := some 8710, atEstablishment := some false, acquisitionAct := some true }

/-- 94누4356-2 (선고 19950512). 원고 1이 1989. 10. 17. 소외 3으로부터 4,000주를 취득한 것은 주주로부터의 취득에 해당하므로 과세대상이나, 과세표준은 법인 부동산 등 총가액을 주식총수로 나눈 가액에 그때 취득한 주식수를 곱한 금액에 한정된다고 하였다. -/
def «94누4356-2» : Facts := { date := 19901231, branch := .oligopoly, ratioBefore := some 8710, ratioAfter := some 8828, atEstablishment := some false, acquisitionAct := some true }

/-- 95누7970-1 (선고 19950915). 원고가 1994. 1. 3. 매매계약을 체결하고 같은 달 27. 소유권이전등기를 마쳐 적법하게 취득한 이상 이후 합의해제와 등기말소는 이미 성립한 조세채권 행사에 영향이 없다는 원심을 지지하였다. -/
def «95누7970-1» : Facts := { date := 19940127, branch := .acquire, kind := some .purchase, registered := some true, rescinded := some true, rescindedBefore := some false, role := some .buyer }

/-- 95누12750-1 (선고 19960209). 원고가 1989. 5. 29. 토지를 매수하고 같은 해 6. 28. 소유권이전등기를 마쳐 적법하게 취득하였으므로 이후 합의해제 형식으로 등기를 말소하였어도 이미 성립한 조세채권에 영향이 없다는 원심을 지지하였다. -/
def «95누12750-1» : Facts := { date := 19890628, branch := .acquire, kind := some .purchase, registered := some true, rescinded := some true, rescindedBefore := some false, role := some .buyer }

/-- 96누17486-1 (선고 19970711). 원고(시설대여회사)가 제조자와 매매계약을 체결하고 대금을 지급한 후 인도받아 철도차량을 승계취득하였으므로 납세의무자이고, 금융리스라는 사실만으로 철도청이 사실상 취득자가 되지 않으며, 원고가 국의 지위를 승계한 것도 아니어서 국 취득 비과세도 적용되지 않는다는 원심을 지지하였다. -/
def «96누17486-1» : Facts := { date := 19941231, branch := .acquire, kind := some .purchase, paid := some true, role := some .buyer, nontaxable := some false }

/-- 97누7097-1 (선고 19980123). 위치·경계가 특정된 토지를 면적 증감시 정산 약정하에 매수하고 당초 매매대금을 1994. 7. 29.까지 모두 지급하였다면 그때가 사실상 잔금지급일로서 취득시기이고, 이후 면적증가로 1995. 9. 30. 청산금을 지급했다고 취득시기가 늦춰지지 않는다는 원심 결론을 지지하였다. 환지절차 미완료는 취득시기에 영향이 없었다. -/
def «97누7097-1» : Facts := { date := 19940729, branch := .acquire, kind := some .purchase, paid := some true, registered := some false, role := some .buyer, titleDeferred := some false }

/-- 98두14228-1 (선고 19981208). 무상승계취득은 계약일에 취득한 것으로 보므로 원고들은 증여계약일인 1997. 1. 20. 토지를 취득하여 납세의무가 성립하였고, 농지취득자격증명은 법률행위의 효력요건이 아니어서 이후 등기신청 반려와 취득 포기 약정은 이미 성립한 조세채권에 영향이 없다는 원심을 지지하였다. -/
def «98두14228-1» : Facts := { date := 19970120, branch := .acquire, kind := some .gift, registered := some false, rescinded := some true, rescindedBefore := some false, role := some .buyer }

/-- 98두11496-1 (선고 19991008). 채무자인 원고가 양도담보로 채권자들 명의로 매매 원인 소유권이전등기를 하였다가 차용금을 변제하고 말소등기를 경료받은 것은 취득세 과세대상인 부동산 취득에 해당한다는 원심을 지지하였다. -/
def «98두11496-1» : Facts := { date := 19941231, branch := .acquire, kind := some .other, registered := some true, role := some .other, nontaxable := some false }

/-- 98두17067-1 (선고 19991112). 매매계약서는 편의상 작성된 것이고 실제로는 대여금 변제에 갈음한 대물변제 약정이었는데, 대물변제는 요물계약으로 소유권이전등기를 완료해야 성립하므로 등기 전 합의해제한 원고는 사실상 취득의 실질적 요건을 갖추지 못하여 납세의무가 성립하지 않는다는 원심을 지지하였다. 토지거래계약신고도 소유권이전 형식의 취득이 아니라고 하였다. -/
def «98두17067-1» : Facts := { date := 19970930, branch := .acquire, kind := some .other, paid := some false, registered := some false, rescinded := some true, rescindedBefore := some true, role := some .buyer }

/-- 98두7619-1 (선고 19991228). 원고들은 설립 및 증자 시 주금 전액을 납입한 실질주주이고 차명인들은 명의상 주주에 불과하므로, 1995. 3. 23. 주주명부 명의를 원고 1로 개서한 것은 명의 회복에 불과하여 주주로부터 주식을 취득한 경우가 아니다. 부동산 명의신탁해지가 과세대상 취득이라는 법리를 주식 명의개서에 그대로 적용할 수 없다는 원심을 지지하였다. -/
def «98두7619-1» : Facts := { date := 19970930, branch := .oligopoly, atEstablishment := some false, actualControl := some true, acquisitionAct := some false }

theorem «64누84-1_fail» : calibrated «64누84-1» ≠ notLiable := by decide
theorem «75누233-1_ok» : calibrated «75누233-1» = liable := by decide
theorem «78누204-1_ok» : calibrated «78누204-1» = liable := by decide
theorem «75누253-1_ok» : calibrated «75누253-1» = liable := by decide
theorem «78누288-1_fail» : calibrated «78누288-1» ≠ liable := by decide
theorem «78누333-1_ok» : calibrated «78누333-1» = notLiable := by decide
theorem «79누305-1_ok» : calibrated «79누305-1» = liable := by decide
theorem «79누257-1_ok» : calibrated «79누257-1» = liable := by decide
theorem «79누136-1_ok» : calibrated «79누136-1» = liable := by decide
theorem «79누136-2_ok» : calibrated «79누136-2» = liable := by decide
theorem «81누242-1_ok» : calibrated «81누242-1» = liable := by decide
theorem «82누215-1_fail» : calibrated «82누215-1» ≠ notLiable := by decide
theorem «82누515-1_fail» : calibrated «82누515-1» ≠ liable := by decide
theorem «84누188-1_fail» : calibrated «84누188-1» ≠ notLiable := by decide
theorem «84누52-1_ok» : calibrated «84누52-1» = liable := by decide
theorem «84누131-1_fail» : calibrated «84누131-1» ≠ notLiable := by decide
theorem «85누1008-1_ok» : calibrated «85누1008-1» = notLiable := by decide
theorem «85누10-1_fail» : calibrated «85누10-1» ≠ liable := by decide
theorem «87누22-1_ok» : calibrated «87누22-1» = liable := by decide
theorem «87누581-1_ok» : calibrated «87누581-1» = liable := by decide
theorem «87누917-1_ok» : calibrated «87누917-1» = liable := by decide
theorem «88누919-1_ok» : calibrated «88누919-1» = liable := by decide
theorem «87누377-1_ok» : calibrated «87누377-1» = liable := by decide
theorem «89누3489-1_ok» : calibrated «89누3489-1» = liable := by decide
theorem «89누6853-1_fail» : calibrated «89누6853-1» ≠ notLiable := by decide
theorem «90누5016-1_ok» : calibrated «90누5016-1» = liable := by decide
theorem «90누7906-1_ok» : calibrated «90누7906-1» = liable := by decide
theorem «91누6399-1_ok» : calibrated «91누6399-1» = liable := by decide
theorem «91누10411-1_ok» : calibrated «91누10411-1» = liable := by decide
theorem «92누16843-1_ok» : calibrated «92누16843-1» = liable := by decide
theorem «92누11138-1_ok» : calibrated «92누11138-1» = notLiable := by decide
theorem «94누10627-1_ok» : calibrated «94누10627-1» = liable := by decide
theorem «94누910-2_ok» : calibrated «94누910-2» = liable := by decide
theorem «94누12241-1_fail» : calibrated «94누12241-1» ≠ notLiable := by decide
theorem «94누4356-1_fail» : calibrated «94누4356-1» ≠ notLiable := by decide
theorem «94누4356-2_ok» : calibrated «94누4356-2» = liable := by decide
theorem «95누7970-1_ok» : calibrated «95누7970-1» = liable := by decide
theorem «95누12750-1_ok» : calibrated «95누12750-1» = liable := by decide
theorem «96누17486-1_ok» : calibrated «96누17486-1» = liable := by decide
theorem «97누7097-1_ok» : calibrated «97누7097-1» = liable := by decide
theorem «98두14228-1_fail» : calibrated «98두14228-1» ≠ liable := by decide
theorem «98두11496-1_ok» : calibrated «98두11496-1» = liable := by decide
theorem «98두17067-1_ok» : calibrated «98두17067-1» = notLiable := by decide
theorem «98두7619-1_ok» : calibrated «98두7619-1» = notLiable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «64누84-1_literal_fails» : literal «64누84-1» ≠ notLiable := by decide
theorem «75누233-1_literal» : literal «75누233-1» = liable := by decide
theorem «78누204-1_literal» : literal «78누204-1» = liable := by decide
theorem «75누253-1_literal» : literal «75누253-1» = liable := by decide
theorem «78누288-1_literal» : literal «78누288-1» = liable := by decide
theorem «78누333-1_literal_fails» : literal «78누333-1» ≠ notLiable := by decide
theorem «79누305-1_literal» : literal «79누305-1» = liable := by decide
theorem «79누257-1_literal» : literal «79누257-1» = liable := by decide
theorem «79누136-1_literal» : literal «79누136-1» = liable := by decide
theorem «79누136-2_literal» : literal «79누136-2» = liable := by decide
theorem «81누242-1_literal» : literal «81누242-1» = liable := by decide
theorem «82누215-1_literal_fails» : literal «82누215-1» ≠ notLiable := by decide
theorem «82누515-1_literal_fails» : literal «82누515-1» ≠ liable := by decide
theorem «84누188-1_literal_fails» : literal «84누188-1» ≠ notLiable := by decide
theorem «84누52-1_literal» : literal «84누52-1» = liable := by decide
theorem «84누131-1_literal_fails» : literal «84누131-1» ≠ notLiable := by decide
theorem «85누1008-1_literal_fails» : literal «85누1008-1» ≠ notLiable := by decide
theorem «85누10-1_literal» : literal «85누10-1» = liable := by decide
theorem «87누22-1_literal» : literal «87누22-1» = liable := by decide
theorem «87누581-1_literal» : literal «87누581-1» = liable := by decide
theorem «87누917-1_literal» : literal «87누917-1» = liable := by decide
theorem «88누919-1_literal» : literal «88누919-1» = liable := by decide
theorem «87누377-1_literal» : literal «87누377-1» = liable := by decide
theorem «89누3489-1_literal» : literal «89누3489-1» = liable := by decide
theorem «89누6853-1_literal_fails» : literal «89누6853-1» ≠ notLiable := by decide
theorem «90누5016-1_literal» : literal «90누5016-1» = liable := by decide
theorem «90누7906-1_literal» : literal «90누7906-1» = liable := by decide
theorem «91누6399-1_literal» : literal «91누6399-1» = liable := by decide
theorem «91누10411-1_literal» : literal «91누10411-1» = liable := by decide
theorem «92누16843-1_literal» : literal «92누16843-1» = liable := by decide
theorem «92누11138-1_literal_fails» : literal «92누11138-1» ≠ notLiable := by decide
theorem «94누10627-1_literal» : literal «94누10627-1» = liable := by decide
theorem «94누910-2_literal» : literal «94누910-2» = liable := by decide
theorem «94누12241-1_literal_fails» : literal «94누12241-1» ≠ notLiable := by decide
theorem «94누4356-1_literal_fails» : literal «94누4356-1» ≠ notLiable := by decide
theorem «94누4356-2_literal» : literal «94누4356-2» = liable := by decide
theorem «95누7970-1_literal» : literal «95누7970-1» = liable := by decide
theorem «95누12750-1_literal» : literal «95누12750-1» = liable := by decide
theorem «96누17486-1_literal» : literal «96누17486-1» = liable := by decide
theorem «97누7097-1_literal» : literal «97누7097-1» = liable := by decide
theorem «98두14228-1_literal» : literal «98두14228-1» = liable := by decide
theorem «98두11496-1_literal» : literal «98두11496-1» = liable := by decide
theorem «98두17067-1_literal» : literal «98두17067-1» = notLiable := by decide
theorem «98두7619-1_literal_fails» : literal «98두7619-1» ≠ notLiable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("64누84-1", «64누84-1», notLiable),
  ("75누233-1", «75누233-1», liable),
  ("78누204-1", «78누204-1», liable),
  ("75누253-1", «75누253-1», liable),
  ("78누288-1", «78누288-1», liable),
  ("78누333-1", «78누333-1», notLiable),
  ("79누305-1", «79누305-1», liable),
  ("79누257-1", «79누257-1», liable),
  ("79누136-1", «79누136-1», liable),
  ("79누136-2", «79누136-2», liable),
  ("81누242-1", «81누242-1», liable),
  ("82누215-1", «82누215-1», notLiable),
  ("82누515-1", «82누515-1», liable),
  ("84누188-1", «84누188-1», notLiable),
  ("84누52-1", «84누52-1», liable),
  ("84누131-1", «84누131-1», notLiable),
  ("85누1008-1", «85누1008-1», notLiable),
  ("85누10-1", «85누10-1», liable),
  ("87누22-1", «87누22-1», liable),
  ("87누581-1", «87누581-1», liable),
  ("87누917-1", «87누917-1», liable),
  ("88누919-1", «88누919-1», liable),
  ("87누377-1", «87누377-1», liable),
  ("89누3489-1", «89누3489-1», liable),
  ("89누6853-1", «89누6853-1», notLiable),
  ("90누5016-1", «90누5016-1», liable),
  ("90누7906-1", «90누7906-1», liable),
  ("91누6399-1", «91누6399-1», liable),
  ("91누10411-1", «91누10411-1», liable),
  ("92누16843-1", «92누16843-1», liable),
  ("92누11138-1", «92누11138-1», notLiable),
  ("94누10627-1", «94누10627-1», liable),
  ("94누910-2", «94누910-2», liable),
  ("94누12241-1", «94누12241-1», notLiable),
  ("94누4356-1", «94누4356-1», notLiable),
  ("94누4356-2", «94누4356-2», liable),
  ("95누7970-1", «95누7970-1», liable),
  ("95누12750-1", «95누12750-1», liable),
  ("96누17486-1", «96누17486-1», liable),
  ("97누7097-1", «97누7097-1», liable),
  ("98두14228-1", «98두14228-1», liable),
  ("98두11496-1", «98두11496-1», liable),
  ("98두17067-1", «98두17067-1», notLiable),
  ("98두7619-1", «98두7619-1», notLiable)
]

end VJK.LocalTax.Acquisition.Holdout
