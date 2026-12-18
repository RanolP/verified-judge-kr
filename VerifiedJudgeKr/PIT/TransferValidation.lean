import VerifiedJudgeKr.PIT.Transfer

/-!
# 양도 해당 여부 validation 판례 (규칙 고정 후)

`scripts/pit88/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Transfer.Validation

open Verdict

/-- 2014두44076-1 (선고 20150226). 원고가 토지·건물을 매도하고 잔금까지 받았으나 이후 분쟁으로 2013. 7. 3. 매매계약을 합의해제하고 대금 상당을 사실상 반환·정산하였다. 합의해제로 매매계약의 효력이 소급 상실되었고 가장행위로 볼 수도 없으므로 양도소득을 전제로 한 처분은 위법하다고 본 원심을 지지하고 피고 상고를 기각하였다. -/
def «2014두44076-1» : Facts := { date := 20080820, cause := some .sale, forValue := some true, transferred := some true, void := some false, rescinded := some true, ownerTaxed := some true }

/-- 2013두12652-1 (선고 20150827). 원고가 펀드들에 주식을 양도하고 대금 수령·명의개서를 마친 뒤, 회사 실적 악화로 투자금 및 투자수익 지급약정에 따라 당초 대금에 수익금을 가산한 금액으로 주식을 환매하였다. 이 환매는 당초 계약의 해제나 해제조건 성취에 따른 원상회복이 아니라 별개의 새로운 매매이므로 당초 주식 양도가 없어지지 않는다. 양도가 소멸했다고 본 원심을 법리오해로 파기환송하였다 -/
def «2013두12652-1» : Facts := { date := 20070507, cause := some .sale, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 2016두45400-1 (선고 20161110). 원고가 공유 부동산을 의료법인에 증여하면서 근저당 피담보채무를 인수시키고 소유권이전등기를 마쳤다. 채권자들이 채무인수를 거절하였더라도 중첩적 채무인수로서 수증자가 채무를 확정적으로 부담하므로 인수채무액 상당은 양도소득세 과세대상이라고 보아, 원심의 이유 설시 일부는 부적절하나 결론을 지지하고 상고를 기각하였다. -/
def «2016두45400-1» : Facts := { date := 20120529, cause := some .giftWithDebt, forValue := some true, transferred := some true, void := some false, rescinded := some false, debtAssumed := some true, ownerTaxed := some true }

/-- 2020두53699-1 (선고 20210408). 근저당권 실행 경매는 소득세법 제88조의 양도에 해당하고, 양도인은 물상보증인이며 매각대금은 그의 양도소득이다. 구상권은 대위변제 효과로 생기는 것이지 경매의 대가가 아니므로 채무자 파산으로 구상권을 행사할 수 없어도 양도소득 성립에 영향이 없다. 이를 후발적 경정청구사유로 보아 처분을 위법하다고 한 원심을 파기환송하였다. -/
def «2020두53699-1» : Facts := { date := 20161012, cause := some .auction, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

theorem «2014두44076-1_ok» : calibrated «2014두44076-1» = notTransfer := by decide
theorem «2013두12652-1_ok» : calibrated «2013두12652-1» = transfer := by decide
theorem «2016두45400-1_ok» : calibrated «2016두45400-1» = transfer := by decide
theorem «2020두53699-1_ok» : calibrated «2020두53699-1» = transfer := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014두44076-1_literal_fails» : literal «2014두44076-1» ≠ notTransfer := by decide
theorem «2013두12652-1_literal» : literal «2013두12652-1» = transfer := by decide
theorem «2016두45400-1_literal» : literal «2016두45400-1» = transfer := by decide
theorem «2020두53699-1_literal» : literal «2020두53699-1» = transfer := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014두44076-1", «2014두44076-1», notTransfer),
  ("2013두12652-1", «2013두12652-1», transfer),
  ("2016두45400-1", «2016두45400-1», transfer),
  ("2020두53699-1", «2020두53699-1», transfer)
]

end VJK.PIT.Transfer.Validation
