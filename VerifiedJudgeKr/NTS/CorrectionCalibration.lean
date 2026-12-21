import VerifiedJudgeKr.NTS.Correction

/-!
# 납세의무의 성립·확정과 경정의 효력 보정용 판례 (2000~2014년 선고)

`scripts/nts22/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Correction.Calibration

open Verdict

/-- 2000두8608-2 (선고 20011109). 소득세 납세의무는 과세기간 종료시에 성립하고 과세기간 도중 법령이 개정되면 종료시의 법령으로 납세의무의 범위가 정해지므로, 공포일 이후 최초로 종료하는 과세기간분부터 개정 시행령을 적용하도록 한 부칙은 소급과세금지에 반하지 않는다고 보아 원고의 상고이유를 배척하였다. -/
def «2000두8608-2» : Facts := { date := 20011109, dispute := some .lawApplies, tax := some .income, periodEnd := some 19931231, ref := some 19931231, returned := some false }

/-- 2003두8180-1 (선고 20040903). 양도소득세는 2000. 1. 1. 이후 양도분부터 신고납세방식이어서 신고하는 때 세액이 확정되므로, 경정 없이 신고내용과 같은 세액을 납부하도록 고지한 것은 확정된 조세의 징수처분일 뿐 취소소송의 대상인 과세처분이 아니라고 본 원심을 지지하였다. -/
def «2003두8180-1» : Facts := { date := 20040903, dispute := some .noticeNature, tax := some .capitalGains, returned := some true, sameAsReturn := some true }

/-- 2003두8814-1 (선고 20041210). 특별징수하는 주민세는 원천징수의무자가 소득금액을 지급하는 때 성립하므로 1995~1997년 지급분 주민세는 그때 성립하였고 징수결정 고지일(1998. 12. 15.)에 성립한 것이 아니다. 1998. 2. 18. 정리절차개시 전의 원인으로 생긴 정리채권인데 신고하지 않아 실권되었고 납부기한도 개시 당시 이미 지나 공익채권도 아니라는 원심을 지지하였다. -/
def «2003두8814-1» : Facts := { date := 20041210, dispute := some .insolvency, tax := some .withholding, payDate := some 19971231, ref := some 19980218, paid := some true, deemedNotice := some false, claimFiled := some false }

/-- 2002두1878-2 (선고 20060420). 법인은 소득금액변동통지서를 받은 날 소득금액을 지급한 것으로 의제되어 그때 원천징수 소득세 납세의무가 성립·확정되고 납부의무와 가산세·형사처벌 위험을 지므로, 통지는 법인의 납세의무에 직접 영향을 미치는 처분이라고 보아 처분성을 부정한 종전 판례를 변경하고 원심을 파기, 제1심으로 환송하였다(전원합의체 다수의견). -/
def «2002두1878-2» : Facts := { date := 20060420, dispute := some .incomeNotice, tax := some .withholding, deemedNotice := some true, noticeValid := some true, toCorp := some true, plaintiffIsCorp := some true, netIncrease := some true }

/-- 2004두4604-4 (선고 20060713). 상여로 소득처분된 금액에 대한 귀속자의 종합소득세 납세의무는 법인에 대한 소득금액변동통지의 송달 여부와 상관없이 그 소득이 귀속된 과세기간이 종료하는 때 성립한다. 법인통지용 통지서가 송달되지 않았더라도 귀속자에 대한 부과처분이 정당하다는 원심 결론을 지지하였다. -/
def «2004두4604-4» : Facts := { date := 20060713, dispute := some .needsAccrual, tax := some .income, noticeValid := some false, returned := some false }

/-- 2004두9944-2 (선고 20060727). 귀속자의 종합소득세 납세의무는 법인에 대한 통지 송달 여부와 상관없이 소득이 귀속된 과세기간 종료시에 성립하므로, 법인통지용 통지서가 송달되지 않았더라도 귀속자인 원고에 대한 부과처분에 잘못이 없다는 원심 결론을 지지하였다. -/
def «2004두9944-2» : Facts := { date := 20020702, dispute := some .needsAccrual, tax := some .income, assessDate := some 20020702, noticeValid := some false, returned := some false }

/-- 2006두3803-1 (선고 20060825). 피고는 2001. 4. 4. 소득금액변동통지를 하였다가 2001. 12. 26. 소득금액을 0으로 정정하는 통지를 하고 징수처분을 직권취소한 뒤, 새 통지 없이 2003. 6. 2. 다시 징수고지하였다. 소득금액변동통지가 있어야 법인의 원천징수의무가 성립·확정되므로 적법한 통지가 없는 상태의 징수처분은 위법하다는 원심 결론을 지지하였다. 처분 뒤의 통지로  -/
def «2006두3803-1» : Facts := { date := 20030602, dispute := some .needsFixing, tax := some .withholding, noticeDate := some 20010404, ref := some 20030602, deemedNotice := some true, noticeValid := some false }

/-- 2005두50-1 (선고 20060908). 법인세는 사업연도 종료시에 납세의무가 성립하므로 사업연도 진행 중 세법이 개정되어도 종료시의 법으로 납세의무의 범위가 정해진다. 1996. 12. 31. 개정·시행된 구 법인세법 시행령 제37조의2 제1항 제5호를 1996 사업연도분에 적용한 부과처분은 소급과세가 아니라는 원심을 지지하였다. -/
def «2005두50-1» : Facts := { date := 20060908, dispute := some .lawApplies, tax := some .corp, periodEnd := some 19961231, ref := some 19961231, returned := some false }

/-- 2006두187-2 (선고 20080424). 귀속자의 종합소득세 납세의무는 법인에 대한 통지서 송달 여부와 상관없이 소득이 귀속된 과세기간 종료시에 성립하므로, 법인에 통지서가 송달되지 않았더라도 귀속자인 원고에 대한 부과처분이 정당하다는 원심을 지지하였다. -/
def «2006두187-2» : Facts := { date := 20080424, dispute := some .needsAccrual, tax := some .income, noticeValid := some false, returned := some false }

/-- 2006두17390-1 (선고 20090514). 국세기본법 제22조의2 시행 이후에도 당초 신고나 결정은 증액경정처분에 흡수되어 독립한 존재가치를 잃으므로 증액경정처분만이 심판대상이고, 납세의무자는 그 소송에서 당초 신고나 결정에 대한 위법사유도 함께 주장할 수 있다고 보아 같은 취지의 원심을 지지하였다(피고 상고기각). -/
def «2006두17390-1» : Facts := { date := 20090514, dispute := some .corrGrounds, tax := some .income, corr := some .increase }

/-- 2008두17134-2 (선고 20090514). 제22조의2 시행 이후에도 당초 결정은 증액경정처분에 흡수되어 증액경정처분만이 심판대상이므로, 2005. 8. 1.자 부과처분의 취소를 구하는 부분은 2007. 2. 1.자 증액경정처분에 흡수되어 독립한 존재가치를 잃은 처분을 대상으로 한 것이어서 부적법하다는 원심을 지지하였다. -/
def «2008두17134-2» : Facts := { date := 20070201, dispute := some .corrTarget, tax := some .corp, assessDate := some 20050801, returned := some false, corr := some .increase, target := some .original }

/-- 2008두22280-1 (선고 20110414). 증액경정처분 소송에서 당초분 위법사유도 주장할 수 있으나, 확정된 당초 신고나 결정의 세액은 취소를 구할 수 없고 증액된 세액을 한도로만 취소를 구할 수 있다. 제22조의2 제1항은 지방세에도 준용된다. 당초처분일부터 90일 내 불복하지 않아 불가쟁력이 생긴 뒤 증액경정이 있었으므로 당초처분세액의 취소를 구하는 부분은 부적법하다는 원심을 지지하였다. -/
def «2008두22280-1» : Facts := { date := 20050610, dispute := some .corrAmount, objectionExpired := some true, corr := some .increase }

/-- 2009두22850-1 (선고 20110929). 예정신고납부세액을 예정신고기한까지 납부하지 않으면 확정신고기한 전이라도 미납세액을 징수할 수 있으므로, 확정신고기한 전에 한 납세고지가 적법하다는 원심을 지지하였다. -/
def «2009두22850-1» : Facts := { date := 20110929, dispute := some .needsFixing, tax := some .capitalGains, periodEnd := some 20080131, returnDate := some 20080131, returned := some true }

/-- 2009두22850-2 (선고 20110929). 예정신고와 같은 내용으로 확정신고를 하면 예정신고로 잠정 확정된 과세표준과 세액은 확정신고에 흡수되어 소멸하지 않고 그대로 유지되므로 예정신고를 기초로 한 징수처분도 효력을 잃지 않는다. 자진납부세액만 달리한 확정신고는 같은 내용의 신고라는 원심을 지지하였다. -/
def «2009두22850-2» : Facts := { date := 20110929, dispute := some .needsFixing, tax := some .capitalGains, periodEnd := some 20080131, returnDate := some 20080131, returned := some true }

/-- 2010두3428-1 (선고 20111208). 부가가치세는 신고하는 때 확정되고 신고에서 예정신고가 제외되지 않으며 예정신고한 세액은 징수절차로 나아갈 수 있으므로 예정신고를 한 때 그 세액의 납세의무가 확정된다. 양도일 전 예정신고로 확정된 부가가치세에 양수인은 제2차 납세의무를 진다고 보아, 확정신고가 없어 확정되지 않았다고 본 원심을 파기환송하였다. -/
def «2010두3428-1» : Facts := { date := 20080508, dispute := some .transferee, tax := some .vat, periodEnd := some 20070930, returnDate := some 20071024, ref := some 20071115, returned := some true }

/-- 2010두3428-2 (선고 20111208). 가산세 납세의무는 가산세 부과처분이 이루어진 2007. 12. 5. 확정되었으므로 그 전인 2007. 11. 15. 사업을 양수한 원고는 가산세에 제2차 납세의무를 지지 않고, 이 부분 처분은 무효라고 보았다(이 부분 피고 상고기각). -/
def «2010두3428-2» : Facts := { date := 20080508, dispute := some .transferee, tax := some .penalty, periodEnd := some 20070930, assessDate := some 20071205, ref := some 20071115, returned := some false }

/-- 2010두3428-3 (선고 20111208). 가산금 및 중가산금은 납부고지에서 정한 납부기한인 2007. 12. 31.이 경과한 뒤에 비로소 발생하여 확정되었으므로 그 전에 사업을 양수한 원고는 제2차 납세의무를 지지 않고, 이 부분 처분은 무효라고 보았다. -/
def «2010두3428-3» : Facts := { date := 20080508, dispute := some .transferee, tax := some .surcharge, eventDate := some 20080101, ref := some 20071115 }

/-- 2009두14439-1 (선고 20120126). 소득금액변동통지로 원천징수 소득세 납세의무가 성립·확정되고 통지는 항고소송 대상이며, 그 뒤의 납세고지는 확정된 세액의 징수처분이므로 통지의 하자는 당연무효가 아닌 한 징수처분에 승계되지 않는다. 원고가 통지에 불복기간 내 다투지 않고 징수처분 고유의 하자 없이 통지의 내용만 다투며 그 사유가 당연무효 사유도 아니어서 징수처분이 위법하지 않다는 원심을 지지 -/
def «2009두14439-1» : Facts := { date := 20070301, dispute := some .contestInCollection, tax := some .withholding, noticeDate := some 20060801, deemedNotice := some true, noticeValid := some true, priorVoid := some false }

/-- 2010두27523-1 (선고 20120322). 채무자회생법 제179조 제9호의 납부기한은 지정납부기한이 아니라 법정납부기한이다(전원합의체 다수의견). 각 부가가치세의 법정납부기한(2004. 1. 25., 2005. 1. 25., 2005. 7. 25.)이 개시결정일 전에 모두 지났으므로 회생채권이고, 회생채권으로 신고하지 않아 실권·면책된 이상 부과처분은 위법하다는 원심을 지지하였다. -/
def «2010두27523-1» : Facts := { date := 20090408, dispute := some .insolvency, tax := some .vat, periodEnd := some 20050630, assessDate := some 20090408, ref := some 20070109, legalDue := some 20050725, returned := some false, claimFiled := some false }

/-- 2011두4855-1 (선고 20120329). 당초 신고세액은 증액경정처분에 흡수되어 그 일부를 이루므로 증액분이 감액경정으로 취소되어도 증액경정처분이 없어지지 않는다. 다만 2002 사업연도분은 법정신고기한 2003. 3. 31.부터 2년의 경정청구기간이 지난 뒤 증액경정이 있었으므로 당초 신고세액 범위에서는 취소를 구할 수 없어 소 각하 결론이 정당하다고 보았다. -/
def «2011두4855-1» : Facts := { date := 20061205, dispute := some .corrAmount, tax := some .corp, periodEnd := some 20021231, returned := some true, claimExpired := some true, corr := some .increase }

/-- 2011두4855-2 (선고 20120329). 2004 사업연도분은 법정신고기한 2005. 3. 31.부터 경정청구기간이 지나기 전에 증액경정처분이 있었으므로 증액된 세액뿐 아니라 당초 신고한 세액에 대해서도 취소를 구할 수 있다. 증액경정처분이 제1차 감액경정으로 취소되어 존재하지 않는다며 소를 각하한 원심을 파기환송하였다. -/
def «2011두4855-2» : Facts := { date := 20061205, dispute := some .corrAmount, tax := some .corp, periodEnd := some 20041231, returned := some true, claimExpired := some false, corr := some .increase }

/-- 2009두5510-1 (선고 20120413). 법인이 신고하면서 소득처분한 금액은 신고기일에 지급한 것으로 의제되어 그때 원천징수 납세의무가 성립·확정된다. 그 뒤 과세관청이 소득처분을 경정하여 전체로 소득처분금액이 줄었으면 그 통지는 법인에 불이익한 처분이 아니어서 취소를 구할 이익이 없다고 보아 소가 부적법하다는 원심 결론을 지지하였다. -/
def «2009두5510-1» : Facts := { date := 20060307, dispute := some .incomeNotice, tax := some .withholding, noticeDate := some 20050408, deemedNotice := some true, noticeValid := some true, toCorp := some true, plaintiffIsCorp := some true, netIncrease := some false }

/-- 2012두27954-2 (선고 20130426). 귀속자의 원천납세의무는 법인에 대한 통지와 상관없이 소득이 귀속된 과세기간 종료시에 성립하고 귀속자는 자신에 대한 부과처분에 직접 불복할 수 있으므로, 법인에 대한 통지는 귀속자의 법률상 지위에 영향이 없어 귀속자는 그 취소를 구할 법률상 이익이 없다는 원심을 지지하였다. -/
def «2012두27954-2» : Facts := { date := 20130426, dispute := some .incomeNotice, tax := some .withholding, deemedNotice := some true, toCorp := some true, plaintiffIsCorp := some false }

/-- 2011두7311-1 (선고 20130711). 두 징수처분은 납세고지의 대상이 된 양도 주식이 달라 납세의무의 단위를 달리하는 별개의 처분이므로 당초처분과 증액경정처분의 법리가 적용되지 않고, 선행 처분이 후행 처분에 흡수되지 않는다. 흡수를 전제로 선행 처분의 위법 여부를 따로 판단하지 않고 후행 처분의 제소요건도 살피지 않은 원심을 파기환송하였다. -/
def «2011두7311-1» : Facts := { date := 20080514, dispute := some .corrTarget, tax := some .withholding, paid := some true, deemedNotice := some false, corr := some .separate, target := some .original }

/-- 2010두4599-2 (선고 20131031). 증액경정처분이 있으면 당초 처분은 흡수되어 소멸하고 증액경정처분만이 대상이며 차액만 추가 고지한 경우에도 같다. 2001. 8. 1.자 증액경정처분은 2002. 3. 25.자 부과처분에 흡수되어 그 일부를 이루므로 2002. 3. 25.자 처분만이 취소소송의 대상이고, 2001. 8. 1.자 추가 고지 세액을 징수할 수 없다는 원고의 예비적 주장은 받아들일 -/
def «2010두4599-2» : Facts := { date := 20020325, dispute := some .corrTarget, tax := some .corp, periodEnd := some 20001231, assessDate := some 20010801, returned := some false, corr := some .increase, target := some .original }

/-- 2012두12822-1 (선고 20140626). 당초 처분에 불가쟁력이 생기려면 불복기간과 경정청구기간이 모두 지나야 한다. 당초 처분은 원고들이 신고한 과세표준과 세액을 그대로 부과한 것이고 법정신고기한부터 3년의 경정청구기간이 지나기 전에 증액경정처분이 있었으므로 당초 처분 세액에 대해서도 취소를 구할 수 있다고 보아, 불복기간 경과만으로 부적법하다고 한 원심을 파기환송하였다. -/
def «2012두12822-1» : Facts := { date := 20090408, dispute := some .corrAmount, tax := some .govAssessed, assessDate := some 20080901, returned := some true, objectionExpired := some true, claimExpired := some false, corr := some .increase }

/-- 2011두14227-2 (선고 20140724). 귀속자의 원천납세의무는 통지와 무관하게 성립하고 귀속자는 부과처분 취소소송이나 경정청구로 다툴 수 있으므로, 귀속자에 대한 소득금액변동통지는 귀속자의 법률상 지위에 직접 변동을 가져오지 않아 처분이 아니라는 원심을 지지하였다. -/
def «2011두14227-2» : Facts := { date := 20140724, dispute := some .incomeNotice, tax := some .income, toCorp := some false, plaintiffIsCorp := some false }

theorem «2000두8608-2_ok» : calibrated «2000두8608-2» = lawful := by decide
theorem «2003두8180-1_ok» : calibrated «2003두8180-1» = lawful := by decide
theorem «2003두8814-1_ok» : calibrated «2003두8814-1» = unlawful := by decide
theorem «2002두1878-2_ok» : calibrated «2002두1878-2» = unlawful := by decide
theorem «2004두4604-4_ok» : calibrated «2004두4604-4» = lawful := by decide
theorem «2004두9944-2_ok» : calibrated «2004두9944-2» = lawful := by decide
theorem «2006두3803-1_ok» : calibrated «2006두3803-1» = unlawful := by decide
theorem «2005두50-1_ok» : calibrated «2005두50-1» = lawful := by decide
theorem «2006두187-2_ok» : calibrated «2006두187-2» = lawful := by decide
theorem «2006두17390-1_ok» : calibrated «2006두17390-1» = unlawful := by decide
theorem «2008두17134-2_ok» : calibrated «2008두17134-2» = lawful := by decide
theorem «2008두22280-1_ok» : calibrated «2008두22280-1» = lawful := by decide
theorem «2009두22850-1_ok» : calibrated «2009두22850-1» = lawful := by decide
theorem «2009두22850-2_ok» : calibrated «2009두22850-2» = lawful := by decide
theorem «2010두3428-1_ok» : calibrated «2010두3428-1» = lawful := by decide
theorem «2010두3428-2_ok» : calibrated «2010두3428-2» = unlawful := by decide
theorem «2010두3428-3_ok» : calibrated «2010두3428-3» = unlawful := by decide
theorem «2009두14439-1_ok» : calibrated «2009두14439-1» = lawful := by decide
theorem «2010두27523-1_ok» : calibrated «2010두27523-1» = unlawful := by decide
theorem «2011두4855-1_ok» : calibrated «2011두4855-1» = lawful := by decide
theorem «2011두4855-2_ok» : calibrated «2011두4855-2» = unlawful := by decide
theorem «2009두5510-1_ok» : calibrated «2009두5510-1» = lawful := by decide
theorem «2012두27954-2_ok» : calibrated «2012두27954-2» = lawful := by decide
theorem «2011두7311-1_ok» : calibrated «2011두7311-1» = unlawful := by decide
theorem «2010두4599-2_ok» : calibrated «2010두4599-2» = lawful := by decide
theorem «2012두12822-1_ok» : calibrated «2012두12822-1» = unlawful := by decide
theorem «2011두14227-2_ok» : calibrated «2011두14227-2» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2000두8608-2_literal» : literal «2000두8608-2» = lawful := by decide
theorem «2003두8180-1_literal» : literal «2003두8180-1» = lawful := by decide
theorem «2003두8814-1_literal» : literal «2003두8814-1» = unlawful := by decide
theorem «2002두1878-2_literal_fails» : literal «2002두1878-2» ≠ unlawful := by decide
theorem «2004두4604-4_literal» : literal «2004두4604-4» = lawful := by decide
theorem «2004두9944-2_literal» : literal «2004두9944-2» = lawful := by decide
theorem «2006두3803-1_literal» : literal «2006두3803-1» = unlawful := by decide
theorem «2005두50-1_literal» : literal «2005두50-1» = lawful := by decide
theorem «2006두187-2_literal» : literal «2006두187-2» = lawful := by decide
theorem «2006두17390-1_literal_fails» : literal «2006두17390-1» ≠ unlawful := by decide
theorem «2008두17134-2_literal_fails» : literal «2008두17134-2» ≠ lawful := by decide
theorem «2008두22280-1_literal» : literal «2008두22280-1» = lawful := by decide
theorem «2009두22850-1_literal» : literal «2009두22850-1» = lawful := by decide
theorem «2009두22850-2_literal» : literal «2009두22850-2» = lawful := by decide
theorem «2010두3428-1_literal» : literal «2010두3428-1» = lawful := by decide
theorem «2010두3428-2_literal» : literal «2010두3428-2» = unlawful := by decide
theorem «2010두3428-3_literal_fails» : literal «2010두3428-3» ≠ unlawful := by decide
theorem «2009두14439-1_literal_fails» : literal «2009두14439-1» ≠ lawful := by decide
theorem «2010두27523-1_literal» : literal «2010두27523-1» = unlawful := by decide
theorem «2011두4855-1_literal» : literal «2011두4855-1» = lawful := by decide
theorem «2011두4855-2_literal_fails» : literal «2011두4855-2» ≠ unlawful := by decide
theorem «2009두5510-1_literal» : literal «2009두5510-1» = lawful := by decide
theorem «2012두27954-2_literal» : literal «2012두27954-2» = lawful := by decide
theorem «2011두7311-1_literal» : literal «2011두7311-1» = unlawful := by decide
theorem «2010두4599-2_literal_fails» : literal «2010두4599-2» ≠ lawful := by decide
theorem «2012두12822-1_literal_fails» : literal «2012두12822-1» ≠ unlawful := by decide
theorem «2011두14227-2_literal» : literal «2011두14227-2» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2000두8608-2", «2000두8608-2», lawful),
  ("2003두8180-1", «2003두8180-1», lawful),
  ("2003두8814-1", «2003두8814-1», unlawful),
  ("2002두1878-2", «2002두1878-2», unlawful),
  ("2004두4604-4", «2004두4604-4», lawful),
  ("2004두9944-2", «2004두9944-2», lawful),
  ("2006두3803-1", «2006두3803-1», unlawful),
  ("2005두50-1", «2005두50-1», lawful),
  ("2006두187-2", «2006두187-2», lawful),
  ("2006두17390-1", «2006두17390-1», unlawful),
  ("2008두17134-2", «2008두17134-2», lawful),
  ("2008두22280-1", «2008두22280-1», lawful),
  ("2009두22850-1", «2009두22850-1», lawful),
  ("2009두22850-2", «2009두22850-2», lawful),
  ("2010두3428-1", «2010두3428-1», lawful),
  ("2010두3428-2", «2010두3428-2», unlawful),
  ("2010두3428-3", «2010두3428-3», unlawful),
  ("2009두14439-1", «2009두14439-1», lawful),
  ("2010두27523-1", «2010두27523-1», unlawful),
  ("2011두4855-1", «2011두4855-1», lawful),
  ("2011두4855-2", «2011두4855-2», unlawful),
  ("2009두5510-1", «2009두5510-1», lawful),
  ("2012두27954-2", «2012두27954-2», lawful),
  ("2011두7311-1", «2011두7311-1», unlawful),
  ("2010두4599-2", «2010두4599-2», lawful),
  ("2012두12822-1", «2012두12822-1», unlawful),
  ("2011두14227-2", «2011두14227-2», lawful)
]

end VJK.NTS.Correction.Calibration
