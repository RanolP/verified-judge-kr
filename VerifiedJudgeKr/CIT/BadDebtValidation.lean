import VerifiedJudgeKr.CIT.BadDebt

/-!
# 대손금·대손충당금 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/cit34/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.BadDebt.Validation

open Verdict

/-- 2012두4111-1 (선고 20150115). 피합병법인 국민카드가 의제사업연도(2003. 1. 1.~2003. 9. 30.) 결산에서 대손충당금을 설정하지 않았고, 원고가 채권을 장부가액으로 승계한 뒤 2003 사업연도 결산에서 1,266,405,343,264원을 '합병관련대손충당금전입액 등'으로 계상하였다. 대손충당금은 결산조정사항으로 설정 여부가 법인의 선택이므로 원고가 합병 후 설정하여 손금에  -/
def «2012두4111-1» : Facts := { date := 20031231, disp := some .denyReserve, exists_ := some true, financial := some true, reserveBooked := some 1266405343264 }

/-- 2013두17534-1 (선고 20160114). 원고는 채무자 피엠코리아 건물에 제2순위 근저당권을 설정하였고 그 일부를 국민은행에 양도하였는데, 2005. 12. 28. 경매 배당 후에도 569,406,680원을 회수하지 못하였다. 근저당권부 채권을 양도하지 않고 직접 배당받았더라도 이 채권을 회수할 수 없는 것은 마찬가지라고 보아, 대손금으로 손금에 산입할 수 있다는 원심 결론을 지지하고 피고의 상고 -/
def «2013두17534-1» : Facts := { date := 20160114, disp := some .denyLoss, ground := some .insolvency, exists_ := some true, uncollectible := some true, mortgage := some true, guarantee := some false }

/-- 2013두17534-2 (선고 20160114). 원고는 2004. 7. 16.부터 2005. 9. 1.까지 국민은행에 합계 7,757,701,044원의 대출금채무를 상환하였으나 그 구상채권을 회수할 수 없게 되었다. 시행령 조항에 열거되지 않은 채무보증이라도 입법 목적에 위배되지 않으면 손금산입할 수 있다고 본 원심을 배척하고, 원고의 연대보증은 시행령 제61조 제4항이 열거한 유형이 아니므로 구상채권의 -/
def «2013두17534-2» : Facts := { date := 20160114, disp := some .denyLoss, exists_ := some true, uncollectible := some true, guarantee := some true, guaranteeExempt := some false }

/-- 2017두36588-1 (선고 20170907). 피합병법인 씨앤우방의 이디도시개발에 대한 채권은 합병 당시 이미 회수불능이 객관적으로 확정되었으므로 그 대손금은 법인세법 시행령 제19조의2 제1항 제8호 및 제4항에 따라 피합병법인의 합병등기일이 속하는 사업연도의 손금으로 산입하여야 한다는 원심을 지지하였다. 원고(합병법인)는 이 채권을 인수하여 대손금으로 손금에 산입하였으나 받아들여지지 않았다. 회수불 -/
def «2017두36588-1» : Facts := { date := 20170907, disp := some .denyLoss, ground := some .insolvency, exists_ := some true, uncollectible := some true, booked := some true }

/-- 2014두2256-1 (선고 20171222). 원고는 2004. 8. 12. 에어미디어에 90억 원을 대여하고 2005. 7. 4. 그 원리금과 상계하여 전환사채를 취득한 뒤 2008. 3. 14. 매도하여 처분손실을 인식하였다. 대여행위 당시를 기준으로 특수관계자에 대한 업무무관 가지급금인지 판단한 원심을 배척하고, 채권 처분 당시를 기준으로 판단하여야 하는데 2005. 5. 10. 주식 매도로 특수 -/
def «2014두2256-1» : Facts := { date := 20081231, disp := some .denyLoss, exists_ := some true, relatedAtLoan := some true, relatedAtLoss := some false, unrelatedBiz := some true, loanDate := some 20040812 }

theorem «2012두4111-1_ok» : calibrated «2012두4111-1» = unlawful := by decide
theorem «2013두17534-1_ok» : calibrated «2013두17534-1» = unlawful := by decide
theorem «2013두17534-2_ok» : calibrated «2013두17534-2» = lawful := by decide
theorem «2017두36588-1_fail» : calibrated «2017두36588-1» ≠ lawful := by decide
theorem «2014두2256-1_ok» : calibrated «2014두2256-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2012두4111-1_literal» : literal «2012두4111-1» = unlawful := by decide
theorem «2013두17534-1_literal» : literal «2013두17534-1» = unlawful := by decide
theorem «2013두17534-2_literal» : literal «2013두17534-2» = lawful := by decide
theorem «2017두36588-1_literal_fails» : literal «2017두36588-1» ≠ lawful := by decide
theorem «2014두2256-1_literal_fails» : literal «2014두2256-1» ≠ unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2012두4111-1", «2012두4111-1», unlawful),
  ("2013두17534-1", «2013두17534-1», unlawful),
  ("2013두17534-2", «2013두17534-2», lawful),
  ("2017두36588-1", «2017두36588-1», lawful),
  ("2014두2256-1", «2014두2256-1», unlawful)
]

end VJK.CIT.BadDebt.Validation
