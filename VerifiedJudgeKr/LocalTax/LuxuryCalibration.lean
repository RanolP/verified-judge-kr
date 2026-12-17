import VerifiedJudgeKr.LocalTax.Luxury

/-!
# 사치성 재산 중과 보정용 판례 (2000~2014년 선고)

`scripts/lux13/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.Luxury.Calibration

open Verdict

/-- 99두9919-2 (선고 20010727). 자연상태 조경지가 중과대상 등록대상 토지가 되려면 골프장의 운영 및 유지·관리에 활용되고 있어야 한다. 자연상태 그대로인 잔여면적 283,396㎡는 그렇게 활용되지 않으므로 중과대상이 아니라고 본 원심을 지지하여 피고 상고를 기각했다. land_area는 문제된 토지 면적. -/
def «99두9919-2» : Facts := { date := 20010727, tax := some .acquisition, category := some .golf, landArea := some 28339600, attachedLand := some false }

/-- 2003두2847-1 (선고 20040312). 중과대상 고급오락장에는 건축물뿐 아니라 부속토지도 포함되므로, 건축물을 함께 취득하지 않거나 건축물과 토지의 소유자가 달라도 부속토지 취득은 중과대상이다. 상속 취득에 대한 중과도 재산권 보장이나 과잉금지원칙에 반하지 않는다며 중과 처분을 적법하다고 본 원심을 지지했다. -/
def «2003두2847-1» : Facts := { date := 20040312, tax := some .acquisition, category := some .entertainment, attachedLand := some true }

/-- 2005두197-1 (선고 20060310). 무도유흥주점 영업장소는 춤을 출 수 있도록 하는 것을 주된 영업형태로 하고 그에 상응하는 규모로 객석과 구분된 무도장이 설치된 곳만을 말한다. 춤 공간이 21.50㎡에 못 미쳐 전체 511.92㎡에 비해 미미하고 노래·공연 관람이 주된 영업이므로 해당하지 않는다고 본 원심(제1심 인용)을 지지하여 피고 상고를 기각했다. -/
def «2005두197-1» : Facts := { date := 20060310, tax := some .property, category := some .entertainment, entertainmentActual := some false }

/-- 2007두10303-1 (선고 20080215). 고급오락장 해당 여부는 현황을 객관적으로 보아 유흥주점영업장의 실체를 갖추었는지로 판단한다. 취득 당시 시설과 영업허가가 존속했고 취득 후 영업이 재개되었으므로 실체가 있고, 명도소송 제기나 원고의 다른 용도 사용 목적만으로는 중과를 면할 수 없다고 본 원심을 지지했다. -/
def «2007두10303-1» : Facts := { date := 20080215, tax := some .acquisition, category := some .entertainment, entertainmentActual := some true, changeOfUse := some false }

/-- 2009두23938-1 (선고 20120209). 취득 당시 현황이 고급오락장이더라도 취득 전후 객관적 사정상 곧바로 다른 용도로 이용하려 함이 명확하고 짧은 기간 안에 실제로 현황을 변경한 경우 중과할 수 없다. 원고가 취득 전부터 교통영향평가서를 제출하고 취득 직후 설계·철거용역계약을 맺어 철거공사를 착공·완료한 사실에 비추어 중과할 수 없다고 본 원심 결론을 지지하여 피고 상고를 기각했다. 취득일은  -/
def «2009두23938-1» : Facts := { date := 20050711, tax := some .acquisition, category := some .entertainment, entertainmentActual := some true, changeOfUse := some true }

/-- 2012두11904-1 (선고 20130215). 분리과세대상 회원제골프장용 토지는 특별한 사정이 없는 한 실제로 회원제골프장으로 사용되어야 하고, 등록을 했어도 실제 대중골프장으로만 운영했다면 해당하지 않는다. 원심이 구분등록 사실만으로 분리과세대상이라 보고 실제 사용 여부를 심리하지 않았으므로 심리미진으로 파기환송했다(대중골프장이면 중과 불가 방향). 과세기준일은 판결문에 없다. -/
def «2012두11904-1» : Facts := { date := 20130215, tax := some .property, category := some .golf, memberGolf := some true }

/-- 2011두25142-1 (선고 20130926). 원고가 운영하는 회원제 골프장의 잔디 관리용 살수시설은 급·배수시설로서 골프장 용도에 직접 사용되므로 구분등록 여부와 상관없이 중과세율이 적용되는 골프장용 건축물이라고 본 원심을 지지했다. -/
def «2011두25142-1» : Facts := { date := 20130926, tax := some .property, category := some .golf, memberGolf := some true }

/-- 2012두9192-2 (선고 20131024). 살수시설은 골프코스 관리를 위한 급·배수시설로 골프장 용도에 직접 사용되어 구분등록 대상 관리시설에 포함되므로 제188조 제1항 제2호 (가)목 세율을 적용한 처분이 적법하다고 본 원심을 지지했다. 판결문은 이 골프장이 회원제라고 명시하지 않아 registered_member_golf는 null. -/
def «2012두9192-2» : Facts := { date := 20131024, tax := some .property, category := some .golf }

theorem «99두9919-2_ok» : calibrated «99두9919-2» = notHeavy := by decide
theorem «2003두2847-1_ok» : calibrated «2003두2847-1» = heavy := by decide
theorem «2005두197-1_ok» : calibrated «2005두197-1» = notHeavy := by decide
theorem «2007두10303-1_ok» : calibrated «2007두10303-1» = heavy := by decide
theorem «2009두23938-1_ok» : calibrated «2009두23938-1» = notHeavy := by decide
theorem «2012두11904-1_fail» : calibrated «2012두11904-1» ≠ undetermined := by decide
theorem «2011두25142-1_ok» : calibrated «2011두25142-1» = heavy := by decide
theorem «2012두9192-2_ok» : calibrated «2012두9192-2» = heavy := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «99두9919-2_literal» : literal «99두9919-2» = notHeavy := by decide
theorem «2003두2847-1_literal» : literal «2003두2847-1» = heavy := by decide
theorem «2005두197-1_literal» : literal «2005두197-1» = notHeavy := by decide
theorem «2007두10303-1_literal» : literal «2007두10303-1» = heavy := by decide
theorem «2009두23938-1_literal_fails» : literal «2009두23938-1» ≠ notHeavy := by decide
theorem «2012두11904-1_literal_fails» : literal «2012두11904-1» ≠ undetermined := by decide
theorem «2011두25142-1_literal» : literal «2011두25142-1» = heavy := by decide
theorem «2012두9192-2_literal» : literal «2012두9192-2» = heavy := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("99두9919-2", «99두9919-2», notHeavy),
  ("2003두2847-1", «2003두2847-1», heavy),
  ("2005두197-1", «2005두197-1», notHeavy),
  ("2007두10303-1", «2007두10303-1», heavy),
  ("2009두23938-1", «2009두23938-1», notHeavy),
  ("2012두11904-1", «2012두11904-1», undetermined),
  ("2011두25142-1", «2011두25142-1», heavy),
  ("2012두9192-2", «2012두9192-2», heavy)
]

end VJK.LocalTax.Luxury.Calibration
