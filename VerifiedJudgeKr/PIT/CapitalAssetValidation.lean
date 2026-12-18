import VerifiedJudgeKr.PIT.CapitalAsset

/-!
# 양도소득 과세대상 자산 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/pit94/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.CapitalAsset.Validation

open Verdict

/-- 2014두12116-1 (선고 20150115). 구 소득세법 제94조 제1항 제3호 (가)목 및 시행령 제157조 제4항 제2호(주주 1인과 특수관계인 보유 시가총액 100억 원 이상)는 평등원칙·조세법률주의·과잉금지원칙에 위배되지 않아 유효하다고 보았다. 조세회피 목적이 없으면 납세의무를 면하도록 해석해야 한다는 원고들 주장도 배척하였다. 원고들(부부)의 주식 양도에 대한 양도소득세 부과를 적법하다고  -/
def «2014두12116-1» : Facts := { date := 20150115, asset := some .listedShare, major := some true }

/-- 2011두23016-1 (선고 20151029). 기능교습장은 철근콘크리트 바닥에 아스팔트 포장을 한 구축물로 토지와 일체화되어 분리복구가 불가능하고 분리 시 경제적 가치가 소멸하므로 독립한 거래객체가 아니며, 건물 부속 시설물·구축물도 아니어서, 별도로 정한 양도대금 3억 원도 토지 양도소득에 포함되어 과세대상이라고 보았다. 감가상각자산 해당 여부는 결론에 영향이 없다. 원심의 결론을 지지하였다. -/
def «2011두23016-1» : Facts := { date := 20070903, asset := some .landBuilding }

theorem «2014두12116-1_ok» : calibrated «2014두12116-1» = lawful := by decide
theorem «2011두23016-1_ok» : calibrated «2011두23016-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014두12116-1_literal» : literal «2014두12116-1» = lawful := by decide
theorem «2011두23016-1_literal» : literal «2011두23016-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014두12116-1", «2014두12116-1», lawful),
  ("2011두23016-1", «2011두23016-1», lawful)
]

end VJK.PIT.CapitalAsset.Validation
