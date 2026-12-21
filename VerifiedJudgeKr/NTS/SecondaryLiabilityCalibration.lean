import VerifiedJudgeKr.NTS.SecondaryLiability

/-!
# 제2차 납세의무 보정용 판례 (2000~2014년 선고)

`scripts/nts39/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.SecondaryLiability.Calibration

open Verdict

/-- 99두9346-1 (선고 20000114). 원고가 소외 회사 발행주식총수의 70%를 소유하면서 경영에 관여하여 사실상 지배하였으므로 (나)목의 '법인의 경영을 사실상 지배하는 자'에 해당한다는 원심 판단을 정당하다고 지지하였다. 명목상 과점주주라도 당연무효는 아니라는 원심의 가정적 판단은 결과에 영향 없다고 보았다. -/
def «99두9346-1» : Facts := { date := 20000114, kind := .shareholder, ownRatio := some 7000, nominalOnly := some false, actualControl := some true, groupRatio := some 7000 }

/-- 2000두1850-1 (선고 20020315). 원고와 배우자 소유 주식 중 5,100주(51%)를 납세의무 성립일 전인 1996. 3. 8. 소외 2에게 실질 양도하고 주주명부 명의개서까지 마쳤으므로, 주식변동상황명세서에 변동이 기재되지 않았더라도 원고는 과점주주가 아니라는 원심 판단을 지지하였다. 양도 후 주주명부상 원고는 10,000주 중 3,000주를 보유(판결문상 비율 미기재, 계산상 30%)하 -/
def «2000두1850-1» : Facts := { date := 20020315, kind := .shareholder, nominalOnly := some false, actualControl := some false, shareholderAtDate := some true, groupRatio := some 3000, ownRatio := some 3000 }

/-- 2000두4095-1 (선고 20020614). 원심은 주된 자산을 법률행위가 아닌 임의경매로 취득하였고 나머지는 일부 양수에 불과하다며 사업양수를 부정하였으나, 대법원은 인수 경위·내용(경매 3일 전 설립, 다음날 나머지 자산·영업권·채무 인수 계약, 경매 실패시 무효 약정, 승계신고, 직원 105명 재고용)에 비추어 포괄적 승계로 보아 원심을 파기환송하였다. 지방세 사건이나 국세기본법 제41조가 참조 -/
def «2000두4095-1» : Facts := { date := 20020614, kind := .transferee, transferOk := some true }

/-- 2001두5354-1 (선고 20030708). 원심은 성립일 2일 전에 과점주주가 되었고 경남모직이 부도·회사정리신청 상태였다는 이유로 실질적 권리 행사를 부정하였으나, 대법원은 권리 행사는 현실적 실적이 아니라 행사할 수 있는 지위로 족하고 부도 등은 사실상 장애에 불과하다며, 증여가 유효하여 성립일 현재 53%를 소유하였다면 특별한 사정이 없는 한 실질적 권리 행사 지위에 있다고 보아 파기환송하였다 -/
def «2001두5354-1» : Facts := { date := 19971231, kind := .shareholder, ownRatio := some 5300, nominalOnly := some false, actualControl := some true, shareholderAtDate := some true, groupRatio := some 5300 }

/-- 2002두4723-1 (선고 20030926). 원고는 설립시 60%를 출자(자기 명의 53%, 처 명의 6%, 타인 명의 1%)하고 9% 양도 후 1995. 5. 9. 20%를 양도할 때까지 51%의 실질 소유자로서 대표이사 선임·주식 처분 등 권리를 실질적으로 행사하였으므로 제2차 납세의무를 진다는 원심 판단을 지지하였다. 주된 납세의무 성립일은 판결문에 특정되지 않았다. -/
def «2002두4723-1» : Facts := { date := 20030926, kind := .shareholder, ownRatio := some 5100, nominalOnly := some false, actualControl := some true, groupRatio := some 5100 }

/-- 2003두1615-1 (선고 20040709). 남편 소외 1이 총 발행주식 50,000주 중 62%(32,000주)에 관한 권리를 실질적으로 행사하는 자이고, 원고는 그 배우자로서 주주명부상 6,000주(12%)를 소유한 과점주주집단의 일원이며 행사권한을 남편에게 위임하였을 뿐이므로 소유지분에 따라 제2차 납세의무를 진다는 원심 판단을 지지하였다. group_ratio 62는 남편이 실질적으로 행사하는 -/
def «2003두1615-1» : Facts := { date := 20040709, kind := .shareholder, groupRatio := some 6200, ownRatio := some 1200, listed := some false, nominalOnly := some false, actualControl := some true, related := some true }

/-- 2003두13083-1 (선고 20050415). 1998년 2기 부가가치세의 납부기한이 1999. 3. 31.이므로 제2차 납세의무는 개정법 시행일 1999. 1. 1. 이후 성립하여 과점주주 책임을 지분비율로 제한하는 개정 국세기본법이 적용된다는 원심 판단을 지지하고 피고 상고를 기각하였다. 제2차 납세의무 자체는 성립하되 그 범위가 지분비율 한도로 제한된다는 취지이다. law_explicit에는 판결 -/
def «2003두13083-1» : Facts := { date := 20050415, kind := .shareholder }

/-- 2004두3656-2 (선고 20051125). 원고가 양도 주장 후에도 대표이사로 등재되고 인감을 보관하였으며 진술이 일치하지 않는 점 등으로 양도 주장을 배척하고 원고등이 51% 이상 주식에 관한 권리를 실질적으로 행사한 과점주주라고 본 원심 판단을 지지하였다. 납세의무 성립일은 1997. 12. 31. 및 1998. 6. 30.이며, group_ratio 100은 판결문의 35%+30%+35%의 합 -/
def «2004두3656-2» : Facts := { date := 19971231, kind := .shareholder, groupRatio := some 10000, ownRatio := some 3500, listed := some false, nominalOnly := some false, actualControl := some true, related := some true, shareholderAtDate := some true }

/-- 2004두3656-3 (선고 20051125). 주된 부가가치세의 납부기한이 1999. 7. 15.이므로 제2차 납세의무는 개정법 시행 후 성립하여 개정 국세기본법이 적용되고, 원고등의 책임은 각 소유주식 비율에 따른 금액으로 제한된다고 보아, 개정 전 법을 적용해 체납액 전부 책임을 인정한 원심을 파기환송하였다. -/
def «2004두3656-3» : Facts := { date := 19971231, kind := .shareholder, groupRatio := some 10000, ownRatio := some 3500, listed := some false, related := some true, nominalOnly := some false, actualControl := some true, shareholderAtDate := some true }

/-- 2005두8498-1 (선고 20061222). 주된 부가가치세·법인세의 납부기한이 2000. 1. 30.이므로 제2차 납세의무는 개정법 시행 후 성립하여 개정 국세기본법이 적용되며, 원고의 책임은 제39조 제1항 단서에 따라 소유주식 비율에 따른 금액으로 제한된다고 하였다. 개정 전 법을 적용한 원심의 법령적용을 잘못이라 하였다. -/
def «2005두8498-1» : Facts := { date := 20061222, kind := .shareholder, ownRatio := some 4900, related := some true, groupRatio := some 10000, actualControl := some true, shareholderAtDate := some true }

/-- 2005두8498-2 (선고 20061222). 원심은 원고 혼자 49%에 관한 권리만 행사하였다며 (가)목 해당을 부정하였으나, 대법원은 원고가 특수관계인인 남편과 더불어 51% 이상의 주식에 관한 권리를 실질적으로 행사하는 자이므로 원고 단독 비율이 51%에 미달하는 것과 상관없이 (가)목의 제2차 납세의무자에 해당한다며 파기환송하였다. group_ratio 100은 원고 49%와 남편 실질소유 51 -/
def «2005두8498-2» : Facts := { date := 20061222, kind := .shareholder, groupRatio := some 10000, ownRatio := some 4900, nominalOnly := some false, actualControl := some true, related := some true, shareholderAtDate := some true }

/-- 2008두983-1 (선고 20080911). 명의도용·명의상 주주 주장을 배척하고, 원고·큰아버지·어머니가 국세기본법 시행령 제20조의 친족으로서 합계 68%를 보유하므로 과점주주에 해당한다는 원심 판단을 지지하였다. 관세 등에 관한 제2차 납세의무 사건이다. -/
def «2008두983-1» : Facts := { date := 20080911, kind := .shareholder, groupRatio := some 6800, ownRatio := some 1700, nominalOnly := some false, related := some true }

/-- 2008두983-2 (선고 20080911). 원심은 주식이 없는 부친 소외 1이 (가)·(나)목 해당자이고 원고가 그와 생계를 같이하는 직계비속이라며 (다)목을 적용하였으나, 대법원은 (다)목의 (가)·(나)목 해당자는 과점주주여야 한다며 그 법리오해를 지적하였다. 다만 원고와 친족들이 이사·대표이사로 등재되고 급여 등을 받은 사실 등에 비추어 자신들의 주식에 관한 권리를 실질적으로 행사할 지위에 있 -/
def «2008두983-2» : Facts := { date := 20080911, kind := .shareholder, groupRatio := some 6800, ownRatio := some 1700, nominalOnly := some false, actualControl := some true, related := some true }

/-- 2009두7578-1 (선고 20100225). 원심은 원고들(부자, 합계 60% 명의자)이 인감 제공 등으로 자발적으로 주주 지위를 얻고 권한을 소외 2(원고들의 숙부·형)에게 위임하였을 뿐이라며 제2차 납세의무를 인정하였으나, 대법원은 소외 2가 주식을 실질 소유하며 회사를 단독 지배·운영하였고 원고들은 명의만 대여한 형식상 주주에 불과하며 상호변경 후 영업재개 사실도 몰라 권리를 실질적으로 행사할  -/
def «2009두7578-1» : Facts := { date := 20100225, kind := .shareholder, groupRatio := some 6000, listed := some false, nominalOnly := some true, actualControl := some false, related := some true }

/-- 2009두13436-2 (선고 20110127). 원고들과 소외 1, 2(원고 1 40%, 원고 2 30%, 소외 1 20%, 소외 2 10%, 합계 100%)가 2003. 8. 11. 주식 전부를 소외 4 등에게 실질 양도하고 주주명부 명의개서, 임원 사임, 사업자등록 대표자 변경까지 마쳤으므로, 주식등변동상황명세서를 제출하지 않았더라도 그 후 성립한 납세의무에 관하여 과점주주가 아니라는 원심 판단을 지 -/
def «2009두13436-2» : Facts := { date := 20110127, kind := .shareholder, nominalOnly := some false, actualControl := some false, shareholderAtDate := some false }

/-- 2010두3428-1 (선고 20111208). 양도인이 2007. 10. 24. 예정신고를 하여 부가가치세 납세의무가 확정된 후 2007. 11. 15. 원고가 영화관 사업을 포괄 양수하였으므로 원고는 부가가치세에 대하여 제2차 납세의무를 진다고 보아, 확정신고가 없어 확정되지 않았다고 본 원심을 파기환송하였다. -/
def «2010두3428-1» : Facts := { date := 20111208, kind := .transferee, transferOk := some true }

/-- 2010두3428-2 (선고 20111208). 납부불성실가산세는 2007. 12. 5. 부과처분으로, 가산금·중가산금은 납부기한 2007. 12. 31. 경과 후 확정되어 모두 양수일 이후 확정되었으므로 원고는 제2차 납세의무를 지지 않고 그 부분 처분은 하자가 중대·명백하여 무효라는 원심 결론을 지지하였다. -/
def «2010두3428-2» : Facts := { date := 20111208, kind := .transferee, transferOk := some true }

/-- 2011두19741-1 (선고 20111208). 원고가 명목상 주주에 불과하다는 상고이유는 원심의 사실인정을 다투는 것에 불과하다며 배척하였다. 피고는 원고의 출자지분 30% 내지 35%를 한도로 부과하였다(판결문 기재; 단일 비율이 아니어서 own_ratio는 기재하지 않음). -/
def «2011두19741-1» : Facts := { date := 20111208, kind := .shareholder, nominalOnly := some false }

/-- 2011두9287-1 (선고 20121226). 원고가 2006. 8. 24. 주식을 양도하고 명의개서를 마친 때부터 2008. 1. 7.경 양도계약 취소 합의시까지 양수인이 주주권을 행사하여 원고는 주주권을 행사할 지위에 있지 않았으므로, 성립일이 2007. 6. 30. 또는 2007. 12. 31.인 부가가치세 등에 대하여 과점주주로서 제2차 납세의무를 지지 않는다는 원심 판단을 지지하였다. -/
def «2011두9287-1» : Facts := { date := 20070630, kind := .shareholder, actualControl := some false, shareholderAtDate := some false }

theorem «99두9346-1_ok» : calibrated «99두9346-1» = liable := by decide
theorem «2000두1850-1_ok» : calibrated «2000두1850-1» = notLiable := by decide
theorem «2000두4095-1_ok» : calibrated «2000두4095-1» = liable := by decide
theorem «2001두5354-1_ok» : calibrated «2001두5354-1» = liable := by decide
theorem «2002두4723-1_ok» : calibrated «2002두4723-1» = liable := by decide
theorem «2003두1615-1_ok» : calibrated «2003두1615-1» = liable := by decide
theorem «2003두13083-1_ok» : calibrated «2003두13083-1» = liable := by decide
theorem «2004두3656-2_ok» : calibrated «2004두3656-2» = liable := by decide
theorem «2004두3656-3_ok» : calibrated «2004두3656-3» = liable := by decide
theorem «2005두8498-1_ok» : calibrated «2005두8498-1» = liable := by decide
theorem «2005두8498-2_ok» : calibrated «2005두8498-2» = liable := by decide
theorem «2008두983-1_ok» : calibrated «2008두983-1» = liable := by decide
theorem «2008두983-2_ok» : calibrated «2008두983-2» = liable := by decide
theorem «2009두7578-1_ok» : calibrated «2009두7578-1» = notLiable := by decide
theorem «2009두13436-2_ok» : calibrated «2009두13436-2» = notLiable := by decide
theorem «2010두3428-1_ok» : calibrated «2010두3428-1» = liable := by decide
theorem «2010두3428-2_fail» : calibrated «2010두3428-2» ≠ notLiable := by decide
theorem «2011두19741-1_ok» : calibrated «2011두19741-1» = liable := by decide
theorem «2011두9287-1_ok» : calibrated «2011두9287-1» = notLiable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «99두9346-1_literal» : literal «99두9346-1» = liable := by decide
theorem «2000두1850-1_literal» : literal «2000두1850-1» = notLiable := by decide
theorem «2000두4095-1_literal» : literal «2000두4095-1» = liable := by decide
theorem «2001두5354-1_literal» : literal «2001두5354-1» = liable := by decide
theorem «2002두4723-1_literal» : literal «2002두4723-1» = liable := by decide
theorem «2003두1615-1_literal» : literal «2003두1615-1» = liable := by decide
theorem «2003두13083-1_literal» : literal «2003두13083-1» = liable := by decide
theorem «2004두3656-2_literal» : literal «2004두3656-2» = liable := by decide
theorem «2004두3656-3_literal» : literal «2004두3656-3» = liable := by decide
theorem «2005두8498-1_literal» : literal «2005두8498-1» = liable := by decide
theorem «2005두8498-2_literal» : literal «2005두8498-2» = liable := by decide
theorem «2008두983-1_literal» : literal «2008두983-1» = liable := by decide
theorem «2008두983-2_literal» : literal «2008두983-2» = liable := by decide
theorem «2009두7578-1_literal» : literal «2009두7578-1» = notLiable := by decide
theorem «2009두13436-2_literal» : literal «2009두13436-2» = notLiable := by decide
theorem «2010두3428-1_literal» : literal «2010두3428-1» = liable := by decide
theorem «2010두3428-2_literal_fails» : literal «2010두3428-2» ≠ notLiable := by decide
theorem «2011두19741-1_literal» : literal «2011두19741-1» = liable := by decide
theorem «2011두9287-1_literal» : literal «2011두9287-1» = notLiable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("99두9346-1", «99두9346-1», liable),
  ("2000두1850-1", «2000두1850-1», notLiable),
  ("2000두4095-1", «2000두4095-1», liable),
  ("2001두5354-1", «2001두5354-1», liable),
  ("2002두4723-1", «2002두4723-1», liable),
  ("2003두1615-1", «2003두1615-1», liable),
  ("2003두13083-1", «2003두13083-1», liable),
  ("2004두3656-2", «2004두3656-2», liable),
  ("2004두3656-3", «2004두3656-3», liable),
  ("2005두8498-1", «2005두8498-1», liable),
  ("2005두8498-2", «2005두8498-2», liable),
  ("2008두983-1", «2008두983-1», liable),
  ("2008두983-2", «2008두983-2», liable),
  ("2009두7578-1", «2009두7578-1», notLiable),
  ("2009두13436-2", «2009두13436-2», notLiable),
  ("2010두3428-1", «2010두3428-1», liable),
  ("2010두3428-2", «2010두3428-2», notLiable),
  ("2011두19741-1", «2011두19741-1», liable),
  ("2011두9287-1", «2011두9287-1», notLiable)
]

end VJK.NTS.SecondaryLiability.Calibration
