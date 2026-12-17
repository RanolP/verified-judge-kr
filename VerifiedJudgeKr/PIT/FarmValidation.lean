import VerifiedJudgeKr.PIT.Farm

/-!
# 자경농지 감면 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/farm69/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Farm.Validation

open Verdict

/-- 2013두9410-1 (선고 20150529). 토지는 2005. 6. 27. 주거지역에 편입되고 3년이 지난 2009. 3. 6. 양도되었으며, 택지개발예정지구 지정(2006. 7. 21.)보다 앞서 이미 주거지역에 편입되었으므로 개발사업 시행으로 인하여 편입된 농지가 아니다. 감면배제 농지로 본 원심을 정당하다고 하였다. -/
def «2013두9410-1» : Facts := { date := 20090306, regime := some .reduction, urban := some true }

/-- 2016두43725-1 (선고 20161027). 원고들은 영농조합법인의 대표이사·상근이사로서 법인 명의로 토마토를 재배하였을 뿐, 그들 소유 농지에서 노동력의 2분의 1 이상으로 경작하였다고 볼 수 없어 '직접 경작' 요건을 갖추지 못하였다. 현물출자 소득이 면제대상이 아니라는 원심을 유지하였다. (제69조 자경농지 감면이 아닌 제68조 제2항 농업회사법인 현물출자 면제 사안) -/
def «2016두43725-1» : Facts := { date := 20161027, regime := some .reduction, selfCultivation := some false }

theorem «2013두9410-1_ok» : calibrated «2013두9410-1» = notQualifies := by decide
theorem «2016두43725-1_ok» : calibrated «2016두43725-1» = notQualifies := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2013두9410-1_literal» : literal «2013두9410-1» = notQualifies := by decide
theorem «2016두43725-1_literal» : literal «2016두43725-1» = notQualifies := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2013두9410-1", «2013두9410-1», notQualifies),
  ("2016두43725-1", «2016두43725-1», notQualifies)
]

end VJK.PIT.Farm.Validation
