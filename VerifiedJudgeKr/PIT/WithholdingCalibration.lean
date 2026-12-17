import VerifiedJudgeKr.PIT.Withholding

/-!
# 원천징수 보정용 판례 (2000~2014년 선고)

`scripts/pit127/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Withholding.Calibration

open Verdict

/-- 97누11065-1 (선고 20000121). 원심은 도입가격이 거액이고 비밀유지 약정, 국내 개발 불가능한 고도기술, 설치·교육·유지보수 지원 등을 근거로 노하우 도입으로 보아 징수처분을 적법하다고 판단하였고, 대법원은 이를 지지하였다. 원시코드를 제공받아 재생산하지 않았으므로 노하우가 아니라는 원고 주장은 노하우가 프로그램 제작기법에 한정되지 않는다며 배척하였다. 도입기간은 1989. 10. 24. -/
def «97누11065-1» : Facts := { date := 20000121, income := some .foreign, subject := some true, payer := some true, paid := some true }

/-- 97누11065-2 (선고 20000121). UNLOAD-PLUS는 불특정 다수 업체가 범용하는 상용화된 자료처리용 소프트웨어로 특별한 교육·훈련이 필요 없고 별도 주문에 의한 개작 없이 구입되었으므로 단순한 상품 수입에 불과하다. 이를 노하우 도입으로 본 원심을 법리오해·심리미진으로 파기환송하였다(가산세 포함 세액 8,574,031원 부분, 1991 사업연도 귀속). -/
def «97누11065-2» : Facts := { date := 20000121, income := some .foreign, subject := some false, payer := some true, paid := some true }

/-- 98두16682-1 (선고 20000328). 원고가 가공 영업권 취득자금 반환 명목으로 1987. 12. 31.과 1988. 1. 4. 주주들에게 금원을 지급하였고, 피고는 상여 소득처분 후 1991. 2. 18. 원천징수의무자인 원고에게 징수고지하였다. 소송 중 현실귀속 근로소득으로 처분사유를 바꾼 것은 처분의 동일성 범위 내로 허용되고 제척기간·소멸시효는 당초 처분시 기준이라는 원심을 지지하여,  -/
def «98두16682-1» : Facts := { date := 19871231, income := some .employment, subject := some true, payer := some true, paid := some true }

/-- 98두16682-2 (선고 20000328). 소외 2, 3, 4가 얻은 소득은 반환 명목으로 지급받은 금원 그 자체이므로 자산의 무상·저가 이용 이익인 제25조 제1항 제12호의 기타소득에 해당하지 않는다. 이를 기타소득으로 본 원심을 법리오해로 파기환송하였다(지급일 1987. 12. 31. 및 1988. 1. 4.). -/
def «98두16682-2» : Facts := { date := 19871231, income := some .otherIncome, subject := some false, payer := some true, paid := some true }

/-- 98두16682-3 (선고 20000328). 피고가 원천징수 대상이 될 수 없고 원고가 지급하지도 않은 소외 2의 부동산소득금액과 소외 3의 사업소득금액까지 합산하여 과세표준을 산정하였음이 증거상 나타나는데도, 이를 증거 없다고 배척한 원심은 채증법칙 위배·심리미진이라 하여 파기하였다. -/
def «98두16682-3» : Facts := { date := 20000328, income := some .other, subject := some false, payer := some false, paid := some false }

/-- 99두3324-2 (선고 20010914). 대주주 겸 실질적 경영자인 소외인이 법인 자금을 횡령하여 자신에게 귀속시킨 사실을 인정하고, 그 금원은 근로소득으로서 원고들에게 원천징수의무가 성립하며 사후 변제로 달라지지 않는다고 본 원심을 지지하였다. -/
def «99두3324-2» : Facts := { date := 20010914, income := some .employment, subject := some true, payer := some true, paid := some true }

/-- 99두3324-3 (선고 20010914). 1995년 귀속분은 소득처분에 의한 것으로 소득금액변동통지일인 1997. 6. 10. 및 같은 해 7. 8.에 지급된 것으로 의제되므로 개정 소득세법 제20조 제1항 제1호 (다)목에 직접 근거하여 징수고지된 것이어서, 구 소득세법 제21조 제5항 등에 대한 위헌 주장은 이유 없다고 하였다. -/
def «99두3324-3» : Facts := { date := 19970610, income := some .deemed, subject := some true, payer := some true, paid := some true }

/-- 2000두3726-1 (선고 20020111). 원고가 1994. 12. 고철판매대금 2억 원을 대표이사 개인 계좌에 입금했다가 인출하여 대표이사 가수금으로 회계처리하고 매출을 누락하였고, 피고는 1997. 12. 1. 대표이사에게 현실귀속된 근로소득으로 보아 원천징수 갑종근로소득세 징수처분을 하였다. 원심은 사외유출이 아니라며 처분을 위법하다고 하였으나, 대법원은 반제할 채무인 가수금으로 계상한 이상  -/
def «2000두3726-1» : Facts := { date := 20020111, income := some .employment, subject := some true, payer := some true, paid := some true }

/-- 2006두7904-2 (선고 20090312). 원고가 신탁재산 투자금 조달을 위해 상법·구 외국환관리법의 절차와 무관하게 PCGL 명의로 말레이시아 법령에 따라 발행한 채권증서는 내국법인이 발행한 외화표시채권이 아니어서 감면 대상이 아니라는 원심을 지지하였다(감면 주장 배척). -/
def «2006두7904-2» : Facts := { date := 19980115, income := some .foreign, subject := some true }

/-- 2006두7904-3 (선고 20090312). 신한은행이 주채무자와 독립하여 원리금 보증책임을 지는 보증서를 발급하고 그 채무 이행으로 1998. 1. 15.부터 2000. 7. 17.까지 6회 체이스 맨하탄에게 이자를 실제 지급하였으므로 신한은행이 원천징수의무자이다. 이자를 실제 지급하지 않은 주채무자 원고를 원천징수의무자로 본 원심을 법리오해로 파기환송하였다. -/
def «2006두7904-3» : Facts := { date := 19980115, income := some .foreign, subject := some true, payer := some false, paid := some false }

/-- 2008두9959-1 (선고 20110526). 원고가 1999~2004 사업연도에 자금조달 목적으로 해외수출자가 거래조건을 일괄 제안한 연지급 신용장 방식 중계무역을 하였고, 대금지급기간이 장기로 거래마다 이자상당액 손해를 보았으며 직원들이 외환거래법 위반으로 처벌된 사실 등에 비추어, 이 거래는 중계무역 외관을 띤 자금차입거래이고 유산스 이자는 국내원천 이자소득으로 원천징수 대상이라는 원심을 실질과세 -/
def «2008두9959-1» : Facts := { date := 20110526, income := some .foreign, subject := some true, payer := some true, paid := some true }

/-- 2008두9959-2 (선고 20110526). 원고가 원천징수세액을 공제한 잔액을 지급하였다는 증거가 없으므로 실제 지급한 유산스 이자만이 원천징수 대상 이자소득이고, 이에 원천징수세액 상당액을 가산하여 과세표준을 정한 것은 위법하다는 원심을 지지하였다(피고 상고기각). -/
def «2008두9959-2» : Facts := { date := 20110526, income := some .foreign, subject := some true, payer := some true, paid := some true }

/-- 2009두14439-1 (선고 20120126). 피고가 2003. 6.경 수취한 허위 매입세금계산서 공급가액을 손금불산입하고 130,155,036원을 대표자 상여로 소득처분하여 2006. 8. 1. 소득금액변동통지를 하고, 원고가 납부하지 않자 2007. 3. 1. 2003년 귀속 원천징수 근로소득세 등 35,688,290원을 징수고지하였다. 원고가 징수처분 고유의 하자 없이 당연무효 아닌 소득금액변동통 -/
def «2009두14439-1» : Facts := { date := 20060801, income := some .deemed, payer := some true, paid := some true }

/-- 2011두3159-1 (선고 20130411). 원고가 2003. 3. 25. 네덜란드 법인에 배당금 5,050,000,000원을 지급하며 한·네 조세조약 제한세율 10%로 원천징수하였으나, 그 법인은 상시 직원·독자 손익이 없는 조세회피 목적의 명목회사이고 실질귀속자는 CVC 아시아 등이므로 조약이 적용되지 않는다는 원심을 지지하였다. 피고는 2008. 3. 19.과 3. 20. 원천징수분 법인세를 추 -/
def «2011두3159-1» : Facts := { date := 20030325, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2011두3159-2 (선고 20130411). CVC 아시아는 투자자금 모집, 주식 취득·보유·양도 등 고유한 사업활동을 하고 매입자금의 실질적 공급처였으므로, 케이만군도에 법인세를 내지 않았다는 사정만으로 법인격을 부인하고 최종 투자자들을 귀속자로 볼 수 없다는 원심을 지지하였다. -/
def «2011두3159-2» : Facts := { date := 20030325, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2011두3159-3 (선고 20130411). 원고는 실사 주체, 계약서 서명자, 이메일, 배당결의 참가자 등에 비추어 실질귀속자가 CVC 아시아 등임을 알고 있었다고 보이므로, 원고에게 실질귀속자 기준 원천징수의무를 지우는 것이 비례의 원칙 등에 반하지 않는다는 원심을 지지하였다. -/
def «2011두3159-3» : Facts := { date := 20030325, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2011두4411-1 (선고 20130711). 원고가 2000. 7. 26. AIG 라부안법인에 주식 양도대금을 지급하면서 한·말 조세조약상 거주지국 과세를 이유로 원천징수하지 않았고, 피고가 2005. 8. 4. 원천징수분 법인세를 고지하였다. 라부안법인은 별도 사무실·직원이 없고 자산이 이 사건 주식뿐인 형식상 거래당사자이므로 실질귀속자가 아니라는 원심 판단을 지지하였다. -/
def «2011두4411-1» : Facts := { date := 20000726, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2011두4411-2 (선고 20130711). AIG 모펀드는 고유한 사업활동과 뚜렷한 사업목적을 가진 영리단체로서 명목상 단체가 아니므로, 설립지 법령과 실질에 비추어 외국법인인지 심리하여 모펀드를 납세의무자로 법인세를 징수할지 출자자들의 지위에 따라 징수할지 판단했어야 한다. 출자자들을 납세의무자로 본 처분을 적법하다고 한 원심을 심리미진으로 파기환송하였다. -/
def «2011두4411-2» : Facts := { date := 20000726, income := some .foreign, subject := some true, payer := some true, paid := some true }

/-- 2011두4411-3 (선고 20130711). 원고가 SKT 주식 가액을 1주당 390,000원으로 정하고 정산금까지 지급하였으므로 실지거래가액이 확인되는 경우로 볼 여지가 있는데도, 원심이 시행령을 유추적용하여 취득일 종가 339,000원으로 평가하고 처분 일부를 위법하다고 한 것은 법리오해라며 파기환송하였다(피고 상고 인용). -/
def «2011두4411-3» : Facts := { date := 20000726, income := some .foreign, subject := some true, payer := some true, paid := some true }

/-- 2011두7311-2 (선고 20130711). 소외 6 회사가 2005. 1. 12. 원고 주식 100%를 334,459,577,000원에 양도하였고 양수인(원고가 합병으로 승계)은 한·벨 조세조약상 거주지국 과세를 이유로 원천징수하지 않았다. 소외 6 회사는 형식상 거래당사자일 뿐 실질 주체는 법인인 소외 10 회사이고 그 괴리는 오로지 조세회피 목적이므로, 그 부분 원천납세의무자는 소외 10 회사라 -/
def «2011두7311-2» : Facts := { date := 20130711, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2011두7311-3 (선고 20130711). 소득금액 지급사실 자체를 유지하면서 수령자만 달리 주장하는 것은 처분의 동일성 범위 내의 처분사유 변경으로 허용된다. 원심은 소외 11 회사가 외국법인 또는 외국법인으로 볼 영리단체인지 먼저 심리했어야 함에도 투자자들이 법인이라는 증거가 없다는 이유만으로 그 부분 징수처분을 위법하다고 하였으므로 파기환송하였다(피고 상고 인용). -/
def «2011두7311-3» : Facts := { date := 20130711, income := some .foreign, subject := some true, payer := some true, paid := some true }

/-- 2011두22747-1 (선고 20131024). WPEP와 WPVI가 1998. 7. 29. 라부안에 소외 회사를 설립하여 1998. 8. 3. 원고 발행 424억 원 전환사채(이후 주식 전환)를 취득하였다. 소외 회사는 형식상 거래당사자일 뿐 실질 주체는 구 법인세법상 외국법인인 WPEP와 WPVI이고 그 괴리는 오로지 조세회피 목적이므로 원천납세의무자는 WPEP·WPVI라는 원심을 지지하였다. -/
def «2011두22747-1» : Facts := { date := 20131024, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2011두22747-2 (선고 20131024). 전환사채 취득이 원고와 WP의 협의로 결정된 뒤 소외 회사가 설립되었고, 원고가 2006. 12. 28. 과세전적부심사청구에서 소외 회사가 명목상 회사임을 스스로 인정한 점 등에 비추어 원고는 실질귀속자를 알고 있었으므로 원천징수의무를 지우는 것이 비례의 원칙에 반하지 않는다는 원심을 지지하였다. -/
def «2011두22747-2» : Facts := { date := 20131024, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2011두22747-3 (선고 20131024). 한·미 조세조약은 법인과 파트너십을 명백히 구분하고 미국 국내법상으로도 준거법이 다르므로, WPEP·WPVI가 구 법인세법상 외국법인으로 취급되더라도 조약 제12조 제2항 (b)의 법인이 아니어서 10% 제한세율이 적용되지 않는다는 원심을 지지하였다. 피고는 같은 항 (a)에 따라 징수처분을 하였다. -/
def «2011두22747-3» : Facts := { date := 20131024, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2010두21952-1 (선고 20140724). 원고가 2005. 5. 6. 약정에 따라 소외인에게 1,152,223,250원을 송금하였고 피고는 2009. 4. 1. 원천징수납부 불성실가산세 23,044,460원을 부과하였다. 지급 권한을 위임받았다는 것만으로는 부족하고 원천징수업무의 명시적 위임이나 지주들을 대리하여 수고비 약정을 체결하는 등 묵시적 위임 사정이 있어야 하는데, 이를 심리하지 않고 원 -/
def «2010두21952-1» : Facts := { date := 20050506, income := some .otherIncome, subject := some true, paid := some true }

/-- 2010두27479-1 (선고 20140724). 2010두21952와 같은 사실관계에서 피고가 2009. 4. 1. 2005년 귀속 종합소득세(지급조서 미제출 가산세) 23,044,460원 및 주민세 2,304,440원을 부과한 사건이다. 원천징수업무 등의 명시적 위임이나 수고비 약정 체결 대리 등 묵시적 위임 사정을 심리하지 않고 원천징수의무와 지급조서제출의무를 인정한 원심을 심리미진으로 파기환송하였다 -/
def «2010두27479-1» : Facts := { date := 20050506, income := some .otherIncome, subject := some true, paid := some true }

/-- 2011두8246-1 (선고 20141211). 소외 2 회사가 원고의 동의를 얻어 2006. 3. 15. 원고의 소외 1 회사에 대한 대여원리금 채무 16,834,659,269원(이자 9,409,443,917원 포함)을 공탁하여 대위변제하였고 소외 1 회사가 2006. 3. 28. 수령하였다. 피고는 2008. 12. 8. 원고에게 원천징수 납부 불성실가산세와 지급조서 미제출가산세를 부과하였다. 이자를 -/
def «2011두8246-1» : Facts := { date := 20060315, income := some .interest, subject := some true, payer := some false, paid := some false }

theorem «97누11065-1_ok» : calibrated «97누11065-1» = lawful := by decide
theorem «97누11065-2_ok» : calibrated «97누11065-2» = unlawful := by decide
theorem «98두16682-1_ok» : calibrated «98두16682-1» = lawful := by decide
theorem «98두16682-2_ok» : calibrated «98두16682-2» = unlawful := by decide
theorem «98두16682-3_ok» : calibrated «98두16682-3» = unlawful := by decide
theorem «99두3324-2_ok» : calibrated «99두3324-2» = lawful := by decide
theorem «99두3324-3_ok» : calibrated «99두3324-3» = lawful := by decide
theorem «2000두3726-1_ok» : calibrated «2000두3726-1» = lawful := by decide
theorem «2006두7904-2_fail» : calibrated «2006두7904-2» ≠ lawful := by decide
theorem «2006두7904-3_ok» : calibrated «2006두7904-3» = unlawful := by decide
theorem «2008두9959-1_ok» : calibrated «2008두9959-1» = lawful := by decide
theorem «2008두9959-2_fail» : calibrated «2008두9959-2» ≠ unlawful := by decide
theorem «2009두14439-1_ok» : calibrated «2009두14439-1» = lawful := by decide
theorem «2011두3159-1_ok» : calibrated «2011두3159-1» = lawful := by decide
theorem «2011두3159-2_ok» : calibrated «2011두3159-2» = lawful := by decide
theorem «2011두3159-3_ok» : calibrated «2011두3159-3» = lawful := by decide
theorem «2011두4411-1_ok» : calibrated «2011두4411-1» = lawful := by decide
theorem «2011두4411-2_fail» : calibrated «2011두4411-2» ≠ undetermined := by decide
theorem «2011두4411-3_fail» : calibrated «2011두4411-3» ≠ undetermined := by decide
theorem «2011두7311-2_ok» : calibrated «2011두7311-2» = lawful := by decide
theorem «2011두7311-3_fail» : calibrated «2011두7311-3» ≠ undetermined := by decide
theorem «2011두22747-1_ok» : calibrated «2011두22747-1» = lawful := by decide
theorem «2011두22747-2_ok» : calibrated «2011두22747-2» = lawful := by decide
theorem «2011두22747-3_ok» : calibrated «2011두22747-3» = lawful := by decide
theorem «2010두21952-1_ok» : calibrated «2010두21952-1» = undetermined := by decide
theorem «2010두27479-1_ok» : calibrated «2010두27479-1» = undetermined := by decide
theorem «2011두8246-1_ok» : calibrated «2011두8246-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «97누11065-1_literal» : literal «97누11065-1» = lawful := by decide
theorem «97누11065-2_literal» : literal «97누11065-2» = unlawful := by decide
theorem «98두16682-1_literal» : literal «98두16682-1» = lawful := by decide
theorem «98두16682-2_literal» : literal «98두16682-2» = unlawful := by decide
theorem «98두16682-3_literal» : literal «98두16682-3» = unlawful := by decide
theorem «99두3324-2_literal» : literal «99두3324-2» = lawful := by decide
theorem «99두3324-3_literal» : literal «99두3324-3» = lawful := by decide
theorem «2000두3726-1_literal» : literal «2000두3726-1» = lawful := by decide
theorem «2006두7904-2_literal» : literal «2006두7904-2» = lawful := by decide
theorem «2006두7904-3_literal» : literal «2006두7904-3» = unlawful := by decide
theorem «2008두9959-1_literal» : literal «2008두9959-1» = lawful := by decide
theorem «2008두9959-2_literal_fails» : literal «2008두9959-2» ≠ unlawful := by decide
theorem «2009두14439-1_literal» : literal «2009두14439-1» = lawful := by decide
theorem «2011두3159-1_literal» : literal «2011두3159-1» = lawful := by decide
theorem «2011두3159-2_literal» : literal «2011두3159-2» = lawful := by decide
theorem «2011두3159-3_literal» : literal «2011두3159-3» = lawful := by decide
theorem «2011두4411-1_literal» : literal «2011두4411-1» = lawful := by decide
theorem «2011두4411-2_literal_fails» : literal «2011두4411-2» ≠ undetermined := by decide
theorem «2011두4411-3_literal_fails» : literal «2011두4411-3» ≠ undetermined := by decide
theorem «2011두7311-2_literal» : literal «2011두7311-2» = lawful := by decide
theorem «2011두7311-3_literal_fails» : literal «2011두7311-3» ≠ undetermined := by decide
theorem «2011두22747-1_literal» : literal «2011두22747-1» = lawful := by decide
theorem «2011두22747-2_literal» : literal «2011두22747-2» = lawful := by decide
theorem «2011두22747-3_literal» : literal «2011두22747-3» = lawful := by decide
theorem «2010두21952-1_literal_fails» : literal «2010두21952-1» ≠ undetermined := by decide
theorem «2010두27479-1_literal_fails» : literal «2010두27479-1» ≠ undetermined := by decide
theorem «2011두8246-1_literal» : literal «2011두8246-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("97누11065-1", «97누11065-1», lawful),
  ("97누11065-2", «97누11065-2», unlawful),
  ("98두16682-1", «98두16682-1», lawful),
  ("98두16682-2", «98두16682-2», unlawful),
  ("98두16682-3", «98두16682-3», unlawful),
  ("99두3324-2", «99두3324-2», lawful),
  ("99두3324-3", «99두3324-3», lawful),
  ("2000두3726-1", «2000두3726-1», lawful),
  ("2006두7904-2", «2006두7904-2», lawful),
  ("2006두7904-3", «2006두7904-3», unlawful),
  ("2008두9959-1", «2008두9959-1», lawful),
  ("2008두9959-2", «2008두9959-2», unlawful),
  ("2009두14439-1", «2009두14439-1», lawful),
  ("2011두3159-1", «2011두3159-1», lawful),
  ("2011두3159-2", «2011두3159-2», lawful),
  ("2011두3159-3", «2011두3159-3», lawful),
  ("2011두4411-1", «2011두4411-1», lawful),
  ("2011두4411-2", «2011두4411-2», undetermined),
  ("2011두4411-3", «2011두4411-3», undetermined),
  ("2011두7311-2", «2011두7311-2», lawful),
  ("2011두7311-3", «2011두7311-3», undetermined),
  ("2011두22747-1", «2011두22747-1», lawful),
  ("2011두22747-2", «2011두22747-2», lawful),
  ("2011두22747-3", «2011두22747-3», lawful),
  ("2010두21952-1", «2010두21952-1», undetermined),
  ("2010두27479-1", «2010두27479-1», undetermined),
  ("2011두8246-1", «2011두8246-1», unlawful)
]

end VJK.PIT.Withholding.Calibration
