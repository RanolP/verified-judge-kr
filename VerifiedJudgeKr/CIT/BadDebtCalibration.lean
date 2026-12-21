import VerifiedJudgeKr.CIT.BadDebt

/-!
# 대손금·대손충당금 보정용 판례 (2000~2014년 선고)

`scripts/cit34/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.BadDebt.Calibration

open Verdict

/-- 2001두489-1 (선고 20020924). 한주케미칼이 1996. 12. 28. 부도난 한주개발에 대한 구상금·대여금 채권을 1996 사업연도에 대손금으로 계상하였으나, 사업연도 종료일 기준으로 채무자 재산에 대한 경매 등 정리가 시작되지도 않았고 대위변제 상당 부분은 1997년에 이루어졌으며 결손처리는 채무자 자산상태 확인 없이 자의적으로 이루어졌다. 1996 사업연도에 회수불능이 객관적으로 확정 -/
def «2001두489-1» : Facts := { date := 19961231, disp := some .denyLoss, ground := some .insolvency, exists_ := some true, uncollectible := some false, booked := some true, guarantee := some true }

/-- 2002두7227-1 (선고 20031211). 원심은 대여금 원리금이 1998 사업연도에 전혀 회수불가능한 상태였으므로 대손금으로 회계처리했는지와 관계없이 인정이자를 익금에 산입할 수 없다고 보았다. 대법원은 인정이자도 회수불능 여부와 관계없이 먼저 익금에 산입된 다음 대손금에 해당하면 손금에 산입되는 것이고, 회수불능형 대손은 법인이 대손으로 회계처리한 때에 한하여 손금이 되는데 이 사건 인정이자는  -/
def «2002두7227-1» : Facts := { date := 19981231, disp := some .includeIncome, ground := some .insolvency, exists_ := some true, uncollectible := some true, booked := some false }

/-- 2002두9254-2 (선고 20040409). 원고가 전 대표이사에 대한 횡령 손해배상채권에 대해 1998 사업연도에 5억여 원의 대손충당금을 설정하였다. 대손충당금을 설정하여 손비로 인정받을 수 있는 채권은 외상매출금·대여금 기타 이에 준하는 채권에만 가능하고 횡령행위로 인한 손해배상채권은 포함되지 않는다는 원심을 지지하였다. -/
def «2002두9254-2» : Facts := { date := 19981231, disp := some .denyReserve, claim := some .tortDamages, exists_ := some true }

/-- 2003두6870-1 (선고 20040923). 원고는 1980년 회사정리개시 당시 부외부채에 맞추어 특수관계자에 대한 가지급금 채권을 허위로 계상하고 인정이자를 가산해 오다가 1998 사업연도에 장부상 소멸시키며 대손금으로 처리하였다. 당초부터 존재하지 않았던 가공의 채권을 기업회계상 바로잡는다고 하여 손금산입이 허용되는 대손금에 해당한다고 볼 수 없다는 원심을 지지하였다. -/
def «2003두6870-1» : Facts := { date := 19981231, disp := some .denyLoss, exists_ := some false, booked := some true }

/-- 2003두14802-1 (선고 20041125). 원심은 한보철강이 부도를 내고 회사정리개시결정을 받았으므로 1998. 3. 31. 결산 당시 리스료 채권이 성숙·확정되지 않았다고 보았다. 대법원은 정리계획에 따라 원금 일부를 분할상환받기로 되어 있었고 법령은 정리계획인가결정에 따라 회수불능으로 확정된 채권을 대손금으로 정하고 있으므로, 회사정리개시결정과 재정상태 악화만으로는 객관적으로 회수불능이 되었다고 -/
def «2003두14802-1» : Facts := { date := 19980331, disp := some .includeIncome, ground := some .insolvency, exists_ := some true, uncollectible := some false }

/-- 2003두797-1 (선고 20050526). 원심은 매수인이 부도·폐업하여 지연이자 중 근저당권으로 담보되지 않는 부분은 권리가 확정되지 않았다고 보았다. 대법원은 채무자의 자산부족으로 이자채권이 변제될 가능성이 없다면 회수불능으로 확정된 때에 대손금으로 처리할 사유가 될 뿐이고, 근저당권·지상권 행사로 채권최고액을 넘어 변제받을 가능성도 배제할 수 없으며 원고 스스로 미수수익으로 계상해 왔고 대손처 -/
def «2003두797-1» : Facts := { date := 20050526, disp := some .includeIncome, ground := some .insolvency, exists_ := some true, uncollectible := some false, booked := some false, mortgage := some true }

/-- 2005두4731-2 (선고 20061123). 원고가 연대책임에 따라 보증채무를 대위변제할 당시 주채무자 경희종합건설은 이미 부도로 국세결손처분을 받아 구상채권을 행사할 수 없는 상태였고 다른 공동보증인에 대한 구상채권도 발생할 여지가 없었다. 대법원은 이 구상채권은 대위변제 당시 이미 회수할 수 없는 채권으로서 당해 사업연도에 귀속된 대손금으로 보아 손금에 산입함이 상당하다고 하였다. 채무보증 구상채 -/
def «2005두4731-2» : Facts := { date := 20001231, disp := some .denyLoss, ground := some .insolvency, exists_ := some true, uncollectible := some true, guarantee := some true }

/-- 2005두4731-3 (선고 20061123). 세원건설은 화의인가결정을 받아 2004년 이후부터 구상권 행사가 가능한 상태였으므로 대위변제 당시 대손요건을 충족하였다고 볼 수 없어 곧바로 당해 사업연도의 손금으로 산입할 수 없다. 이를 심리하지 않고 처분 전부를 취소한 원심을 2000 사업연도 부분에 한하여 파기환송하였다. -/
def «2005두4731-3» : Facts := { date := 20001231, disp := some .denyLoss, ground := some .insolvency, exists_ := some true, uncollectible := some false, guarantee := some true }

/-- 2006두1098-3 (선고 20080710). 1995. 1.경 채무자 연방여행사는 부도가 나고 대표이사가 자금을 횡령한 뒤 잠적하여 사실상 폐업 상태였고 집행할 자산이 없었으며, 가압류한 대표이사 부부 부동산에도 선순위 근저당권·국세압류가 있어 배당받을 여지가 없었다. 원고가 대손금으로 계상한 1995 사업연도 당시 이미 사업폐지로 회수가 객관적으로 불가능하였으므로 그 사업연도의 대손금에 해당한다는  -/
def «2006두1098-3» : Facts := { date := 19951231, disp := some .denyLoss, ground := some .insolvency, exists_ := some true, uncollectible := some true, booked := some true }

/-- 2007두10389-2 (선고 20090709). 원고가 광고대행사로부터 광고대금 명목으로 1998·1999 사업연도에 교부받은 어음상의 채권들은 모두 부도발생일부터 6월 이상 경과하였다. 법령이 대손금의 하나로 정한 부도발생일부터 6월 이상 경과한 수표 또는 어음상의 채권에 해당하여 손금에 산입할 수 있다는 원심을 지지하였다. -/
def «2007두10389-2» : Facts := { date := 19981231, disp := some .denyLoss, ground := some .dishonor, claim := some .noteOrDue, exists_ := some true, sixMonths := some true }

/-- 2007두23309-2 (선고 20100527). 피고는 특수관계자 화양건업에 대한 미회수 공사대금 전액을 업무무관 가지급금으로 보아 대손충당금 계상액을 손금불산입하였고 원심도 이를 지지하였다. 대법원은 화양건업은 분양 외에 수익사업이 없고 분양수입으로는 공사대금 전부를 변제하기 어려웠으므로 변제자력을 넘는 부분까지 정당한 사유 없이 회수를 지연하였다고 보기 어렵다고 하여 원심을 파기환송하였다(기대 결론은 -/
def «2007두23309-2» : Facts := { date := 20001231, disp := some .denyReserve, claim := some .noteOrDue, exists_ := some true, relatedAtLoan := some true, relatedAtLoss := some true, unrelatedBiz := some false }

/-- 2007두23309-3 (선고 20100527). 원심은 대부업이 목적사업이 아니라는 이유로 대여금 전액을 업무무관 가지급금으로 보았다. 대법원은 시공사인 원고가 공사를 수주하는 과정에서 시행사에 이주비용 등을 대여한 것으로 볼 여지가 있어 대부업이 목적사업이 아니라는 이유만으로 업무와 무관하다고 단정할 수 없다고 하여 파기환송하였다. 업무관련성은 환송 후 심리에 맡겨졌다. -/
def «2007두23309-3» : Facts := { date := 20001231, disp := some .denyReserve, claim := some .loan, exists_ := some true, relatedAtLoan := some true, relatedAtLoss := some true }

/-- 2008두2156-2 (선고 20100909). 원심은 관리인이 가지급금 채권을 회수절차 없이 대손처리하여 포기하였으므로 채무면제이익이 귀속되었다고 보아 소득처분이 정당하다고 하였다. 대법원은 관리인은 대손처리가 아니라 대손충당금을 설정한 것에 불과하고, 대손충당금 설정은 채권을 자산계정에 둔 채 평가계정을 두는 것이어서 채권포기의 의사표시를 하였다고 볼 다른 사정이 없는 한 채무면제이익이 귀속되었다고  -/
def «2008두2156-2» : Facts := { date := 20001231, disp := some .waiver, claim := some .loan, exists_ := some true, booked := some false, relatedAtLoan := some true, relatedAtLoss := some true, reserveOnly := some true, reserveBooked := some 963928247 }

/-- 2009두14965-1 (선고 20120817). 피고는 원고가 결산 때 금융감독위원회 기준으로 적립하였고 국가 등에 대한 채권에는 적립하지 않았다는 이유로, 국가 등에 대한 채권을 뺀 채권만을 대상으로 금융감독위원회 기준에 따라 한도를 계산하여 초과액을 손금불산입하였고 원심도 이를 지지하였다. 대법원은 결산 때 쓴 적립방법과 관계없이 채권잔액의 2%와 대손실적률 적용액 중 큰 금액도 한도로 고를 수 있고 -/
def «2009두14965-1» : Facts := { date := 20001231, disp := some .denyReserve, exists_ := some true, financial := some true, officeNarrowed := some true }

/-- 2012두6247-1 (선고 20140724). 원심은 특수관계자에 대한 업무무관 가지급금인지는 대여 당시를 기준으로 판단하여야 하므로 대여 당시 특수관계자였던 한국DDS에 대한 대여금은 그 뒤 특수관계가 소멸하였더라도 대손금을 손금에 산입할 수 없다고 보았다. 대법원은 대손사유가 발생할 당시를 기준으로 판단하여야 한다고 하고, 대손사유 발생 시점과 특수관계 소멸 시점을 심리하여 대손사유 발생 당시 특수 -/
def «2012두6247-1» : Facts := { date := 20071231, disp := some .denyLoss, claim := some .loan, exists_ := some true, relatedAtLoan := some true, unrelatedBiz := some true }

theorem «2001두489-1_ok» : calibrated «2001두489-1» = lawful := by decide
theorem «2002두7227-1_ok» : calibrated «2002두7227-1» = lawful := by decide
theorem «2002두9254-2_ok» : calibrated «2002두9254-2» = lawful := by decide
theorem «2003두6870-1_ok» : calibrated «2003두6870-1» = lawful := by decide
theorem «2003두14802-1_ok» : calibrated «2003두14802-1» = lawful := by decide
theorem «2003두797-1_ok» : calibrated «2003두797-1» = lawful := by decide
theorem «2005두4731-2_ok» : calibrated «2005두4731-2» = unlawful := by decide
theorem «2005두4731-3_ok» : calibrated «2005두4731-3» = lawful := by decide
theorem «2006두1098-3_ok» : calibrated «2006두1098-3» = unlawful := by decide
theorem «2007두10389-2_ok» : calibrated «2007두10389-2» = unlawful := by decide
theorem «2007두23309-2_ok» : calibrated «2007두23309-2» = unlawful := by decide
theorem «2007두23309-3_ok» : calibrated «2007두23309-3» = undetermined := by decide
theorem «2008두2156-2_ok» : calibrated «2008두2156-2» = unlawful := by decide
theorem «2009두14965-1_ok» : calibrated «2009두14965-1» = unlawful := by decide
theorem «2012두6247-1_ok» : calibrated «2012두6247-1» = undetermined := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2001두489-1_literal» : literal «2001두489-1» = lawful := by decide
theorem «2002두7227-1_literal_fails» : literal «2002두7227-1» ≠ lawful := by decide
theorem «2002두9254-2_literal_fails» : literal «2002두9254-2» ≠ lawful := by decide
theorem «2003두6870-1_literal» : literal «2003두6870-1» = lawful := by decide
theorem «2003두14802-1_literal» : literal «2003두14802-1» = lawful := by decide
theorem «2003두797-1_literal» : literal «2003두797-1» = lawful := by decide
theorem «2005두4731-2_literal» : literal «2005두4731-2» = unlawful := by decide
theorem «2005두4731-3_literal» : literal «2005두4731-3» = lawful := by decide
theorem «2006두1098-3_literal» : literal «2006두1098-3» = unlawful := by decide
theorem «2007두10389-2_literal» : literal «2007두10389-2» = unlawful := by decide
theorem «2007두23309-2_literal» : literal «2007두23309-2» = unlawful := by decide
theorem «2007두23309-3_literal» : literal «2007두23309-3» = undetermined := by decide
theorem «2008두2156-2_literal_fails» : literal «2008두2156-2» ≠ unlawful := by decide
theorem «2009두14965-1_literal» : literal «2009두14965-1» = unlawful := by decide
theorem «2012두6247-1_literal_fails» : literal «2012두6247-1» ≠ undetermined := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2001두489-1", «2001두489-1», lawful),
  ("2002두7227-1", «2002두7227-1», lawful),
  ("2002두9254-2", «2002두9254-2», lawful),
  ("2003두6870-1", «2003두6870-1», lawful),
  ("2003두14802-1", «2003두14802-1», lawful),
  ("2003두797-1", «2003두797-1», lawful),
  ("2005두4731-2", «2005두4731-2», unlawful),
  ("2005두4731-3", «2005두4731-3», lawful),
  ("2006두1098-3", «2006두1098-3», unlawful),
  ("2007두10389-2", «2007두10389-2», unlawful),
  ("2007두23309-2", «2007두23309-2», unlawful),
  ("2007두23309-3", «2007두23309-3», undetermined),
  ("2008두2156-2", «2008두2156-2», unlawful),
  ("2009두14965-1", «2009두14965-1», unlawful),
  ("2012두6247-1", «2012두6247-1», undetermined)
]

end VJK.CIT.BadDebt.Calibration
