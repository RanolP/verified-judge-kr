import VerifiedJudgeKr.NTS.SecondaryLiability

/-!
# 제2차 납세의무 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/nts39/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.SecondaryLiability.Validation

open Verdict

/-- 2016두41781-1 (선고 20170718). 분할 전 대우자동차판매는 송인PFV의 종합부동산세 납세의무 성립일인 2010. 6. 1. 현재 발행주식 80.46%를 소유한 과점주주였고, 회생계획에 따른 분할로 원고가 그 주식을 건설사업 관련 투자자산으로 이전받았다. 대법원은 회생계획에 명시가 없더라도 분할의 목적·원칙·경위 등에 비추어 과점주주로서의 지위도 원고에게 승계되었다고 보아 처분이 적법하다는  -/
def «2016두41781-1» : Facts := { date := 20100601, kind := .shareholder, groupRatio := some 8046, ownRatio := some 8046, shareholderAtDate := some true }

/-- 2018두36110-1 (선고 20190516). 유엔아이라이프는 동안종합개발 발행주식의 82.19%를 가진 1차 과점주주이고 원고는 유엔아이라이프 주식 전부를 가진 2차 과점주주이다. 대법원은 제39조 제2호의 제2차 납세의무는 1차 과점주주까지만 미치고 단지 1차 과점주주의 과점주주라는 사정만으로 원고에게 확장할 수 없다고 보아 처분이 위법하다는 원심 판단을 지지하였다. -/
def «2018두36110-1» : Facts := { date := 20190516, kind := .shareholder, groupRatio := some 10000, ownRatio := some 10000 }

/-- 2019두60226-1 (선고 20220526). 원고들은 부부로서 영어조합법인 출자지분의 51%와 44%를 보유하였다. 대법원은 제39조 제2호의 '주주'·'유한책임사원'은 상법상 개념과 동일하게 해석해야 하는데 영어조합법인 출자자는 이에 해당하지 않고 민법상 조합 규정이 준용될 뿐이므로 과점주주가 될 수 없다고 보아 처분이 위법하다는 원심 판단을 지지하였다. own_ratio는 원고별로 달라(51%,  -/
def «2019두60226-1» : Facts := { date := 20220526, kind := .shareholder, groupRatio := some 9500, related := some true }

/-- 2025두33121-1 (선고 20250925). 원고는 체납법인 지분 100%를 보유하였으나 2019. 3. 18. 회생절차개시결정을 받아 법인세 납세의무 성립일인 2019. 12. 31. 현재 회생절차가 진행 중이었고, 2020. 3. 11. 인가 전 폐지되었다. 대법원은 회생절차 중에는 주주권 행사 권한이 관리인에게 전속하여 원고가 과점주주 지위에 있지 않고 폐지결정에 소급효도 없으므로 처분이 위법하 -/
def «2025두33121-1» : Facts := { date := 20191231, kind := .shareholder, groupRatio := some 10000, ownRatio := some 10000, actualControl := some false, shareholderAtDate := some true }

theorem «2016두41781-1_ok» : calibrated «2016두41781-1» = liable := by decide
theorem «2018두36110-1_fail» : calibrated «2018두36110-1» ≠ notLiable := by decide
theorem «2019두60226-1_fail» : calibrated «2019두60226-1» ≠ notLiable := by decide
theorem «2025두33121-1_ok» : calibrated «2025두33121-1» = notLiable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2016두41781-1_literal» : literal «2016두41781-1» = liable := by decide
theorem «2018두36110-1_literal_fails» : literal «2018두36110-1» ≠ notLiable := by decide
theorem «2019두60226-1_literal_fails» : literal «2019두60226-1» ≠ notLiable := by decide
theorem «2025두33121-1_literal» : literal «2025두33121-1» = notLiable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2016두41781-1", «2016두41781-1», liable),
  ("2018두36110-1", «2018두36110-1», notLiable),
  ("2019두60226-1", «2019두60226-1», notLiable),
  ("2025두33121-1", «2025두33121-1», notLiable)
]

end VJK.NTS.SecondaryLiability.Validation
