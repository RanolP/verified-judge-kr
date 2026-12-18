import VerifiedJudgeKr.PIT.Withholding

/-!
# 원천징수 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/pit127/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Withholding.Holdout

open Verdict

/-- 80누192-1 (선고 19801209). 법인세법상 인정상여에 대한 원천세의 과세요건은 소득금액변동통지서가 법인에 송달된 때 발생하므로, 정리절차개시결정(1978.5.27.) 후인 1978.8.7. 송달된 이 사건 원천세 채권은 회사정리법 제119조의 공익채권이다. 원심이 부과처분을 적법하다고 본 판단을 지지하고, 정리채권임을 전제로 한 원고 상고를 배척했다. -/
def «80누192-1» : Facts := { date := 19780807, income := some .deemed, subject := some true, payer := some true, paid := some true }

/-- 83누344-1 (선고 19830927). 피고는 치안본부 통보만으로 원고가 1981.1.1.~10.31. 사채이자 120,600,000원을 지급하였다고 보아 원천징수 세액을 부과했으나, 원심은 이자 지급사실을 인정할 증거가 없다고 하였다. 대법원은 이 사실인정을 지지하여 지급을 전제로 한 부과처분은 위법하다고 했다. -/
def «83누344-1» : Facts := { date := 19830927, income := some .interest, subject := some true, paid := some false }

/-- 83누686-2 (선고 19840313). 원천징수 소득세의 납세고지는 원천징수의무자에 대한 징수처분이고, 그 기재사항은 필요적 기재요건이므로 과세표준 등 기재를 누락한 징수처분은 위법하다. 취소를 명한 원심을 지지했다. -/
def «83누686-2» : Facts := { date := 19840313, income := some .dividend, payer := some true }

/-- 83누686-3 (선고 19840313). 갑종근로소득세 원천징수분 역시 징수처분으로서 납세고지서 필요적 기재사항을 누락하였으므로 위법하다는 원심을 지지했다. -/
def «83누686-3» : Facts := { date := 19840313, income := some .employment, payer := some true }

/-- 84누267-3 (선고 19851008). 급여는 국내지점이 아니라 본사가 수표로 직접 지급하였으므로 국외 외국법인으로부터 받은 을종근로소득이고, 소득세법 제142조 제1항은 을종근로소득의 원천징수의무를 규정하지 않으므로 원천제세 부과처분은 위법하다. 국내지점 경비로 계상했다는 사정만으로 국내지점 지급으로 볼 수 없다는 원심을 지지했다. -/
def «84누267-3» : Facts := { date := 19851008, income := some .employment, subject := some false, payer := some true, paid := some true }

/-- 86누323-1 (선고 19861028). 대표자 인정상여는 법인이 소득금액변동통지서를 받은 날(1984.7.24.) 지급한 것으로 의제되나, 대표자 권태흥은 그 전인 1983.11.15. 사망하여 원천납세의무가 성립할 수 없고 이를 전제로 한 법인의 원천징수의무도 성립하지 않는다. 과세처분을 위법하다고 본 원심을 지지했다. -/
def «86누323-1» : Facts := { date := 19840724, income := some .deemed, subject := some false, payer := some true, paid := some false }

/-- 87누102-1 (선고 19880119). 채권자 불분명 사채이자로 손금불산입·익금산입되어 대표자 상여로 처분된 이상 그 금액은 대표자에게 귀속된 것으로 보아야 하므로, 법인은 갑종근로소득세 원천징수의무만 있고 채권자에 대한 이자소득세 원천징수의무는 없다. 이자소득세 부과처분을 적법하다고 본 원심을 파기했다(1983·1984년분 및 1985.1.1.~6.30. 지급분 모두). -/
def «87누102-1» : Facts := { date := 19880119, income := some .interest, subject := some false, payer := some true, paid := some true }

/-- 87누407-1 (선고 19880927). 퇴직 당시 퇴직급여 권리가 분쟁으로 성숙·확정되지 않았고, 1985.4.10. 가집행선고부 판결에 따라 항소하면서 지급한 금원은 잠정적 가집행 지급물로서 원천징수의무가 발생하는 소득금액의 지급이 아니다. 원천징수의무를 부정하고 부과처분을 취소한 원심을 지지했다. -/
def «87누407-1» : Facts := { date := 19850410, income := some .retirement, subject := some false, payer := some true, paid := some false }

/-- 85누451-1 (선고 19890314). 별지4 채권자들은 원고에 대한 1984.4.29. 징수처분 전에 이자소득을 종합소득세에 합산하여 전액 납부하였으므로 원천납세의무가 소멸하였고, 그 후 원천징수의무자에게 한 이자소득세·방위세 징수처분은 원천징수의무 없는 자에 대한 징수 또는 이중징수로서 무효이다. 취소사유일 뿐 무효가 아니라고 한 원심을 파기했다. -/
def «85누451-1» : Facts := { date := 19890314, income := some .interest, subject := some true, payer := some true, paid := some true }

/-- 85누451-2 (선고 19890314). 원천징수납부불성실가산세는 기한 내 미납부 위반사실이 있으면 발생하므로 그 후 원천납세의무자의 납부로 소득세 납세의무가 소멸해도 가산세 납부의무는 소멸하지 않는다는 원심을 지지했다. -/
def «85누451-2» : Facts := { date := 19890314, income := some .interest, subject := some true, payer := some true, paid := some true }

/-- 85누451-3 (선고 19890314). 처분의 위법 판단 기준시는 처분 당시이므로, 징수처분 후 원천납세의무자가 종합소득세로 납부하여 원천징수의무가 소멸하더라도 당초 적법한 징수처분이 소급하여 무효로 되지는 않는다는 원심을 지지했다. -/
def «85누451-3» : Facts := { date := 19890314, income := some .interest, subject := some true, payer := some true, paid := some true }

/-- 86누33-1 (선고 19890411). 원고들이 어음을 할인받으며 액면금에서 이자상당액을 공제한 금원만 받은 사실은 인정되나 이자를 현실적으로 지급하였다고 인정할 자료가 없다. 지급사실을 인정해 원천징수의무를 긍정한 원심은 증거 없는 사실인정 또는 심리미진이라 하여 파기했다. -/
def «86누33-1» : Facts := { date := 19890411, income := some .interest, subject := some true, payer := some true, paid := some false }

/-- 86누33-2 (선고 19890411). 김종무가 사례금 대부분을 실제 할인자들에게 전달하여 전액이 그의 소득은 아니지만, 원고들이 사례금을 지급한 이상 전달자를 거쳐 제3자가 실지소득자가 되더라도 원천징수의무가 있으므로 원심의 잘못은 결과에 영향이 없다고 했다. -/
def «86누33-2» : Facts := { date := 19890411, income := some .otherIncome, subject := some true, payer := some true, paid := some true }

/-- 86누33-3 (선고 19890411). 원고들은 대외합작은행 설립을 공동 추진하며 어음거래를 한 공동사업자이므로 국세기본법 제25조 제1항에 따라 이 사건 세금을 연대 납부할 의무가 있다는 원심을 지지했다. -/
def «86누33-3» : Facts := { date := 19890411, payer := some true }

/-- 88누9978-3 (선고 19890808). 커미션이 근로소득이라는 판단은 정당하나, 국외 지점이 직접 지급한 것이라면 을종근로소득이어서 외국법인에게 원천징수의무가 없다. 원심이 지급 주체를 가리지 않고 원천징수의무를 인정한 것은 법리오해라 하여 1984·1985년 귀속 갑종근로소득세 등 부분을 파기환송했다. -/
def «88누9978-3» : Facts := { date := 19890808, income := some .employment, paid := some true }

theorem «80누192-1_ok» : calibrated «80누192-1» = lawful := by decide
theorem «83누344-1_ok» : calibrated «83누344-1» = unlawful := by decide
theorem «83누686-2_fail» : calibrated «83누686-2» ≠ unlawful := by decide
theorem «83누686-3_fail» : calibrated «83누686-3» ≠ unlawful := by decide
theorem «84누267-3_ok» : calibrated «84누267-3» = unlawful := by decide
theorem «86누323-1_ok» : calibrated «86누323-1» = unlawful := by decide
theorem «87누102-1_ok» : calibrated «87누102-1» = unlawful := by decide
theorem «87누407-1_ok» : calibrated «87누407-1» = unlawful := by decide
theorem «85누451-1_fail» : calibrated «85누451-1» ≠ unlawful := by decide
theorem «85누451-2_ok» : calibrated «85누451-2» = lawful := by decide
theorem «85누451-3_ok» : calibrated «85누451-3» = lawful := by decide
theorem «86누33-1_fail» : calibrated «86누33-1» ≠ undetermined := by decide
theorem «86누33-2_ok» : calibrated «86누33-2» = lawful := by decide
theorem «86누33-3_ok» : calibrated «86누33-3» = lawful := by decide
theorem «88누9978-3_ok» : calibrated «88누9978-3» = undetermined := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «80누192-1_literal» : literal «80누192-1» = lawful := by decide
theorem «83누344-1_literal» : literal «83누344-1» = unlawful := by decide
theorem «83누686-2_literal_fails» : literal «83누686-2» ≠ unlawful := by decide
theorem «83누686-3_literal_fails» : literal «83누686-3» ≠ unlawful := by decide
theorem «84누267-3_literal» : literal «84누267-3» = unlawful := by decide
theorem «86누323-1_literal» : literal «86누323-1» = unlawful := by decide
theorem «87누102-1_literal» : literal «87누102-1» = unlawful := by decide
theorem «87누407-1_literal» : literal «87누407-1» = unlawful := by decide
theorem «85누451-1_literal_fails» : literal «85누451-1» ≠ unlawful := by decide
theorem «85누451-2_literal» : literal «85누451-2» = lawful := by decide
theorem «85누451-3_literal» : literal «85누451-3» = lawful := by decide
theorem «86누33-1_literal_fails» : literal «86누33-1» ≠ undetermined := by decide
theorem «86누33-2_literal» : literal «86누33-2» = lawful := by decide
theorem «86누33-3_literal» : literal «86누33-3» = lawful := by decide
theorem «88누9978-3_literal_fails» : literal «88누9978-3» ≠ undetermined := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("80누192-1", «80누192-1», lawful),
  ("83누344-1", «83누344-1», unlawful),
  ("83누686-2", «83누686-2», unlawful),
  ("83누686-3", «83누686-3», unlawful),
  ("84누267-3", «84누267-3», unlawful),
  ("86누323-1", «86누323-1», unlawful),
  ("87누102-1", «87누102-1», unlawful),
  ("87누407-1", «87누407-1», unlawful),
  ("85누451-1", «85누451-1», unlawful),
  ("85누451-2", «85누451-2», lawful),
  ("85누451-3", «85누451-3», lawful),
  ("86누33-1", «86누33-1», undetermined),
  ("86누33-2", «86누33-2», lawful),
  ("86누33-3", «86누33-3», lawful),
  ("88누9978-3", «88누9978-3», undetermined)
]

end VJK.PIT.Withholding.Holdout
