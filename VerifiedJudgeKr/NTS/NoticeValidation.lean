import VerifiedJudgeKr.NTS.Notice

/-!
# 납세고지의 방식과 하자 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/ntc9/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Notice.Validation

open Verdict

/-- 2014두44434-1 (선고 20150320). 납세고지서에 과세표준 120,173,800원, 세율 36%, 산출세액 43,262,568원 등 본세의 과세표준과 세액의 산출근거가 명시되어 있으므로, 세액산출의 실질적 근거와 경로 등이 없다고 하여 본세 납세고지가 위법하다고 볼 수 없다고 판단. 원심(하자가 과세예고통지로 보완·치유되었다는 이유)은 이유 설시가 다소 부적절하나 결론은 정당하다고 하여 이 부 -/
def «2014두44434-1» : Facts := { date := 20120608, issued := some true, amount := some true, basis := some true, base := some true, rate := some true, separate := some true, priorGiven := some true, recovery := some false, latePenaltyOnly := some false, posture := some .revocation }

/-- 2014두44434-2 (선고 20150320). 납세고지서에 두 가산세가 종류별로 구분되지 않은 채 합계액 73,790,939원만 기재되어 관계 법령이 요구하는 기재사항을 누락한 하자가 있고, 과세예고통지서 등에도 가산세가 종류별로 구분기재되어 있지 않아 하자가 보완·치유되었다고 볼 수 없다고 판단. 불복에 지장이 없었으므로 하자가 치유되었다는 원심 판단을 배척하고 가산세 부분을 파기환송(대법원 법리 방 -/
def «2014두44434-2» : Facts := { date := 20120608, issued := some true, amount := some true, basis := some false, separate := some false, priorGiven := some true, priorComplete := some false, recovery := some false, latePenaltyOnly := some false, posture := some .revocation }

/-- 2017두38645-1 (선고 20190704). 납세고지서에 과세표준 590억 원과 산출세액 147억 5,000만 원은 기재되었으나 세율은 '0.00%'로 잘못 기재됨(rate_stated=false는 정당한 세율이 적히지 않았다는 뜻). 대법원은 과세표준·산출세액에 비추어 명백한 오기임을 알 수 있고, '안내말씀'란에 당초 20% 세율이 과소 적용되어 증액경정한다는 취지가 명시되어 정당한 세율 25%를 -/
def «2017두38645-1» : Facts := { date := 20130801, issued := some true, amount := some true, basis := some true, base := some true, rate := some false, recovery := some false, latePenaltyOnly := some false, posture := some .revocation }

/-- 2017두51174-2 (선고 20201029). 대법원은 위 부기 사항은 구 국세징수법 제9조 제1항의 필요적 기재사항으로 보기 어렵고 누락되어도 불복에 지장을 받는다고 단정하기 어려우며, 더욱이 그 뜻이 처분에 앞서 보낸 세무조사결과통지에 기재되어 있어 하자는 보완·치유되었다고 보아 법인세 납세고지가 위법하지 않다고 판단. 원심은 세무서장이 경정하였으므로 후문이 적용되지 않아 하자가 없다고 보았는데,  -/
def «2017두51174-2» : Facts := { date := 20201029, issued := some true, special := some false, priorGiven := some true, priorComplete := some true, recovery := some false, latePenaltyOnly := some false, posture := some .revocation }

/-- 2024두46736-1 (선고 20260903). 납세고지서에는 과세표준과 산출세액, 가산세액이 기재됨(원심 인정). 대법원은 2017, 2018 사업연도분은 신고 이후 최초의 과세처분이므로 납세고지서 기재 내용만으로도 신고 이후 증액된 본세와 가산세의 세액 특정이 가능하였다고 판단. 누적 수치라는 점이 드러나지 않아 증액분을 구분하여 알 수 없으므로 위법하다고 본 원심을 법리오해·심리미진으로 파기환송(대 -/
def «2024두46736-1» : Facts := { date := 20190902, issued := some true, amount := some true, basis := some true, base := some true, priorGiven := some true, recovery := some false, latePenaltyOnly := some false, posture := some .revocation }

/-- 2024두46736-2 (선고 20260903). 납세고지서에는 과세표준과 산출세액, 가산세액이 누적 수치로 기재됨(원심 인정). 대법원은 당초 납세고지서와 후속 납세고지서가 순차로 적법하게 송달된 이상 납세의무자가 이를 비교·대조하여 증액된 과세표준과 세액 및 산출근거를 특정하여 확인할 수 있었고, 나중의 납세고지서만으로 특정 가능할 것을 요한다고 보기 어렵다고 판단. 또 세무조사결과통지서에 당초 산출세 -/
def «2024두46736-2» : Facts := { date := 20190902, issued := some true, amount := some true, base := some true, priorGiven := some true, recovery := some false, latePenaltyOnly := some false, posture := some .revocation }

theorem «2014두44434-1_ok» : calibrated «2014두44434-1» = lawful := by decide
theorem «2014두44434-2_ok» : calibrated «2014두44434-2» = unlawful := by decide
theorem «2017두38645-1_fail» : calibrated «2017두38645-1» ≠ lawful := by decide
theorem «2017두51174-2_ok» : calibrated «2017두51174-2» = lawful := by decide
theorem «2024두46736-1_ok» : calibrated «2024두46736-1» = lawful := by decide
theorem «2024두46736-2_ok» : calibrated «2024두46736-2» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014두44434-1_literal» : literal «2014두44434-1» = lawful := by decide
theorem «2014두44434-2_literal» : literal «2014두44434-2» = unlawful := by decide
theorem «2017두38645-1_literal_fails» : literal «2017두38645-1» ≠ lawful := by decide
theorem «2017두51174-2_literal» : literal «2017두51174-2» = lawful := by decide
theorem «2024두46736-1_literal» : literal «2024두46736-1» = lawful := by decide
theorem «2024두46736-2_literal» : literal «2024두46736-2» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014두44434-1", «2014두44434-1», lawful),
  ("2014두44434-2", «2014두44434-2», unlawful),
  ("2017두38645-1", «2017두38645-1», lawful),
  ("2017두51174-2", «2017두51174-2», lawful),
  ("2024두46736-1", «2024두46736-1», lawful),
  ("2024두46736-2", «2024두46736-2», lawful)
]

end VJK.NTS.Notice.Validation
