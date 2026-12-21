import VerifiedJudgeKr.Gift.EstateBase

/-!
# 상속세 과세가액 보정용 판례 (2000~2014년 선고)

`scripts/inh13/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.EstateBase.Calibration

open Verdict

/-- 2001두5255-1 (선고 20020208). 상속개시일 전 1년 이내 각 예금계좌 인출액 714,741,146원보다 인출 후 입금액 892,665,682원(별도 조성으로 확인된 금액을 공제한 것)이 더 많아 과세가액에 산입할 금액이 없다고 본 원심을 지지하고 피고 상고를 기각하였다. 별도 조성 금액이라는 점의 입증책임은 과세관청에 있고 피고는 추가 입증을 하지 않았다. -/
def «2001두5255-1» : Facts := { kind := .presumed, deathLo := 19970101, deathHi := 19981231, amt1y := some 714741146, back1y := some 892665682 }

/-- 2003두9886-3 (선고 20040924). 망인이 주택을 임대하여 사망 당시 임대보증금 합계 150,000,000원의 반환채무를 부담하고 있었다는 원고들 주장에 대하여, 제출 증거만으로는 그 채무 부담 사실을 인정하기 어렵다고 배척한 원심을 지지하였다. -/
def «2003두9886-3» : Facts := { kind := .deduction, deathLo := 19970101, deathHi := 19991231, officeDeducted := some false, proven := some false, item := some .debt }

/-- 2003두9886-4 (선고 20040924). 망인이 연대보증한 것으로 되어 있는 채무에 관하여, 망인을 주채무자로 인정할 수 없고 주채무자인 원고들이 변제불능이라는 특별한 사정도 인정하기 어렵다고 하여 공제 주장을 배척한 원심을 지지하였다. -/
def «2003두9886-4» : Facts := { kind := .deduction, deathLo := 19970101, deathHi := 19991231, officeDeducted := some false, proven := some true, principalInsolvent := some false, item := some .guaranty }

/-- 2003두9886-5 (선고 20040924). 망인이 사망 당시 소외인들에게 대여금 채무를 부담하고 있었다는 주장에 대하여, 제출 증거만으로는 채무 부담 사실을 인정하기 어렵다고 배척한 원심을 지지하였다. -/
def «2003두9886-5» : Facts := { kind := .deduction, deathLo := 19970101, deathHi := 19991231, officeDeducted := some false, proven := some false, item := some .debt }

/-- 2004두14373-1 (선고 20060706). 망인이 1999. 12. 29. 소외회사에 증여한 토지의 증여 당시 가액을 제13조 제1항 제2호에 따라 과세가액에 가산하고, 상속재산인 그 회사 주식을 평가하면서 그 토지를 순자산가액에 포함한 것이 중복과세금지·실질과세 원칙에 반하지 않는다고 본 원심을 지지하였다. -/
def «2004두14373-1» : Facts := { kind := .giftAdd, deathLo := 20000928, deathHi := 20000928, giftDate := some 19991229, doneeHeir := some false, giftProven := some true }

/-- 2006두9207-1 (선고 20060922). 상속재산가액에서 채무 등을 빼면 음수의 차감잔액이 생기는데도 그 잔액이 없는 것으로 보아 생전 증여재산가액 전액이 과세가액이 된다고 본 원심을 파기환송하였다. 음수 잔액을 0으로 본다는 규정이 없으므로 음수 잔액을 기초로 증여재산가액을 가산하여야 한다고 하였다(원고 상고 인용). -/
def «2006두9207-1» : Facts := { kind := .giftAdd, deathLo := 19970101, deathHi := 20060922, giftProven := some true, deficit := some true, floored := some true }

/-- 2005두13148-3 (선고 20070615). 미상환할부금채무는 상속 당시 확정된 채무로서 상속개시일 현재 가액으로 현가하여 전체 상속재산가액에서 차감하여야 한다고 보았다. 피고는 시설물 가액에서 그 채무를 공제하여 0으로 평가하였고, 재산정하여도 처분이 정당한 과세가액 범위 안이어서 적법하다고 본 원심을 지지하였다. -/
def «2005두13148-3» : Facts := { kind := .deduction, deathLo := 19970309, deathHi := 19970309, officeDeducted := some true, proven := some true, item := some .debt }

/-- 2005두5604-1 (선고 20071115). 망인 명의 예금계좌의 실제 소유자는 원고이고 원고가 매매대금 중 합계 1,105,924,630원을 망인으로부터 증여받았다고 본 원심의 사실인정을 지지하였다. 경험칙상 과세요건사실이 추정되면 상대방이 반대 사정을 입증하여야 한다고 하였다. -/
def «2005두5604-1» : Facts := { kind := .giftAdd, deathLo := 19970101, deathHi := 19981231, doneeHeir := some true, giftProven := some true }

/-- 2005두5604-2 (선고 20071115). 망인이 소외 회사에 112,500,000원을 대여하여 용도가 객관적으로 명백하다는 주장을 입증 부족으로 배척하고, 설령 대여 사실이 인정되더라도 회사가 변제불능이 아닌 이상 대여금채권이 상속재산으로 과세가액에 포함된다고 본 원심을 지지하였다. -/
def «2005두5604-2» : Facts := { kind := .presumed, deathLo := 19970101, deathHi := 19981231, usageClear := some false }

/-- 2005두5604-3 (선고 20071115). 망인이 연대보증한 대출금채무에 관하여, 망인 사망 당시 주채무자인 회사가 변제불능 상태였다고 단정하기 어렵다는 이유로 공제 주장을 배척한 원심을 지지하였다. -/
def «2005두5604-3» : Facts := { kind := .deduction, deathLo := 19970101, deathHi := 19981231, officeDeducted := some false, proven := some true, principalInsolvent := some false, item := some .guaranty }

/-- 2005두5604-4 (선고 20071115). 망인이 사망 당시 차용금채무를 부담하고 있었다는 주장에 부합하는 증거를 배척하고 나머지 증거만으로는 실제 채무 부담을 단정하기 어렵다고 본 원심을 지지하였다. -/
def «2005두5604-4» : Facts := { kind := .deduction, deathLo := 19970101, deathHi := 19981231, officeDeducted := some false, proven := some false, item := some .debt }

/-- 2008두13569-1 (선고 20081127). 망인과 장남 공동 소유 부동산을 담보로 장남의 처를 채무자로 하여 대출받은 250,000,000원 중 피고가 공제한 125,000,000원을 넘는 부분은 채무명의자가 망인이 아니고 대출금 사용처 등에 비추어도 망인의 채무로 보기 어렵다고 한 원심을 지지하였다. -/
def «2008두13569-1» : Facts := { kind := .deduction, deathLo := 19970101, deathHi := 19981231, officeDeducted := some false, proven := some false, namedBorrower := some false, item := some .debt }

/-- 2008두13569-2 (선고 20081127). 대출명의자가 망인이고 망인 소유 부동산이 담보로 제공되었으며 통정허위표시나 채무 귀속에 관한 별도 약정을 볼 자료가 없으므로 망인이 채무자이고, 장남이 원리금을 상환해 왔다는 등은 채무자측 내부의 사후적·경제적 사정에 불과하다고 하여, 장남의 채무로 보아 공제를 부인한 원심을 파기환송하였다. -/
def «2008두13569-2» : Facts := { kind := .deduction, deathLo := 19970101, deathHi := 19981231, officeDeducted := some false, proven := some true, namedBorrower := some true, sham := some false, item := some .debt }

/-- 2008두10133-1 (선고 20101209). 망인(1997. 9. 13. 사망)이 연대보증한 대출금채무는 상속개시 당시 변제기가 도래하지 않았고 주채무자에게 자력이 있어 공제되지 않았으나, 그 뒤 주채무자가 부도·폐업으로 변제불능이 되고 채권자가 상속인들을 상대로 낸 이행소송의 판결이 2004. 9. 13. 확정되었다. 이러한 보증채무의 확정은 후발적 경정청구 사유에 해당한다고 하여 경정거부처분을 적 -/
def «2008두10133-1» : Facts := { kind := .deduction, deathLo := 19970913, deathHi := 19970913, officeDeducted := some false, proven := some true, principalInsolvent := some false, laterFixed := some true, refusal := some true, item := some .guaranty }

/-- 2008두4275-1 (선고 20110714). 비거주자의 사망으로 상속이 개시된 경우 국내 상속재산에 대한 가압류에 의하여 보전된 피상속인의 채무는 판결로 존재와 범위가 확정되었더라도 제14조 제2항 제2호의 '당해 상속재산을 목적으로 하는 유치권·질권 또는 저당권으로 담보된 채무'에 포함되지 않는다고 본 원심을 지지하였다. -/
def «2008두4275-1» : Facts := { kind := .deduction, deathLo := 20020914, deathHi := 20020914, resident := some false, officeDeducted := some false, proven := some true, item := some .debt, security := some .attachment }

/-- 2012두720-1 (선고 20120509). 망인이 2005. 10. 31. 당시 배우자에게 469,200,000원을 증여하고 2006. 11. 16. 이혼한 뒤 2007. 8. 13. 사망하였다. 피고는 상속인이 아닌 자에 대한 5년 이내 증여로 보아 전액을 가산하였는데, 배우자증여공제액 3억 원을 뺀 169,200,000원만 가산하여야 한다고 본 원심을 파기환송하였다. 가산할 가액은 증여 당시 가 -/
def «2012두720-1» : Facts := { kind := .giftAdd, deathLo := 20070813, deathHi := 20070813, giftDate := some 20051031, doneeHeir := some false, giftProven := some true }

/-- 2011두10959-1 (선고 20120726). 금전 무상대부 이익의 증여시기는 대부받은 날 및 그 후 1년마다 도래하는 대부받은 날의 다음날이고, 5년 이내 증여인지도 그 각 증여시기를 기준으로 정하여야 한다고 하여, 최초로 무상대부를 한 때를 기준으로 본 원심을 파기환송하였다(피고 상고 인용). 구체적 날짜는 판결문에 없다. -/
def «2011두10959-1» : Facts := { kind := .giftAdd, deathLo := 19970101, deathHi := 20071231, doneeHeir := some false }

theorem «2001두5255-1_ok» : calibrated «2001두5255-1» = unlawful := by decide
theorem «2003두9886-3_ok» : calibrated «2003두9886-3» = lawful := by decide
theorem «2003두9886-4_ok» : calibrated «2003두9886-4» = lawful := by decide
theorem «2003두9886-5_ok» : calibrated «2003두9886-5» = lawful := by decide
theorem «2004두14373-1_ok» : calibrated «2004두14373-1» = lawful := by decide
theorem «2006두9207-1_ok» : calibrated «2006두9207-1» = unlawful := by decide
theorem «2005두13148-3_ok» : calibrated «2005두13148-3» = lawful := by decide
theorem «2005두5604-1_ok» : calibrated «2005두5604-1» = lawful := by decide
theorem «2005두5604-2_ok» : calibrated «2005두5604-2» = lawful := by decide
theorem «2005두5604-3_ok» : calibrated «2005두5604-3» = lawful := by decide
theorem «2005두5604-4_ok» : calibrated «2005두5604-4» = lawful := by decide
theorem «2008두13569-1_ok» : calibrated «2008두13569-1» = lawful := by decide
theorem «2008두13569-2_ok» : calibrated «2008두13569-2» = unlawful := by decide
theorem «2008두10133-1_ok» : calibrated «2008두10133-1» = unlawful := by decide
theorem «2008두4275-1_ok» : calibrated «2008두4275-1» = lawful := by decide
theorem «2012두720-1_ok» : calibrated «2012두720-1» = lawful := by decide
theorem «2011두10959-1_ok» : calibrated «2011두10959-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2001두5255-1_literal» : literal «2001두5255-1» = unlawful := by decide
theorem «2003두9886-3_literal» : literal «2003두9886-3» = lawful := by decide
theorem «2003두9886-4_literal_fails» : literal «2003두9886-4» ≠ lawful := by decide
theorem «2003두9886-5_literal» : literal «2003두9886-5» = lawful := by decide
theorem «2004두14373-1_literal» : literal «2004두14373-1» = lawful := by decide
theorem «2006두9207-1_literal» : literal «2006두9207-1» = unlawful := by decide
theorem «2005두13148-3_literal» : literal «2005두13148-3» = lawful := by decide
theorem «2005두5604-1_literal» : literal «2005두5604-1» = lawful := by decide
theorem «2005두5604-2_literal» : literal «2005두5604-2» = lawful := by decide
theorem «2005두5604-3_literal_fails» : literal «2005두5604-3» ≠ lawful := by decide
theorem «2005두5604-4_literal» : literal «2005두5604-4» = lawful := by decide
theorem «2008두13569-1_literal» : literal «2008두13569-1» = lawful := by decide
theorem «2008두13569-2_literal» : literal «2008두13569-2» = unlawful := by decide
theorem «2008두10133-1_literal» : literal «2008두10133-1» = unlawful := by decide
theorem «2008두4275-1_literal» : literal «2008두4275-1» = lawful := by decide
theorem «2012두720-1_literal» : literal «2012두720-1» = lawful := by decide
theorem «2011두10959-1_literal» : literal «2011두10959-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2001두5255-1", «2001두5255-1», unlawful),
  ("2003두9886-3", «2003두9886-3», lawful),
  ("2003두9886-4", «2003두9886-4», lawful),
  ("2003두9886-5", «2003두9886-5», lawful),
  ("2004두14373-1", «2004두14373-1», lawful),
  ("2006두9207-1", «2006두9207-1», unlawful),
  ("2005두13148-3", «2005두13148-3», lawful),
  ("2005두5604-1", «2005두5604-1», lawful),
  ("2005두5604-2", «2005두5604-2», lawful),
  ("2005두5604-3", «2005두5604-3», lawful),
  ("2005두5604-4", «2005두5604-4», lawful),
  ("2008두13569-1", «2008두13569-1», lawful),
  ("2008두13569-2", «2008두13569-2», unlawful),
  ("2008두10133-1", «2008두10133-1», unlawful),
  ("2008두4275-1", «2008두4275-1», lawful),
  ("2012두720-1", «2012두720-1», lawful),
  ("2011두10959-1", «2011두10959-1», lawful)
]

end VJK.Gift.EstateBase.Calibration
