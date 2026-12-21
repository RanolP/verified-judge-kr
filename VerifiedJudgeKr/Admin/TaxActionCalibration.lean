import VerifiedJudgeKr.Admin.TaxAction

/-!
# 조세소송의 대상 보정용 판례 (2000~2014년 선고)

`scripts/adm19/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Admin.TaxAction.Calibration

open Verdict

/-- 98두16149-1 (선고 20000908). 피고가 1995. 6. 30. 1994년 귀속 종합소득세 부과처분을 한 뒤 1996. 8. 16. 같은 귀속연도 과세표준과 세액을 증액결정하여 고지한 사실이 인정된다. 당초 처분은 증액경정처분에 흡수되어 소멸하였으므로 그 취소를 구하는 부분은 부적법하다고 직권으로 판단하여, 본안 판단을 한 원심을 파기하고 소를 각하하였다. -/
def «98두16149-1» : Facts := { date := 19950630, act := some .assessment, laterIncrease := some true, separateUnit := some false }

/-- 98두892-1 (선고 20011109). 납세고지서의 총세액은 징수세액의 표시일 뿐이고 원고들 각자에 대한 부과처분은 연대납세의무자별 고지세액 명세서에 적힌 각 세액 부분이다. 그 부분을 제외한 나머지 부분의 처분은 아예 존재하지 않으므로 그 취소를 구하는 소는 소송요건을 결하여 각하하였어야 한다고 직권으로 판단하고, 처분이 존재한다는 전제에서 본안 판단을 한 원심을 파기하였다. -/
def «98두892-1» : Facts := { date := 20011109, act := some .assessment, actExists := some false }

/-- 2000두10083-1 (선고 20011227). 양도차익예정결정 뒤 그 과세대상을 포함한 같은 과세연도 과세대상 전체에 대하여 한 양도소득세 부과처분은 증액경정에 해당한다. 예정결정은 1998. 1. 4. 자 증액경정처분에 흡수되어 소멸하였으므로 그 취소를 구하는 부분은 부적법하다고 직권으로 판단하여, 본안 판단을 한 원심을 파기하고 소를 각하하였다. -/
def «2000두10083-1» : Facts := { date := 19961216, act := some .assessment, laterIncrease := some true, separateUnit := some false }

/-- 2000두6084-1 (선고 20020329). 원고가 1999. 2. 19. 동일한 내용의 압류해제신청을 다시 하자 피고가 1999. 2. 22. 압류해제가 불가능함은 이미 통보한 바와 같다고 회신하였다. 이 회신은 독립한 압류해제 거부처분으로 취소소송의 대상이 된다고 본 원심을 지지하였다. 압류해제신청은 국세징수법 제53조 제1항 제2호에 따라 세무서장이 해제하여야 하는 사유에 관한 신청이다. -/
def «2000두6084-1» : Facts := { date := 19990222, act := some .refusal, basis := some .statute }

/-- 2000두6657-1 (선고 20020924). 피고가 1998. 3. 26. 법인세 6,461,460원을 추가 고지(당초처분)한 뒤 소송 계속 중인 2000. 4. 24. 2,844,810원으로 감액경정하였다. 불복절차 계속 중의 감액경정은 제척기간이 지났어도 가능하므로 감액경정은 유효하고, 감액된 부분에 대한 취소청구는 소의 이익이 없게 된다고 하여 감액경정을 무효로 보고 당초처분 전부를 심판한 원심 -/
def «2000두6657-1» : Facts := { date := 19980326, act := some .assessment, laterDecrease := some true, partCancelled := some true }

/-- 2000두6657-2 (선고 20020924). 취소소송의 대상이 되는 것은 당초처분 중 감액경정처분에 의하여 취소되지 않고 남은 부분이라고 하였다. 대법원은 남은 부분에 관하여 면제세액 계산의 당부를 본안으로 판단하였다. -/
def «2000두6657-2» : Facts := { date := 19980326, act := some .assessment, laterDecrease := some true, partCancelled := some false }

/-- 2003두12721-1 (선고 20050610). 납세의무자의 당초 신고나 결정은 증액경정처분에 흡수되어 효력이 소멸하고, 납세의무자는 증액경정처분만을 쟁송의 대상으로 삼아 당초 신고·결정된 과세표준과 세액에 대하여도 함께 취소를 청구할 수 있다는 점은 원고 주장과 같다고 하였다. 그 위에서 본안을 판단하여 처분이 적법하다고 보고 상고를 기각하였다. -/
def «2003두12721-1» : Facts := { date := 20050610, act := some .increase }

/-- 2002두1878-1 (선고 20060420). 원고가 낸 서면은 국세청장에 대한 심사청구이고 감액경정을 청구한다는 취지가 없어 경정청구권을 행사한 것으로 볼 수 없으며, 피고가 의견서를 붙여 심사청구서를 송부한 것은 내부절차에 따른 의견 제시일 뿐 거부처분이 아니다. 경정거부처분 자체가 존재하지 않는다는 이유로 소를 각하한 제1심을 유지한 원심을 지지하였다. -/
def «2002두1878-1» : Facts := { date := 20060420, act := some .refusal, actExists := some false }

/-- 2002두1878-2 (선고 20060420). 원천징수의무자인 법인은 소득금액변동통지서를 받은 날에 소득을 지급한 것으로 의제되어 그때 원천징수하는 소득세의 납세의무가 성립·확정되고, 다음 달 10일까지 납부할 의무를 지며 불이행 시 가산세와 형사처벌을 받는다. 따라서 소득금액변동통지는 법인의 납세의무에 직접 영향을 미치는 처분이라고 하여 종전 판례를 변경하고, 처분이 아니라며 소를 각하한 원심을 파기 -/
def «2002두1878-2» : Facts := { date := 20060420, act := some .incomeNotice, dutyArises := some true, recipient := some .withholder }

/-- 2004두7993-3 (선고 20060511). 국세기본법이나 개별 세법에 명문 규정이 없는 이상 조리에 의한 경정청구권은 인정되지 않고, 세법에 근거하지 않은 경정청구를 거부하는 회신은 항고소송의 대상인 거부처분이 아니다. 직권으로 이 부분 청구가 부적법하다고 보아, 조리상 경정청구권을 전제로 본안 판단을 한 원심을 파기환송하였다. -/
def «2004두7993-3» : Facts := { date := 20060511, act := some .refusal, basis := some .absent }

/-- 2003두7651-2 (선고 20060512). 세법에 근거하지 않은 경정청구에 대한 거부 회신은 항고소송의 대상인 거부처분이 아니므로 경정청구거부처분 취소청구는 부적법하다. 직권으로 판단하여 본안 판단을 한 원심을 파기하고 제1심판결을 취소하여 이 부분 소를 각하하였다. -/
def «2003두7651-2» : Facts := { date := 20060512, act := some .refusal, basis := some .absent }

/-- 2006두17390-1 (선고 20090514). 국세기본법 제22조의2 시행 이후에도 증액경정처분이 있으면 당초 신고나 결정은 증액경정처분에 흡수되어 독립된 존재가치를 잃으므로 증액경정처분만이 항고소송의 심판대상이 되고, 그 소송에서 당초 신고나 결정의 위법사유도 함께 주장할 수 있다. 같은 취지에서 증액경정처분 취소소송에서 당초 신고 세액의 위법사유 주장을 받아들인 원심을 지지하였다. -/
def «2006두17390-1» : Facts := { date := 20090514, act := some .increase }

/-- 2008두17134-2 (선고 20090514). 국세기본법 제22조의2 시행 이후에도 당초 신고나 결정은 증액경정처분에 흡수되어 독립된 존재가치를 잃는다. 2005. 8. 1. 자 부과처분의 취소를 구하는 부분은 2007. 2. 1. 자 증액경정처분에 흡수된 처분을 대상으로 한 것이어서 부적법하다고 본 원심을 지지하였다. -/
def «2008두17134-2» : Facts := { date := 20050801, act := some .assessment, laterIncrease := some true, separateUnit := some false }

/-- 2007두18284-1 (선고 20100225). 세법에 근거하지 않은 경정청구를 거부하는 회신은 항고소송의 대상인 거부처분이 아니라고 본 원심을 지지하여 원고의 상고를 기각하였다. -/
def «2007두18284-1» : Facts := { date := 20100225, act := some .refusal, basis := some .absent }

/-- 2007두18284-2 (선고 20100225). 초과 징수·납부된 원천징수세액은 납부받는 순간 부당이득이 되고, 구 국세기본법 제51조·제52조는 환급청구권이 확정된 국세환급금에 대한 내부적 사무처리절차를 정한 것일 뿐이다. 국세환급결정이나 환급거부결정은 환급청구권의 존부나 범위에 직접 영향을 미치지 않아 처분이 아니라고 본 원심을 지지하였다. -/
def «2007두18284-2» : Facts := { date := 20100225, act := some .refundDecision, dutyArises := some false, internalStep := some true }

/-- 2009두23617-1 (선고 20110310). 세무조사결정이 있으면 납세의무자는 질문에 대답하고 검사를 수인하여야 할 법적 의무를 지고, 거부·기피하면 과태료에 처해지며, 과세처분에 앞서 다투게 하는 것이 분쟁의 조기 해결에 맞다. 세무조사결정은 납세의무자의 권리·의무에 직접 영향을 미치는 공권력의 행사로서 항고소송의 대상이 된다고 하여, 처분이 아니라며 소를 각하한 원심을 파기환송하였다. -/
def «2009두23617-1» : Facts := { date := 20110310, act := some .auditDecision, dutyArises := some true }

/-- 2010두25527-1 (선고 20110324). 1996. 12. 30. 국세기본법 개정으로 결손처분이 납세의무 소멸사유에서 빠지고 1999. 12. 28. 국세징수법 개정으로 취소사유가 확대된 뒤에는 결손처분은 체납처분절차의 종료, 그 취소는 종료된 체납처분절차를 다시 시작하는 행정절차의 의미만 가진다. 두 법이 모두 개정된 뒤에 한 결손처분의 취소는 공매처분을 위한 행정절차에 불과하여 행정처분이 아니 -/
def «2010두25527-1» : Facts := { date := 20110324, act := some .writeoffCancel, internalStep := some true, writeoffDate := some 20021224 }

/-- 2010두25527-2 (선고 20110324). 공매통지는 공매에서 체납자 등의 권리를 보호하기 위한 절차적 요건이어서 이를 하지 않거나 위법하면 공매처분이 위법하게 되지만, 공매통지 자체가 체납자의 법적 지위나 권리·의무에 직접 영향을 주는 처분은 아니다. 공매통지 무효확인 청구가 부적법하다는 원심을 지지하였다. -/
def «2010두25527-2» : Facts := { date := 20110324, act := some .auctionNotice, dutyArises := some false, internalStep := some true }

/-- 2010두25527-3 (선고 20110324). 결손처분의 취소는 결손처분으로 일단 소멸된 납세의무를 부활시켜 다시 체납처분을 가능하게 하는 행정처분이고 납세자는 다시 납세의 부담을 지게 된다고 하였다. 이 부분은 본안에서 취소 사유와 범위를 알리지 않은 절차상 흠으로 위법하다는 원심을 지지하였다(소 적법이 전제). -/
def «2010두25527-3» : Facts := { date := 20110324, act := some .writeoffCancel, dutyArises := some true, writeoffDate := some 19961231 }

/-- 2011두7311-1 (선고 20130711). 두 징수처분은 납세고지의 대상이 된 양도 주식이 서로 달라 납세의무의 단위를 달리하는 별개의 처분이므로 당초 처분과 증액경정처분에 관한 법리가 적용되지 않는다. 2007. 3. 6. 자 징수처분이 흡수되어 독립한 존재가치를 잃는다고 볼 수 없고 뒤의 처분만이 대상이 되는 것도 아니라고 하여, 흡수를 전제로 앞의 처분의 위법 여부를 따로 판단하지 않은 원심을 -/
def «2011두7311-1» : Facts := { date := 20070306, act := some .assessment, laterIncrease := some true, separateUnit := some true }

/-- 2012두7370-1 (선고 20140313). 원고가 2,329,773,416원을 신고·납부하였는데 피고가 수입금 귀속시기를 조정하여 805,892,032원으로 감액경정하고 환급세액을 고지하였고, 원고는 그 감액경정처분을 다투며 일부 취소를 구하였다. 감액경정처분은 당초 신고의 변경(세액의 일부 취소)일 뿐 독립한 과세처분이 아니어서 항고소송의 대상이 아니고, 남은 부분을 다투려면 당초 신고·납부한 세 -/
def «2012두7370-1» : Facts := { date := 20140313, act := some .decrease }

theorem «98두16149-1_ok» : calibrated «98두16149-1» = unlawful := by decide
theorem «98두892-1_ok» : calibrated «98두892-1» = unlawful := by decide
theorem «2000두10083-1_ok» : calibrated «2000두10083-1» = unlawful := by decide
theorem «2000두6084-1_ok» : calibrated «2000두6084-1» = lawful := by decide
theorem «2000두6657-1_ok» : calibrated «2000두6657-1» = unlawful := by decide
theorem «2000두6657-2_ok» : calibrated «2000두6657-2» = lawful := by decide
theorem «2003두12721-1_ok» : calibrated «2003두12721-1» = lawful := by decide
theorem «2002두1878-1_ok» : calibrated «2002두1878-1» = unlawful := by decide
theorem «2002두1878-2_ok» : calibrated «2002두1878-2» = lawful := by decide
theorem «2004두7993-3_ok» : calibrated «2004두7993-3» = unlawful := by decide
theorem «2003두7651-2_ok» : calibrated «2003두7651-2» = unlawful := by decide
theorem «2006두17390-1_ok» : calibrated «2006두17390-1» = lawful := by decide
theorem «2008두17134-2_ok» : calibrated «2008두17134-2» = unlawful := by decide
theorem «2007두18284-1_ok» : calibrated «2007두18284-1» = unlawful := by decide
theorem «2007두18284-2_ok» : calibrated «2007두18284-2» = unlawful := by decide
theorem «2009두23617-1_ok» : calibrated «2009두23617-1» = lawful := by decide
theorem «2010두25527-1_ok» : calibrated «2010두25527-1» = unlawful := by decide
theorem «2010두25527-2_ok» : calibrated «2010두25527-2» = unlawful := by decide
theorem «2010두25527-3_ok» : calibrated «2010두25527-3» = lawful := by decide
theorem «2011두7311-1_ok» : calibrated «2011두7311-1» = lawful := by decide
theorem «2012두7370-1_ok» : calibrated «2012두7370-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두16149-1_literal_fails» : literal «98두16149-1» ≠ unlawful := by decide
theorem «98두892-1_literal» : literal «98두892-1» = unlawful := by decide
theorem «2000두10083-1_literal_fails» : literal «2000두10083-1» ≠ unlawful := by decide
theorem «2000두6084-1_literal» : literal «2000두6084-1» = lawful := by decide
theorem «2000두6657-1_literal_fails» : literal «2000두6657-1» ≠ unlawful := by decide
theorem «2000두6657-2_literal» : literal «2000두6657-2» = lawful := by decide
theorem «2003두12721-1_literal» : literal «2003두12721-1» = lawful := by decide
theorem «2002두1878-1_literal» : literal «2002두1878-1» = unlawful := by decide
theorem «2002두1878-2_literal» : literal «2002두1878-2» = lawful := by decide
theorem «2004두7993-3_literal_fails» : literal «2004두7993-3» ≠ unlawful := by decide
theorem «2003두7651-2_literal_fails» : literal «2003두7651-2» ≠ unlawful := by decide
theorem «2006두17390-1_literal» : literal «2006두17390-1» = lawful := by decide
theorem «2008두17134-2_literal_fails» : literal «2008두17134-2» ≠ unlawful := by decide
theorem «2007두18284-1_literal_fails» : literal «2007두18284-1» ≠ unlawful := by decide
theorem «2007두18284-2_literal_fails» : literal «2007두18284-2» ≠ unlawful := by decide
theorem «2009두23617-1_literal» : literal «2009두23617-1» = lawful := by decide
theorem «2010두25527-1_literal_fails» : literal «2010두25527-1» ≠ unlawful := by decide
theorem «2010두25527-2_literal_fails» : literal «2010두25527-2» ≠ unlawful := by decide
theorem «2010두25527-3_literal» : literal «2010두25527-3» = lawful := by decide
theorem «2011두7311-1_literal» : literal «2011두7311-1» = lawful := by decide
theorem «2012두7370-1_literal_fails» : literal «2012두7370-1» ≠ unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두16149-1", «98두16149-1», unlawful),
  ("98두892-1", «98두892-1», unlawful),
  ("2000두10083-1", «2000두10083-1», unlawful),
  ("2000두6084-1", «2000두6084-1», lawful),
  ("2000두6657-1", «2000두6657-1», unlawful),
  ("2000두6657-2", «2000두6657-2», lawful),
  ("2003두12721-1", «2003두12721-1», lawful),
  ("2002두1878-1", «2002두1878-1», unlawful),
  ("2002두1878-2", «2002두1878-2», lawful),
  ("2004두7993-3", «2004두7993-3», unlawful),
  ("2003두7651-2", «2003두7651-2», unlawful),
  ("2006두17390-1", «2006두17390-1», lawful),
  ("2008두17134-2", «2008두17134-2», unlawful),
  ("2007두18284-1", «2007두18284-1», unlawful),
  ("2007두18284-2", «2007두18284-2», unlawful),
  ("2009두23617-1", «2009두23617-1», lawful),
  ("2010두25527-1", «2010두25527-1», unlawful),
  ("2010두25527-2", «2010두25527-2», unlawful),
  ("2010두25527-3", «2010두25527-3», lawful),
  ("2011두7311-1", «2011두7311-1», lawful),
  ("2012두7370-1", «2012두7370-1», unlawful)
]

end VJK.Admin.TaxAction.Calibration
