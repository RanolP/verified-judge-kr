import VerifiedJudgeKr.VAT.Taxpayer

/-!
# 부가가치세 납세의무자(사업자) 보정용 판례 (2000~2014년 선고)

`scripts/vat3/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.Taxpayer.Calibration

open Verdict

/-- 99두6071-1 (선고 20001226). 원고가 단기간에 11회에 걸쳐 분할 매도한 것은 전체적으로 부동산매매업을 영위한 사업자로서 재화를 공급한 것으로 보기에 충분하다고 하였다. 슈퍼마켓 경영 목적으로 취득하였다거나 매도대금이 취득가액보다 낮아 손해를 보았다는 사정으로 사업성이 부정되지 않는다. 부동산매매업이 아니라고 본 원심을 파기환송하였다(대법원 법리 방향: 과세 적법). -/
def «99두6071-1» : Facts := { date := 19920824, premise := some true, continuous := some true, registered := some false }

/-- 2001두4849-1 (선고 20021108). 원고가 의료원과 임대차계약을 체결하고 구내식당을 임차한 다음 독립된 사업형태를 갖추고 자신의 계산하에 계속적으로 급식을 제공하였으므로, 의료원에 종속되어 용역만 제공한 것이 아니라 독립된 사업자라고 본 원심을 지지하였다. -/
def «2001두4849-1» : Facts := { date := 20021108, dateIsJudgment := true, premise := some true, form := some true, continuous := some true, independent := some true, actor := some .self }

/-- 2003두12615-1 (선고 20040514). 매입처들은 1998. 10.경부터 1999. 12. 말경까지 계속적·반복적으로 많은 양의 공병을 수집해 공급하였고 금액도 5,100여만~8,000여만 원에 이르므로, 사업자등록 여부에 관계없이 부가가치를 창출할 정도의 사업형태를 갖추고 계속적·반복적 의사로 공급하는 과세사업자라고 본 원심을 지지하였다. 따라서 원고의 공병 취득은 공제특례 대상 거래가 아니다 -/
def «2003두12615-1» : Facts := { date := 20040514, dateIsJudgment := true, premise := some true, form := some true, continuous := some true, registered := some false }

/-- 2003두5754-1 (선고 20050715). 주택조합은 인가를 받아 설립되고 규약·총회·대표자를 갖춘 비법인사단으로서 국세기본법 제13조 제1항 제1호의 법인으로 보는 단체이고, 조합 명의로 사업자등록·도급계약·일반분양을 하고 독립한 계산 아래 사업을 하였으므로 조합이 사업상 독립적으로 재화를 공급한 사업자로서 납세의무자다. 구성원에 불과한 원고들에게 부과한 처분은 위법하다는 원심 결론을 지지하였다. -/
def «2003두5754-1» : Facts := { date := 20050715, dateIsJudgment := true, premise := some true, groupEntity := some true, actor := some .group }

/-- 2005두3851-1 (선고 20060928). 구입·판매 경위, 자동차 회사와의 약정, 대금 결제 상황, 원고의 역할, 내역 관리 등에 비추어 원고는 자기의 계산으로 자동차를 구입하여 자신이 물색한 구매자에게 판매하였다고 보아, 납세의무자인 사업상 독립적으로 재화를 공급하는 자에 해당한다고 한 원심을 지지하였다. 위탁매매에 관한 법리오해 주장을 배척하였다. -/
def «2005두3851-1» : Facts := { date := 20060928, dateIsJudgment := true, premise := some true, actor := some .self }

/-- 2010두8430-1 (선고 20100909). 원고는 집합건물법 제23조에 따라 건물 관리 사업의 시행을 목적으로 설립된 단체로서 건물 관리에 관한 종국적인 권한과 책임을 가지고 주차료를 징수하여 수입금액을 관리·집행하는 업무를 계속적·반복적으로 수행하므로 사업상 독립적으로 용역을 공급하는 사업자라고 본 원심을 지지하였다. 실비변상적 관리비와 별도로 받은 주차료 수입은 과세대상이다. -/
def «2010두8430-1» : Facts := { date := 20100909, dateIsJudgment := true, premise := some true, continuous := some true, independent := some true, registered := some false }

/-- 2011두30281-1 (선고 20120413). 원고는 2004년 과세기간 동안 중개업체 사이트를 통해 게임머니를 매수한 뒤 다른 게임이용자에게 매도하였고, 부가가치를 창출해 낼 수 있는 정도의 사업형태를 갖추고 계속적이고 반복적인 의사로 재화인 게임머니를 공급하였으므로 사업자에 해당한다고 본 원심을 지지하였다. 게임머니가 재화이고 그 매도가 공급이라는 판단도 함께 지지하였다. -/
def «2011두30281-1» : Facts := { date := 20040101, premise := some true, form := some true, continuous := some true }

theorem «99두6071-1_ok» : calibrated «99두6071-1» = lawful := by decide
theorem «2001두4849-1_ok» : calibrated «2001두4849-1» = lawful := by decide
theorem «2003두12615-1_ok» : calibrated «2003두12615-1» = lawful := by decide
theorem «2003두5754-1_ok» : calibrated «2003두5754-1» = unlawful := by decide
theorem «2005두3851-1_ok» : calibrated «2005두3851-1» = lawful := by decide
theorem «2010두8430-1_ok» : calibrated «2010두8430-1» = lawful := by decide
theorem «2011두30281-1_ok» : calibrated «2011두30281-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «99두6071-1_literal» : literal «99두6071-1» = lawful := by decide
theorem «2001두4849-1_literal» : literal «2001두4849-1» = lawful := by decide
theorem «2003두12615-1_literal» : literal «2003두12615-1» = lawful := by decide
theorem «2003두5754-1_literal_fails» : literal «2003두5754-1» ≠ unlawful := by decide
theorem «2005두3851-1_literal» : literal «2005두3851-1» = lawful := by decide
theorem «2010두8430-1_literal» : literal «2010두8430-1» = lawful := by decide
theorem «2011두30281-1_literal» : literal «2011두30281-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("99두6071-1", «99두6071-1», lawful),
  ("2001두4849-1", «2001두4849-1», lawful),
  ("2003두12615-1", «2003두12615-1», lawful),
  ("2003두5754-1", «2003두5754-1», unlawful),
  ("2005두3851-1", «2005두3851-1», lawful),
  ("2010두8430-1", «2010두8430-1», lawful),
  ("2011두30281-1", «2011두30281-1», lawful)
]

end VJK.VAT.Taxpayer.Calibration
