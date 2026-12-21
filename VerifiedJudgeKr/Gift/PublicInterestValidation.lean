import VerifiedJudgeKr.Gift.PublicInterest

/-!
# 공익법인 출연재산 과세가액 불산입·사후관리 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/gift48/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.PublicInterest.Validation

open Verdict

/-- 2011두21447-1 (선고 20170420). 전원합의체 다수의견. 5% 초과 출연이라도 출연자와 내국법인 사이에 특수관계(주주 요건+최대주주 요건)가 있어야 과세할 수 있고, 최대주주 요건은 출연 후 시점을 기준으로 판단하며, 당해 공익법인 보유주식을 합산하려면 출연자가 그 법인 설립에 실질적으로 지배적인 영향력을 행사한 자여야 한다. 설립과정에서 재산을 출연한 것만으로 특수관계를 인정해 처분이 적법 -/
def «2011두21447-1» : Facts := { ground := .stock, date := 20030220, sharesSum := some 108000, stakeBp := some 9000 }

/-- 2016두58659-1 (선고 20210624). 시행령 제37조 제7항 제3호의 합산 대상은 '해당 내국법인과 시행령 제13조 제12항의 특수관계에 있는 출연자'로부터 재산을 출연받은 다른 공익법인이 보유한 주식만을 가리킨다. 출연자(소외인)는 연합뉴스티브이와 그 특수관계가 없으므로 의료법인 을지병원 보유 60만 주를 원고 취득 120만 주에 합산할 수 없고, 합산을 전제로 한 처분은 위법하다. 원심이  -/
def «2016두58659-1» : Facts := { ground := .stock, date := 20110302, faithful := some true, issuerRelated := some false, sharesSum := some 1200000, stakeBp := some 992 }

/-- 2019두56418-1 (선고 20230223). 출연자는 1996년경 오뚜기재단에 170,000주(4.94%)를 출연했고 2015. 11. 17. 미술관 3,000주(0.09%), 교회 17,000주(0.49%), 밀알재단(성실공익법인) 10,000주(0.29%)를 출연했다. 대법원은 성실·일반공익법인 출연분을 가중치 없이 단순 합산하고 출연자가 다른 공익법인에 출연한 주식도 합산한다는 원심을 지지하여  -/
def «2019두56418-1» : Facts := { ground := .stock, date := 20151117, faithful := some false }

/-- 2019두56418-2 (선고 20230223). 원심은 같은 날 출연받았으면 선후관계가 있어도 동시에 출연받은 것으로 보아 한도 내 2,000주를 출연 비율로 안분한 증액경정처분이 적법하다고 했다. 대법원은 각 출연 시점을 기준으로 개별 판단해야 하고 동시 출연 의제는 허용되지 않는다고 하여, 미술관이 가장 먼저 출연받았다면 2,000주는 미술관의 과세가액 산정에 반영되어야 하므로 처분이 위법할 여지가  -/
def «2019두56418-2» : Facts := { ground := .stock, date := 20151117, faithful := some false }

/-- 2021두54293-1 (선고 20240913). 학교법인은 매매로 취득한 토지와 신축한 건물(○○빌딩)을 2007. 1. 23. 약 2,603억 원에 매각하고 그중 약 1,628억 원을 2007. 1. 25.~2007. 10. 8. 타 법인에 대여하는 등으로 사용했다. 피고는 매각대금을 취득가액 원천에 따라 안분해 출연재산분 중 공익목적사업에 사용하지 않은 약 1,249억 원의 90%를 과세가액으로 삼았 -/
def «2021두54293-1» : Facts := { ground := .sale, date := 20240913, proceeds := some 260300000000 }

/-- 2025두30806-1 (선고 20250515). 원고(국내 교회)가 외국에서 신도를 모집하고 예배 등 종교활동을 하는 교회들에 송금한 금원에 대해, 피고는 수증자에게 증여세 납부의무가 있음을 전제로 증여자인 원고에게 연대납부의무를 지웠다. 대법원은 외국에서 '종교의 보급 기타 교화에 현저히 기여하는 사업'을 하는 비거주자, 외국 소재 비영리법인, 법인격 없는 단체도 공익법인 등에 해당하여 송금액이 과세가 -/
def «2025두30806-1» : Facts := { ground := .gift, date := 20250515, publicEntity := some true }

theorem «2011두21447-1_fail» : calibrated «2011두21447-1» ≠ undetermined := by decide
theorem «2016두58659-1_ok» : calibrated «2016두58659-1» = unlawful := by decide
theorem «2019두56418-1_fail» : calibrated «2019두56418-1» ≠ lawful := by decide
theorem «2019두56418-2_ok» : calibrated «2019두56418-2» = undetermined := by decide
theorem «2021두54293-1_fail» : calibrated «2021두54293-1» ≠ unlawful := by decide
theorem «2025두30806-1_ok» : calibrated «2025두30806-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2011두21447-1_literal_fails» : literal «2011두21447-1» ≠ undetermined := by decide
theorem «2016두58659-1_literal» : literal «2016두58659-1» = unlawful := by decide
theorem «2019두56418-1_literal_fails» : literal «2019두56418-1» ≠ lawful := by decide
theorem «2019두56418-2_literal» : literal «2019두56418-2» = undetermined := by decide
theorem «2021두54293-1_literal_fails» : literal «2021두54293-1» ≠ unlawful := by decide
theorem «2025두30806-1_literal» : literal «2025두30806-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2011두21447-1", «2011두21447-1», undetermined),
  ("2016두58659-1", «2016두58659-1», unlawful),
  ("2019두56418-1", «2019두56418-1», lawful),
  ("2019두56418-2", «2019두56418-2», undetermined),
  ("2021두54293-1", «2021두54293-1», unlawful),
  ("2025두30806-1", «2025두30806-1», unlawful)
]

end VJK.Gift.PublicInterest.Validation
