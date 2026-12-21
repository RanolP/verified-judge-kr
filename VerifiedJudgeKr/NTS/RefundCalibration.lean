import VerifiedJudgeKr.NTS.Refund

/-!
# 국세 경정청구 보정용 판례 (2000~2014년 선고)

`scripts/nts45/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Refund.Calibration

open Verdict

/-- 2001두10721-1 (선고 20030725). 결손금 소급공제 환급은 별도 환급신청 절차에 따르고 제45조의2 경정청구 대상이 아님. -/
def «2001두10721-1» : Facts := { claim := .subsequent (.other none) none, otherProcedure := true }

/-- 2002두9261-1 (선고 20040816). 신고납세자의 감액경정청구. 쟁점은 심판대상 범위, 청구 적격·기간 다툼 없음. -/
def «2002두9261-1» : Facts := { claim := .ordinary none none }

/-- 2004두7993-1 (선고 20060511). 원천징수의무자(소득금액변동통지 후 자진납부)의 조리상 경정청구권 부정. -/
def «2004두7993-1» : Facts := { claim := .ordinary none none, withholdingCovered := some false }

/-- 2006두10023-1 (선고 20080724). 확정판결이 신고 당시 거래에 대한 분쟁 판결이 아님(제2항 제1호 아님). -/
def «2006두10023-1» : Facts := { claim := .subsequent .judgmentNotOnTransaction none }

/-- 2007두1781-1 (선고 20090709). 결손금액 증액 경정청구 가능, 거부는 처분. -/
def «2007두1781-1» : Facts := { claim := .ordinary none none }

/-- 2007두1781-2 (선고 20090709). 자사주처분손실준비금 손금산입 경정청구. 기간 다툼 없음. -/
def «2007두1781-2» : Facts := { claim := .ordinary none none }

/-- 2007두10792-1 (선고 20091029). 증액경정처분 불복기간과 무관하게 법정신고기한 후 2년 내 감액경정청구 가능. -/
def «2007두10792-1» : Facts := { claim := .ordinary none none }

/-- 2008두10133-1 (선고 20101209). 승소확정판결로 연대보증채무가 종국적 부담 채무로 확정. 청구일 미기재, 기간 다툼 없음. -/
def «2008두10133-1» : Facts := { claim := .subsequent .transactionJudgment (some 20040913) }

/-- 2009두20274-1 (선고 20111124). 2001년 귀속 종합소득 확정신고기한 2002.5.31.(소득세 다음 해 5.31.). 소득처분에 따른 추가신고·자진납부 2006.8.31. 기준 3년 내 청구. -/
def «2009두20274-1» : Facts := { claim := .ordinary (some 20020531) (some 20060831), claimDate := some 20070802 }

/-- 2011두4855-1 (선고 20120329). 2002 사업연도 법정신고기한 2003.3.31. 2년 경과 후 2006.12.5. 증액경정 → 당초 신고분 다툴 수 없음. -/
def «2011두4855-1» : Facts := { claim := .ordinary (some 20030331) none, claimDate := some 20061205 }

/-- 2011두4855-2 (선고 20120329). 2004 사업연도, 부칙으로 3년 연장된 기간 안에 증액경정. -/
def «2011두4855-2» : Facts := { claim := .ordinary (some 20050331) none, claimDate := some 20061205 }

/-- 2012두8151-1 (선고 20120823). 사해행위취소 판결은 상대적 효력뿐이라 후발적 사유 아님. 판결 확정일을 안 날로 근사. -/
def «2012두8151-1» : Facts := { claim := .subsequent .relativeJudgment (some 20090529), claimDate := some 20090727 }

/-- 2011두16971-1 (선고 20130711). 2000 사업연도 법정신고기한 2001.3.31. 2년 경과 후 2006.3.10. 증액경정. -/
def «2011두16971-1» : Facts := { claim := .ordinary (some 20010331) none, claimDate := some 20060310 }

/-- 2011두16971-2 (선고 20130711). 분식결산 과다신고 후 다음 연도 가공비용 상쇄 시도: 과다신고 연도 산정기초의 후발적 변동 아님. -/
def «2011두16971-2» : Facts := { claim := .subsequent .prospectiveOnly none }

/-- 2013두18810-1 (선고 20140129). 미수령 배당금이 회사 도산으로 회수불능 확정 → 소득 미실현 확정, 후발적 경정청구 가능. -/
def «2013두18810-1» : Facts := { claim := .subsequent .incomeUnrealized none }

/-- 2012두12822-1 (선고 20140626). 법정신고기한부터 3년 전 증액경정 → 당초 처분 세액도 다툴 수 있음. 날짜 일부만 기재, 기간 내 다툼 없음. -/
def «2012두12822-1» : Facts := { claim := .ordinary none none, claimDate := some 20090408 }

/-- 2012두28254-1 (선고 20141127). 다른 회사 판결에서 다른 판단: 법령 해석 변경에 불과. -/
def «2012두28254-1» : Facts := { claim := .subsequent .interpretationChange none }

/-- 2004두2332-1 (선고 20050127). 합의는 장래효 새 약정, 거래시로 소급하지 않음. -/
def «2004두2332-1» : Facts := { claim := .subsequent .prospectiveOnly (some 20000430) }

/-- 2005두7006-1 (선고 20060126). 판결로 저작권 양도계약 무효 확정. 제척기간 경과 후에도 청구 가능. 2개월 준수 다툼 없음. -/
def «2005두7006-1» : Facts := { claim := .subsequent .transactionJudgment none }

/-- 2003두7651-1 (선고 20060512). 원천징수의무자 조리상 경정청구권 부정(파기자판 각하). -/
def «2003두7651-1» : Facts := { claim := .ordinary none none, withholdingCovered := some false }

/-- 2006두13855-1 (선고 20080424). 정리계획인가 결정 지연으로 대손 확정이 늦어진 사정은 후발적 사유 아님(심리불속행 수준 수긍). -/
def «2006두13855-1» : Facts := { claim := .subsequent .prospectiveOnly none }

/-- 2006두13497-1 (선고 20081224). 가산세 합산액이 신고 본세액을 넘는다는 사유만으로 거부 불가. -/
def «2006두13497-1» : Facts := { claim := .ordinary none none }

/-- 2007두21297-1 (선고 20090723). 결손금액 증액 경정청구, 거부는 처분. -/
def «2007두21297-1» : Facts := { claim := .ordinary none none }

/-- 2007두18284-1 (선고 20100225). 원천징수의무자(직장공제회) 조리상 경정청구권 부정. -/
def «2007두18284-1» : Facts := { claim := .ordinary none none, withholdingCovered := some false }

/-- 2009두22379-1 (선고 20110728). 민사판결이 세금계산서상 용역 제공을 확정하지 않음. -/
def «2009두22379-1» : Facts := { claim := .subsequent .judgmentNotOnTransaction (some 20061214), claimDate := some 20070205 }

/-- 2009두23587-1 (선고 20111124). 원천징수의무자 재연말정산(근로소득, 제4항 준용). 당초 연말정산 납부기한 2004.2.10., 재연말정산 납부 2006.4.10. 기준 3년 내. -/
def «2009두23587-1» : Facts := { claim := .ordinary (some 20040210) (some 20060410), claimDate := some 20070420, withholdingCovered := some true }

/-- 2010두13425-1 (선고 20120628). 청구 당시 주장하지 않은 사유도 소송에서 주장 가능. -/
def «2010두13425-1» : Facts := { claim := .ordinary none none }

/-- 2012두10611-1 (선고 20140313). 계약 해제 후 경정청구. 해제일 미기재, 기간 다툼 없음. -/
def «2012두10611-1» : Facts := { claim := .subsequent .rescission none, claimDate := some 20090508 }

/-- 2012두27183-1 (선고 20141211). 납세의무자의 채권자(환급금반환채권 전부채권자)는 경정청구권자 아님. -/
def «2012두27183-1» : Facts := { claim := .ordinary none none, standing := false }

theorem «2001두10721-1_ok» : calibrated «2001두10721-1» = denied := by decide
theorem «2002두9261-1_ok» : calibrated «2002두9261-1» = allowed := by decide
theorem «2004두7993-1_ok» : calibrated «2004두7993-1» = denied := by decide
theorem «2006두10023-1_ok» : calibrated «2006두10023-1» = denied := by decide
theorem «2007두1781-1_ok» : calibrated «2007두1781-1» = allowed := by decide
theorem «2007두1781-2_ok» : calibrated «2007두1781-2» = allowed := by decide
theorem «2007두10792-1_ok» : calibrated «2007두10792-1» = allowed := by decide
theorem «2008두10133-1_ok» : calibrated «2008두10133-1» = allowed := by decide
theorem «2009두20274-1_ok» : calibrated «2009두20274-1» = allowed := by decide
theorem «2011두4855-1_ok» : calibrated «2011두4855-1» = denied := by decide
theorem «2011두4855-2_ok» : calibrated «2011두4855-2» = allowed := by decide
theorem «2012두8151-1_ok» : calibrated «2012두8151-1» = denied := by decide
theorem «2011두16971-1_ok» : calibrated «2011두16971-1» = denied := by decide
theorem «2011두16971-2_ok» : calibrated «2011두16971-2» = denied := by decide
theorem «2013두18810-1_ok» : calibrated «2013두18810-1» = allowed := by decide
theorem «2012두12822-1_ok» : calibrated «2012두12822-1» = allowed := by decide
theorem «2012두28254-1_ok» : calibrated «2012두28254-1» = denied := by decide
theorem «2004두2332-1_ok» : calibrated «2004두2332-1» = denied := by decide
theorem «2005두7006-1_ok» : calibrated «2005두7006-1» = allowed := by decide
theorem «2003두7651-1_ok» : calibrated «2003두7651-1» = denied := by decide
theorem «2006두13855-1_ok» : calibrated «2006두13855-1» = denied := by decide
theorem «2006두13497-1_ok» : calibrated «2006두13497-1» = allowed := by decide
theorem «2007두21297-1_ok» : calibrated «2007두21297-1» = allowed := by decide
theorem «2007두18284-1_ok» : calibrated «2007두18284-1» = denied := by decide
theorem «2009두22379-1_ok» : calibrated «2009두22379-1» = denied := by decide
theorem «2009두23587-1_ok» : calibrated «2009두23587-1» = allowed := by decide
theorem «2010두13425-1_ok» : calibrated «2010두13425-1» = allowed := by decide
theorem «2012두10611-1_ok» : calibrated «2012두10611-1» = allowed := by decide
theorem «2012두27183-1_ok» : calibrated «2012두27183-1» = denied := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2001두10721-1_literal» : literal «2001두10721-1» = denied := by decide
theorem «2002두9261-1_literal» : literal «2002두9261-1» = allowed := by decide
theorem «2004두7993-1_literal» : literal «2004두7993-1» = denied := by decide
theorem «2006두10023-1_literal» : literal «2006두10023-1» = denied := by decide
theorem «2007두1781-1_literal» : literal «2007두1781-1» = allowed := by decide
theorem «2007두1781-2_literal» : literal «2007두1781-2» = allowed := by decide
theorem «2007두10792-1_literal» : literal «2007두10792-1» = allowed := by decide
theorem «2008두10133-1_literal» : literal «2008두10133-1» = allowed := by decide
theorem «2009두20274-1_literal_fails» : literal «2009두20274-1» ≠ allowed := by decide
theorem «2011두4855-1_literal» : literal «2011두4855-1» = denied := by decide
theorem «2011두4855-2_literal» : literal «2011두4855-2» = allowed := by decide
theorem «2012두8151-1_literal_fails» : literal «2012두8151-1» ≠ denied := by decide
theorem «2011두16971-1_literal» : literal «2011두16971-1» = denied := by decide
theorem «2011두16971-2_literal» : literal «2011두16971-2» = denied := by decide
theorem «2013두18810-1_literal_fails» : literal «2013두18810-1» ≠ allowed := by decide
theorem «2012두12822-1_literal» : literal «2012두12822-1» = allowed := by decide
theorem «2012두28254-1_literal» : literal «2012두28254-1» = denied := by decide
theorem «2004두2332-1_literal» : literal «2004두2332-1» = denied := by decide
theorem «2005두7006-1_literal» : literal «2005두7006-1» = allowed := by decide
theorem «2003두7651-1_literal» : literal «2003두7651-1» = denied := by decide
theorem «2006두13855-1_literal» : literal «2006두13855-1» = denied := by decide
theorem «2006두13497-1_literal» : literal «2006두13497-1» = allowed := by decide
theorem «2007두21297-1_literal» : literal «2007두21297-1» = allowed := by decide
theorem «2007두18284-1_literal» : literal «2007두18284-1» = denied := by decide
theorem «2009두22379-1_literal» : literal «2009두22379-1» = denied := by decide
theorem «2009두23587-1_literal_fails» : literal «2009두23587-1» ≠ allowed := by decide
theorem «2010두13425-1_literal» : literal «2010두13425-1» = allowed := by decide
theorem «2012두10611-1_literal» : literal «2012두10611-1» = allowed := by decide
theorem «2012두27183-1_literal» : literal «2012두27183-1» = denied := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2001두10721-1", «2001두10721-1», denied),
  ("2002두9261-1", «2002두9261-1», allowed),
  ("2004두7993-1", «2004두7993-1», denied),
  ("2006두10023-1", «2006두10023-1», denied),
  ("2007두1781-1", «2007두1781-1», allowed),
  ("2007두1781-2", «2007두1781-2», allowed),
  ("2007두10792-1", «2007두10792-1», allowed),
  ("2008두10133-1", «2008두10133-1», allowed),
  ("2009두20274-1", «2009두20274-1», allowed),
  ("2011두4855-1", «2011두4855-1», denied),
  ("2011두4855-2", «2011두4855-2», allowed),
  ("2012두8151-1", «2012두8151-1», denied),
  ("2011두16971-1", «2011두16971-1», denied),
  ("2011두16971-2", «2011두16971-2», denied),
  ("2013두18810-1", «2013두18810-1», allowed),
  ("2012두12822-1", «2012두12822-1», allowed),
  ("2012두28254-1", «2012두28254-1», denied),
  ("2004두2332-1", «2004두2332-1», denied),
  ("2005두7006-1", «2005두7006-1», allowed),
  ("2003두7651-1", «2003두7651-1», denied),
  ("2006두13855-1", «2006두13855-1», denied),
  ("2006두13497-1", «2006두13497-1», allowed),
  ("2007두21297-1", «2007두21297-1», allowed),
  ("2007두18284-1", «2007두18284-1», denied),
  ("2009두22379-1", «2009두22379-1», denied),
  ("2009두23587-1", «2009두23587-1», allowed),
  ("2010두13425-1", «2010두13425-1», allowed),
  ("2012두10611-1", «2012두10611-1», allowed),
  ("2012두27183-1", «2012두27183-1», denied)
]

end VJK.NTS.Refund.Calibration
