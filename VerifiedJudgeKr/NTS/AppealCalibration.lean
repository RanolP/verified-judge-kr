import VerifiedJudgeKr.NTS.Appeal

/-!
# 조세 불복 전심절차·청구기간·제소기간 보정용 판례 (2000~2014년 선고)

`scripts/nts55/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Appeal.Calibration

open Verdict

/-- 99두9346-2 (선고 20000114). 이의신청 결정서는 수령권한을 위임받은 아파트 경비원이 수령한 1997. 4. 23. 적법하게 통지되었고, 그로부터 60일이 지난 1997. 7. 30. 제기된 심사청구는 부적법하다고 본 원심을 지지하였다. 대리인이 있어도 본인에게 송달한 것은 적법하고, 중풍후유증 통원 치료는 기한연장 사유인 '질병이 위중한 때'에 해당하지 않는다고 보았다. -/
def «99두9346-2» : Facts := { date := some 19970324, tax := some .national, objection := some true, review := some true, extCause := some false, claimBase := some 19970423, claimFiled := some 19970730 }

/-- 2000두1164-1 (선고 20000704). 과세처분의 상대방은 처분의 통지를 받은 날부터 청구기간을 계산하고, 묵시적으로 수령권한을 위임받은 아파트 경비원이 납세고지서를 수령한 1997. 1. 23.이 통지를 받은 날이다. 그로부터 60일이 지난 1997. 3. 25. 제기된 이의신청과 후속 심사청구·심판청구는 모두 부적법하므로 소도 적법한 전심절차를 거치지 않아 부적법하다고 하여, 본안전 항변을  -/
def «2000두1164-1» : Facts := { date := some 19970325, tax := some .national, objection := some true, review := some true, tribunal := some true, claimBase := some 19970123, claimFiled := some 19970325, disposed := some 19970115 }

/-- 98두18510-1 (선고 20000922). 납세의무자가 당초 처분 외에 증액경정처분에 대하여도 전심절차를 거쳤다면 제소기간은 그 증액경정처분에 대한 심판결정 통지 수령일부터 60일이다. 제2차 증액경정처분에 대한 심판결정 통지 수령일 1996. 11. 26.부터 60일이 지난 1997. 7. 22. 제기된 소는 부적법하다고 본 원심을 지지하였다. 원고들이 책임질 수 없는 사유로 불변기간을 지키지 못 -/
def «98두18510-1» : Facts := { date := some 19970722, tax := some .national, review := some true, tribunal := some true, suitBase := some 19961126, suitFiled := some 19970722, disposed := some 19951001 }

/-- 99두1557-3 (선고 20000926). 과세관청이 소송 계속 중인 1997. 6. 30. 종전 처분을 취소하고 1997. 7. 8. 같은 세액의 최종 처분을 하자 원고들이 최종 처분의 취소를 구하는 것으로 소를 변경하였다. 위법사유가 공통되고 당초 처분에 대하여 같은 사유로 전심절차를 적법하게 거쳤으므로 최종 처분에 대하여 전심절차를 거치지 않았어도 소는 적법하다고 하여 피고의 상고이유를 배척하 -/
def «99두1557-3» : Facts := { date := some 19970708, tax := some .national, review := some false, tribunal := some false, relatedExhausted := some true, commonGround := some true, disposed := some 19970708, relatedBy := some .self }

/-- 99두8039-1 (선고 20010327). 원고들에 대한 각 처분은 같은 사람이 신주 인수자금을 증여하였다는 점에서 공통될 뿐 증여금액, 과세관청, 처분일, 납세의무자, 처분내용이 다른 별개의 처분이다. 원고 1이 전심절차를 거쳤다고 하여 원고 2에 대한 처분의 사실관계와 법률문제를 판단할 기회를 주었다고 볼 수 없고 가혹하다고 볼 사정도 없으므로, 원고 2의 소를 각하한 원심을 지지하였다. -/
def «99두8039-1» : Facts := { tax := some .national, review := some false, tribunal := some false, relatedExhausted := some true, relatedBy := some .otherPerson }

/-- 99두8930-1 (선고 20010612). 동일한 법인소득에 근거한 법인세 부과처분과 갑종근로소득세 징수처분은 각기 독립한 별개의 처분이어서 법인세 처분에 대한 심사청구의 효력이 소득세 징수처분에 미치지 않고 중복하여 전심절차를 거칠 필요가 없는 경우도 아니다. 소득세 징수처분에 대하여 심사청구 없이 1992. 12. 11. 바로 심판청구를 한 것은 적법한 전심절차를 거치지 않은 것이라는 원심을 지 -/
def «99두8930-1» : Facts := { date := some 19921211, tax := some .national, review := some false, tribunal := some true, relatedExhausted := some true, relatedBy := some .self }

/-- 2000두2662-1 (선고 20010918). 필요적 전치를 정한 지방세법 제78조 제2항이 위헌결정으로 효력을 잃었으므로 지방세 처분은 이의신청·심사청구를 거치지 않거나 이의신청만 거치고도 취소소송을 제기할 수 있고, 이의신청만 거친 경우 제소기간은 이의신청 결정을 송달받은 날부터 90일이다. 1998. 7. 4. 이의신청 결정 통지를 받고 1998. 8. 25. 제기한 소는 적법하다고 하여, 뒤늦은 -/
def «2000두2662-1» : Facts := { date := some 19980506, tax := some .local, objection := some true, review := some true, claimBase := some 19980704, claimFiled := some 19980921, suitBase := some 19980704, suitFiled := some 19980825 }

/-- 2000두536-1 (선고 20011113). 구 국세기본법 제56조 제1항이 조세처분에 행정심판법 적용을 배제하므로 청구기간을 고지받지 못하였더라도 행정심판법의 180일이 아니라 처분 통지를 받은 날부터 60일의 심사청구기간이 적용된다. 통지를 받은 날부터 60일이 지난 뒤 제기한 심사청구는 부적법하고 그에 따라 소를 각하한 원심은 정당하다고 보았다. 위 조항이 재판청구권을 침해하지도 않는다고 하였다 -/
def «2000두536-1» : Facts := { date := some 19961229, tax := some .national, review := some true, claimTimely := some false }

/-- 2001두3525-1 (선고 20030822). 구 지방세법 제78조 제2항이 위헌결정으로 효력을 잃어 지방세 처분은 전심절차 없이 바로 취소소송을 제기할 수 있으므로 전심 미경유를 이유로 부적법하다고 한 원심 이유는 잘못이다. 그러나 이의신청을 거치지 않은 심사청구는 부적법하여 전심절차 없이 제소한 경우와 같고, 늦어도 세액을 납부한 1998. 10. 31.에는 처분을 알았는데 그로부터 90일이 훨씬  -/
def «2001두3525-1» : Facts := { date := some 19981230, tax := some .local, objection := some false, review := some true, suitFiled := some 19990316, known := some 19981031 }

/-- 2005두10170-1 (선고 20060414). 2002. 10. 2.자 증액경정처분에 대한 심판결정(2003. 2. 21.) 후 불복기간이 끝나기 전인 2003. 5. 1. 증액재경정처분이 있어 종전 처분은 이에 흡수되었고, 심판청구에서 주장한 위법사유(분식회계 관련 손금·익금)가 재경정처분에 대한 위법사유와 공통되어 국세심판원에 판단 기회가 이미 주어졌다. 다시 전심절차를 거치게 하는 것은 가혹하므로 -/
def «2005두10170-1» : Facts := { date := some 20030501, tax := some .national, review := some false, tribunal := some false, relatedExhausted := some true, commonGround := some true, suitDecision := some 20030221, disposed := some 20030501, relatedBy := some .self }

/-- 2005두10170-2 (선고 20060414). 2000 사업연도 처분에 대하여는 따로 전심절차를 거치지 않았으나, 다른 사업연도 처분에 대한 심판청구 당시 2000년도 과세표준 변경 내용도 다투고 분식결산 자료가 일괄 제출되어 그 사실관계와 법률상 쟁점에 대한 심리가 사실상 마쳐졌다. 같은 취지로 배척될 것이 예상되어 따로 전심절차를 밟게 하는 것은 무의미하고 가혹하므로 소가 적법하다는 원심을 지지하였 -/
def «2005두10170-2» : Facts := { date := some 20030501, tax := some .national, review := some false, tribunal := some false, relatedExhausted := some true, commonGround := some true, disposed := some 20030501, relatedBy := some .self }

/-- 2005두4106-1 (선고 20061207). 2001. 9. 7.자 심사청구는 원고가 법인의 대표이사 자격으로 법인세 처분과 인정상여처분에 대하여 한 것이고 원고 개인의 종합소득세 처분에 대한 것이 아니다. 법인세와 종합소득세는 세목, 과세관청, 납세의무자가 다른 독립한 별개의 처분이어서 법인이 거친 전심절차로 종합소득세 처분의 전심절차를 거쳤다고 볼 수 없고 중복하여 거칠 필요가 없는 경우도 아니라 -/
def «2005두4106-1» : Facts := { date := some 20020206, tax := some .national, review := some false, tribunal := some false, relatedExhausted := some true, suitFiled := some 20020206, disposed := some 20010702, relatedBy := some .otherPerson }

/-- 2005두3585-1 (선고 20071026). 감액경정처분은 당초 처분의 일부 취소에 불과하여 항고소송 대상은 당초 처분 중 남은 부분이고 전심절차와 제소기간도 당초 처분을 기준으로 판단하며, 이는 재결청이 경정기준을 제시하여 재조사·경정하도록 한 경우에도 같다. 심판결정서를 송달받은 때부터 90일이 지난 뒤 제기한 소는 부적법하다는 원심을 지지하였다. (이 판시 중 재조사결정의 제소기간 기산점 부분은 -/
def «2005두3585-1» : Facts := { tax := some .national, tribunal := some true, suitReinvest := some true, suitTimely := some false }

/-- 2006두16403-1 (선고 20090528). 국세청장이 2004. 6. 8. 재조사하여 과세표준과 세액을 경정하라는 심사결정을 하고 원고가 2004. 6. 15. 결정서를 수령하였으며 과세관청이 2004. 9. 8. 감액경정처분을 하였다. 제소기간은 심사결정서 수령일부터 기산하므로 그로부터 90일이 훨씬 지난 2005. 3. 7. 제기한 소는 부적법하다고 하여, 후속 경정처분일부터 기산한다고 본 원심 -/
def «2006두16403-1» : Facts := { date := some 20030418, tax := some .national, review := some true, suitReinvest := some true, suitBase := some 20040615, suitFiled := some 20050307, disposed := some 20021101 }

/-- 2007두25817-1 (선고 20090528). 원고가 심판청구를 한 회사에 대한 원천징수고지 처분과 원고에 대한 종합소득세 부과처분은 처분청과 상대방이 다르고, 국세심판원이 원고의 심판청구를 당사자적격이 없다는 이유로 각하하였으므로 기본적 사실관계와 법률문제를 판단할 기회를 주었다고 보기 어렵고 가혹하다고 볼 정당한 사유도 없다. 전심절차 없이 제기한 소가 부적법하다는 원심을 지지하였다. -/
def «2007두25817-1» : Facts := { date := some 20071230, tax := some .national, review := some false, tribunal := some false, relatedExhausted := some false, relatedBy := some .self }

/-- 2007두12514-1 (선고 20100625). 재조사결정은 후속 처분으로 내용이 보완되어 결정으로서 효력이 생기는 변형결정이므로 심사청구기간·심판청구기간·제소기간은 후속 처분의 통지를 받은 날부터 기산한다(전원합의체, 종전 판례 변경). 2005. 6. 29. 이의신청, 2005. 7. 27. 재조사결정, 2005. 10. 24. 당초 처분을 유지하는 후속 처분 통지, 2005. 10. 28. 심사청구 -/
def «2007두12514-1» : Facts := { date := some 20050629, tax := some .national, objection := some true, review := some true, claimReinvest := some true, claimDecision := some 20050727, claimFiled := some 20051028, claimFollowup := some 20051024 }

/-- 2009두13436-1 (선고 20110127). 제2·3차 처분에 대하여 원고들이 주장하는 위법사유는 주식과 경영권을 양도하여 과점주주가 아니라는 것으로 제1차 처분과 공통되고, 제1차 처분에 대한 2006. 12. 22.자 심판결정 당시 그 사실관계와 쟁점에 대한 심리가 사실상 이루어졌다. 제2·3차 처분에 대하여 전심절차를 거치더라도 같은 취지로 배척될 것이 예상되어 따로 거치게 하는 것은 무의미하고 -/
def «2009두13436-1» : Facts := { date := some 20060313, tax := some .national, review := some false, tribunal := some false, relatedExhausted := some true, commonGround := some true, suitDecision := some 20061222, disposed := some 20060313, relatedBy := some .self }

/-- 2011두25005-1 (선고 20130214). 위법사유가 공통되어 당초 처분이 위법하면 증액경정처분도 위법한 경우 당초 처분에 대한 전심절차를 그대로 진행한 데에는 증액경정처분의 취소를 구하는 의사가 포함되어 있으므로 따로 전심절차를 거칠 필요 없이 당초 심사청구 결정 통지일부터 90일 안에 제소할 수 있고, 청구취지를 바로잡은 경우 제소기간은 당초 소 제기 시를 기준으로 본다. 심사결정(2007. 1 -/
def «2011두25005-1» : Facts := { date := some 20071230, tax := some .national, review := some false, tribunal := some false, suitTimely := some true, relatedExhausted := some true, commonGround := some true, suitDecision := some 20071218, suitFiled := some 20080318, suitAmended := some 20091116, disposed := some 20070501, relatedBy := some .self }

/-- 2011두14227-1 (선고 20140724). 재조사결정에 따른 제소기간은 후속 처분의 통지를 받은 날부터 기산되고, 국세기본법상 불복절차를 거친 재결에 대하여는 다시 심판청구를 할 수 없다. 2008. 11. 11. 재조사결정, 2008. 12. 12. 재조사결과 통지 뒤 2009. 3. 9. 다시 한 심판청구는 법령에 따른 절차가 아니어서 제소기간 진행을 막지 못하므로, 재조사결과 통지일부터 90일 -/
def «2011두14227-1» : Facts := { date := some 20080502, tax := some .national, tribunal := some true, suitReinvest := some true, reclaim := some true, suitDecision := some 20081111, suitFiled := some 20100127, suitFollowup := some 20081212, disposed := some 20080204 }

/-- 2012두20618-1 (선고 20141211). 제2차 납세의무자에 대한 부과처분은 주된 납세의무자의 체납 등 별도 요건이 필요한 독립된 처분이어서 단계적·발전적 과정의 관련 처분이나 동일 처분으로 수인이 동일 의무를 지는 경우가 아니고, 회사의 심판청구로 제2차 처분에 대한 판단 기회를 주었다고 볼 수 없으며 가혹하다고 볼 사정도 없다. 전심절차 없이 제기한 원고 2, 3, 4의 소가 부적법하다는 원심 -/
def «2012두20618-1» : Facts := { date := some 20091231, tax := some .national, review := some false, tribunal := some false, relatedExhausted := some true, disposed := some 20100716, relatedBy := some .otherPerson }

theorem «99두9346-2_ok» : calibrated «99두9346-2» = unlawful := by decide
theorem «2000두1164-1_ok» : calibrated «2000두1164-1» = unlawful := by decide
theorem «98두18510-1_ok» : calibrated «98두18510-1» = unlawful := by decide
theorem «99두1557-3_ok» : calibrated «99두1557-3» = lawful := by decide
theorem «99두8039-1_ok» : calibrated «99두8039-1» = unlawful := by decide
theorem «99두8930-1_ok» : calibrated «99두8930-1» = unlawful := by decide
theorem «2000두2662-1_ok» : calibrated «2000두2662-1» = lawful := by decide
theorem «2000두536-1_ok» : calibrated «2000두536-1» = unlawful := by decide
theorem «2001두3525-1_ok» : calibrated «2001두3525-1» = unlawful := by decide
theorem «2005두10170-1_ok» : calibrated «2005두10170-1» = lawful := by decide
theorem «2005두10170-2_ok» : calibrated «2005두10170-2» = lawful := by decide
theorem «2005두4106-1_ok» : calibrated «2005두4106-1» = unlawful := by decide
theorem «2005두3585-1_fail» : calibrated «2005두3585-1» ≠ unlawful := by decide
theorem «2006두16403-1_fail» : calibrated «2006두16403-1» ≠ unlawful := by decide
theorem «2007두25817-1_ok» : calibrated «2007두25817-1» = unlawful := by decide
theorem «2007두12514-1_ok» : calibrated «2007두12514-1» = lawful := by decide
theorem «2009두13436-1_ok» : calibrated «2009두13436-1» = lawful := by decide
theorem «2011두25005-1_ok» : calibrated «2011두25005-1» = lawful := by decide
theorem «2011두14227-1_ok» : calibrated «2011두14227-1» = unlawful := by decide
theorem «2012두20618-1_ok» : calibrated «2012두20618-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «99두9346-2_literal» : literal «99두9346-2» = unlawful := by decide
theorem «2000두1164-1_literal» : literal «2000두1164-1» = unlawful := by decide
theorem «98두18510-1_literal» : literal «98두18510-1» = unlawful := by decide
theorem «99두1557-3_literal_fails» : literal «99두1557-3» ≠ lawful := by decide
theorem «99두8039-1_literal» : literal «99두8039-1» = unlawful := by decide
theorem «99두8930-1_literal» : literal «99두8930-1» = unlawful := by decide
theorem «2000두2662-1_literal_fails» : literal «2000두2662-1» ≠ lawful := by decide
theorem «2000두536-1_literal» : literal «2000두536-1» = unlawful := by decide
theorem «2001두3525-1_literal» : literal «2001두3525-1» = unlawful := by decide
theorem «2005두10170-1_literal_fails» : literal «2005두10170-1» ≠ lawful := by decide
theorem «2005두10170-2_literal_fails» : literal «2005두10170-2» ≠ lawful := by decide
theorem «2005두4106-1_literal» : literal «2005두4106-1» = unlawful := by decide
theorem «2005두3585-1_literal» : literal «2005두3585-1» = unlawful := by decide
theorem «2006두16403-1_literal» : literal «2006두16403-1» = unlawful := by decide
theorem «2007두25817-1_literal» : literal «2007두25817-1» = unlawful := by decide
theorem «2007두12514-1_literal_fails» : literal «2007두12514-1» ≠ lawful := by decide
theorem «2009두13436-1_literal_fails» : literal «2009두13436-1» ≠ lawful := by decide
theorem «2011두25005-1_literal_fails» : literal «2011두25005-1» ≠ lawful := by decide
theorem «2011두14227-1_literal_fails» : literal «2011두14227-1» ≠ unlawful := by decide
theorem «2012두20618-1_literal» : literal «2012두20618-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("99두9346-2", «99두9346-2», unlawful),
  ("2000두1164-1", «2000두1164-1», unlawful),
  ("98두18510-1", «98두18510-1», unlawful),
  ("99두1557-3", «99두1557-3», lawful),
  ("99두8039-1", «99두8039-1», unlawful),
  ("99두8930-1", «99두8930-1», unlawful),
  ("2000두2662-1", «2000두2662-1», lawful),
  ("2000두536-1", «2000두536-1», unlawful),
  ("2001두3525-1", «2001두3525-1», unlawful),
  ("2005두10170-1", «2005두10170-1», lawful),
  ("2005두10170-2", «2005두10170-2», lawful),
  ("2005두4106-1", «2005두4106-1», unlawful),
  ("2005두3585-1", «2005두3585-1», unlawful),
  ("2006두16403-1", «2006두16403-1», unlawful),
  ("2007두25817-1", «2007두25817-1», unlawful),
  ("2007두12514-1", «2007두12514-1», lawful),
  ("2009두13436-1", «2009두13436-1», lawful),
  ("2011두25005-1", «2011두25005-1», lawful),
  ("2011두14227-1", «2011두14227-1», unlawful),
  ("2012두20618-1", «2012두20618-1», unlawful)
]

end VJK.NTS.Appeal.Calibration
