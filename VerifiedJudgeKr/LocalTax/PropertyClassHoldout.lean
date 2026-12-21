import VerifiedJudgeKr.LocalTax.PropertyClass

/-!
# 토지 과세대상 구분 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/ltx106/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.PropertyClass.Holdout

open Verdict

/-- 91누10985-1 (선고 19930727). 원고가 대 350㎡·350㎡ 2필지 지상에 2층 주택을 신축하고 도로로 고시된 대 291㎡까지 3필지 주위에 담장을 설치하여 주택의 편의를 위해 사실상 사용하고 있으므로 3필지 전부가 1구의 주택에 부속된 토지이고, 특별시 지역 662㎡ 초과 부분을 분리과세한 처분은 적법하다는 원심을 지지하였다. land_area 991은 3필지 면적(350+350+291 -/
def «91누10985-1» : Facts := { date := 19900601, assessed := .separate, land := some .building, completed := some true, residential := some true, landArea := some 991 }

/-- 95누13777-1 (선고 19960412). 원고(한국토지공사)가 취득한 날부터 5년이 경과하지 않은 토지와 5년이 경과하기 전에 타에 매도한 토지는 분리과세대상 토지에 해당한다는 원심을 지지하고 피고(과세관청) 상고를 기각하였다. 처분이 적용한 구분, 과세연도, 해당 호의 문언은 판결문에 없다. 판결 이유가 매우 짧다. -/
def «95누13777-1» : Facts := { date := 19931230, land := some .listedSeparate, itemSubject := some true, itemUse := some true }

/-- 96누14869-1 (선고 19970311). 이 사건 자동차정비업소는 서울특별시 내 공업단지·공업지역이 아닌 상업지역에 있고, 과세기준일 현재 신축된 것으로 보아 계산한 건축물 과세시가표준액이 부속토지의 과세기준일 현재 과세시가표준액의 100분의 10에 미달하므로 공장인지와 관계없이 종합합산과세대상이라는 원심을 지지하였다. 자동차정비용 토지를 별도합산 대상에 넣은 1995. 8. 21. 개정 시행령  -/
def «96누14869-1» : Facts := { date := 19940601, assessed := .general, land := some .building, completed := some true, ratioBelow := some true, residential := some false, zone := some .commercial }

/-- 96누15558-1 (선고 19970909). '건축 중인 건물'은 과세기준일 현재 공사에 착수한 경우만을 말하고 착공 준비작업은 포함되지 않으며, 착공하지 못한 데 정당한 사유가 있더라도 건축 중인 건축물의 부속토지로 볼 수 없다는 원심을 지지하였다. 금반언·신의칙 주장도 배척. 처분이 적용한 구분과 과세연도는 판결문에 명시되지 않아 null이고, holding_reason은 건축물의 부속토지가 아니 -/
def «96누15558-1» : Facts := { date := 19941230, land := some .building, completed := some false, construction := some false }

/-- 98두3464-1 (선고 19980508). 분리과세 대상 전·답·과수원은 공부상 지목과 관계없이 사실상 현황이 농작물 경작 등에 이용되는 토지여야 하는데, 이 사건 토지는 지목이 전이지만 1996. 6. 1. 현재 원고가 실제로 경작하지 않는 비농지이므로 종합합산과세대상으로 삼은 처분이 적법하다는 원심을 지지하였다. 원고가 개인인지, 소재지·용도지역은 판결문에 명시되지 않았다(피고는 서울특별시 강동 -/
def «98두3464-1» : Facts := { date := 19960601, assessed := .general, land := some .farmland, farmed := some false }

theorem «91누10985-1_fail» : calibrated «91누10985-1» ≠ lawful := by decide
theorem «95누13777-1_ok» : calibrated «95누13777-1» = unlawful := by decide
theorem «96누14869-1_ok» : calibrated «96누14869-1» = lawful := by decide
theorem «96누15558-1_ok» : calibrated «96누15558-1» = lawful := by decide
theorem «98두3464-1_ok» : calibrated «98두3464-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «91누10985-1_literal_fails» : literal «91누10985-1» ≠ lawful := by decide
theorem «95누13777-1_literal» : literal «95누13777-1» = unlawful := by decide
theorem «96누14869-1_literal» : literal «96누14869-1» = lawful := by decide
theorem «96누15558-1_literal» : literal «96누15558-1» = lawful := by decide
theorem «98두3464-1_literal_fails» : literal «98두3464-1» ≠ lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("91누10985-1", «91누10985-1», lawful),
  ("95누13777-1", «95누13777-1», unlawful),
  ("96누14869-1", «96누14869-1», lawful),
  ("96누15558-1", «96누15558-1», lawful),
  ("98두3464-1", «98두3464-1», lawful)
]

end VJK.LocalTax.PropertyClass.Holdout
