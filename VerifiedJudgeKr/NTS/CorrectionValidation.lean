import VerifiedJudgeKr.NTS.Correction

/-!
# 납세의무의 성립·확정과 경정의 효력 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/nts22/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Correction.Validation

open Verdict

/-- 2018두57490-1 (선고 20200409). 직권 판단. 3차 경정(2010.12.15., 법정신고기한 3년 경과 뒤, 수정신고 세액보다 14,120,846,094원 증액)에 대해 90일 내 전심절차를 거치지 않았고, 6차 경정(2012.3.2.)은 증액 2,431,933,071원과 감액 2,163,309,945원이 함께 이루어져 실제 268,623,126원만 증액되었다. 초과 2,163,309,94 -/
def «2018두57490-1» : Facts := { date := 20120302, dispute := some .corrAmount, tax := some .corp, periodEnd := some 20061231, assessDate := some 20120302, returned := some false, objectionExpired := some true, claimExpired := some true, corr := some .increase }

/-- 2018두57490-2 (선고 20200409). 원심이 그 초과 부분은 존재하지 않는 처분에 관한 것일 뿐 아니라 이미 불가쟁력이 발생하여 확정된 세액의 취소를 구하는 것이어서 부적법하다고 본 것을 정당하다고 하여 원고의 상고이유를 배척하였다. 구체적 경정 경위는 대법원 판결문에 적혀 있지 않다. -/
def «2018두57490-2» : Facts := { date := 20120302, dispute := some .corrAmount, tax := some .penalty, periodEnd := some 20061231, assessDate := some 20120302, returned := some false, objectionExpired := some true, corr := some .increase }

/-- 2023두41055-1 (선고 20260108). 원심은 이 고지가 신고세액 중 미납분의 납부를 최고하는 것에 불과하여 처분이 아니고 2022.4.11. 세무조사 결과 통지로 비로소 확정되었다고 보아 소를 각하하였다. 대법원은 상속세는 부과과세방식이어서 신고로는 확정되지 않고 납세고지를 요하며, 산출근거가 기재된 통상의 납세고지서로 한 이 고지는 부과처분의 성립 요건을 충족하였다고 볼 여지가 크다고 하여  -/
def «2023두41055-1» : Facts := { date := 20170616, dispute := some .noticeNature, tax := some .govAssessed, eventDate := some 20160515, returnDate := some 20161130, returned := some true, sameAsReturn := some true }

theorem «2018두57490-1_ok» : calibrated «2018두57490-1» = lawful := by decide
theorem «2018두57490-2_ok» : calibrated «2018두57490-2» = lawful := by decide
theorem «2023두41055-1_ok» : calibrated «2023두41055-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2018두57490-1_literal» : literal «2018두57490-1» = lawful := by decide
theorem «2018두57490-2_literal» : literal «2018두57490-2» = lawful := by decide
theorem «2023두41055-1_literal» : literal «2023두41055-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2018두57490-1", «2018두57490-1», lawful),
  ("2018두57490-2", «2018두57490-2», lawful),
  ("2023두41055-1", «2023두41055-1», unlawful)
]

end VJK.NTS.Correction.Validation
