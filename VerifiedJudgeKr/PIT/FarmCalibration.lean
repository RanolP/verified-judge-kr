import VerifiedJudgeKr.PIT.Farm

/-!
# 자경농지 감면 보정용 판례 (2000~2014년 선고)

`scripts/farm69/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Farm.Calibration

open Verdict

/-- 2003두12929-1 (선고 20041125). 조특법 전문 개정으로 구 시행령 부칙의 면세 경과규정은 실효되었고, 종전 규정이 장래 일정기간 면제를 명시한 것도 아니므로 1999. 1. 1. 이후 양도 농지에는 통작거리규정이 적용되지 않는다고 본 원심을 지지. -/
def «2003두12929-1» : Facts := { date := 20041125, regime := some .reduction, resident := some false }

/-- 2003두12929-2 (선고 20041125). 원고는 행정구역 개편으로 대전 중구가 유성구(토지 소재지)의 연접구가 아니게 된 1988. 1. 1. 이후인 1990. 3. 23.경 중구에 거주를 시작했으므로 중구를 연접구로 볼 수 없다는 원심을 지지. 주민등록만 중구에 두고 1990. 6.경부터 유성구에 실제 거주했다는 주장도 증거 없다고 배척한 원심을 지지. -/
def «2003두12929-2» : Facts := { date := 20041125, regime := some .reduction, resident := some false }

/-- 2003두13076-1 (선고 20041209). 면세 경과규정은 조특법 전문 개정으로 실효되었으므로 1999. 1. 1. 이후 양도된 농지에는 통작거리규정이 적용되지 않고, 양도 원인이 토지수용이라도 마찬가지라는 원심을 지지. 원고의 구체적 거주 사실은 판결문에 적혀 있지 않음. -/
def «2003두13076-1» : Facts := { date := 20041209, regime := some .reduction, resident := some false }

/-- 2003두4034-2 (선고 20041209). 주거지역 편입일은 구 산업입지법 제17조의 건설부장관 승인 및 도시계획결정사항 고시일이고 지적고시승인일이 아니라고 하여, 이 사건 토지의 주거지역 편입일을 신도시 2단계 실시계획 승인·고시일인 1992. 3. 11.로 본 원심을 지지. -/
def «2003두4034-2» : Facts := { date := 20041209, regime := some .reduction, urban := some true }

/-- 2003두4034-3 (선고 20041209). 개정 시행령 부칙 제3조는 1996. 1. 1. 이후 최초로 결정하는 분부터 적용되는데 최초 부과처분이 그 전에 있었고, 당초 처분에 대한 청구기각판결이 확정되었으므로 당초 처분이 2000. 3. 15. 재처분에 흡수되지 않는다고 하여 개정 시행령 적용을 부정한 원심을 지지. -/
def «2003두4034-3» : Facts := { date := 20041209, regime := some .reduction, urban := some true }

/-- 2005두3899-1 (선고 20060223). 환지예정지 지정일은 종전 농지 외의 토지로 환지예정지 지정이 이루어진 당초 지정일이고 최종 환지계획 변경인가일이 아니라는 원심을 지지하여 경정청구거부처분 취소 청구를 배척. 구체적 지정일·양도일 등 사실은 판결문에 없음. -/
def «2005두3899-1» : Facts := { date := 20060223, regime := some .reduction, urban := some true }

/-- 2010두8423-4 (선고 20100930). 시행령 제66조 제12항의 '1/2 이상 자기 노동력'을 문리대로 해석해 원고가 직접 경작하지 않았다고 본 원심을 지지. -/
def «2010두8423-4» : Facts := { date := 20100930, regime := some .reduction, selfCultivation := some false }

theorem «2003두12929-1_ok» : calibrated «2003두12929-1» = notQualifies := by decide
theorem «2003두12929-2_ok» : calibrated «2003두12929-2» = notQualifies := by decide
theorem «2003두13076-1_ok» : calibrated «2003두13076-1» = notQualifies := by decide
theorem «2003두4034-2_ok» : calibrated «2003두4034-2» = notQualifies := by decide
theorem «2003두4034-3_ok» : calibrated «2003두4034-3» = notQualifies := by decide
theorem «2005두3899-1_ok» : calibrated «2005두3899-1» = notQualifies := by decide
theorem «2010두8423-4_ok» : calibrated «2010두8423-4» = notQualifies := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2003두12929-1_literal» : literal «2003두12929-1» = notQualifies := by decide
theorem «2003두12929-2_literal» : literal «2003두12929-2» = notQualifies := by decide
theorem «2003두13076-1_literal» : literal «2003두13076-1» = notQualifies := by decide
theorem «2003두4034-2_literal» : literal «2003두4034-2» = notQualifies := by decide
theorem «2003두4034-3_literal» : literal «2003두4034-3» = notQualifies := by decide
theorem «2005두3899-1_literal» : literal «2005두3899-1» = notQualifies := by decide
theorem «2010두8423-4_literal» : literal «2010두8423-4» = notQualifies := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2003두12929-1", «2003두12929-1», notQualifies),
  ("2003두12929-2", «2003두12929-2», notQualifies),
  ("2003두13076-1", «2003두13076-1», notQualifies),
  ("2003두4034-2", «2003두4034-2», notQualifies),
  ("2003두4034-3", «2003두4034-3», notQualifies),
  ("2005두3899-1", «2005두3899-1», notQualifies),
  ("2010두8423-4", «2010두8423-4», notQualifies)
]

end VJK.PIT.Farm.Calibration
