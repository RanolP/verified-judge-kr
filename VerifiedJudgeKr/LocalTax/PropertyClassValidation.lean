import VerifiedJudgeKr.LocalTax.PropertyClass

/-!
# 토지 과세대상 구분 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/ltx106/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.PropertyClass.Validation

open Verdict

/-- 2011두5551-1 (선고 20150416). 주택건설사업자인 원고가 도시정비법상 사업시행인가와 건축허가만 받았고, 상업지역에 공동주택 112세대와 주택 외 시설을 동일건축물로 짓는 사업이어서 주택법상 사업계획승인 대상에서 제외되며 승인 의제도 되지 않으므로 분리과세대상이 아니라고 본 원심을 지지하였다(전원합의체 다수의견, 반대의견 3인). 종합합산과세대상 토지분 종합부동산세 부과처분은 적법. item -/
def «2011두5551-1» : Facts := { date := 20060601, assessed := .general, land := some .listedSeparate, itemSubject := some false, zone := some .commercial }

/-- 2012두7073-1 (선고 20150624). 이 사건 토지는 건축법상 건축허가 대상일 뿐 주택법상 사업계획승인 대상이 아니어서 분리과세대상이 아니고, 피고가 이 사건 토지를 종합합산과세대상과 별도합산과세대상으로 구분한 것은 적법하다는 원심을 지지하였다. 처분이 토지를 종합합산·별도합산 두 가지로 나누어 적용하였으므로 assessed_class는 null로 두었다. 이 쟁점에 적용된 구 시행령은 '20 -/
def «2012두7073-1» : Facts := { date := 20090601, land := some .listedSeparate, itemSubject := some false }

/-- 2012두7073-3 (선고 20150624). 이 사건 토지 면적이 건물 지하 1층 바닥면적에 용도지역별 적용배율을 곱한 면적을 초과하지 않아 토지 전부가 별도합산과세대상이므로, 일부만 별도합산과세대상으로 구분하여(나머지는 종합합산) 부과한 부분은 위법하다는 원심을 지지하고 피고 상고를 기각하였다. assessed_class는 다투어진 초과 부분에 적용된 구분(종합합산)이다. -/
def «2012두7073-3» : Facts := { date := 20090601, assessed := .general, land := some .building, completed := some true }

/-- 2016두58406-1 (선고 20170315). 2011. 3. 28. 건축허가, 2012. 4. 2. 착공신고필증을 받고 2012. 5. 31.까지 가설방음벽·부지정리·규준틀 작업을 하였으며 약 2개월 내 흙막이 작업이 정상 진행되어 2015. 7. 30. 사용승인을 받은 사안에서, 규준틀 설치 시점에 이미 공사에 착수한 것으로 보아야 하고 6개월 이상 공사 중단에도 해당하지 않는다고 하였다. 단순 준 -/
def «2016두58406-1» : Facts := { date := 20120601, assessed := .general, land := some .building, completed := some false, construction := some true, permitted := some true }

/-- 2019두55903-1 (선고 20230831). 유아교육법에 의한 유치원을 경영하는 자는 구 지방세법 시행령 제22조의 '비영리사업자'에 해당하지 않으므로 쟁점 토지(전 11,804㎡)는 분리과세대상이 아니라는 원심을 지지하였다. 종합합산과세대상으로 본 처분(2016. 9. 3. 부과)은 적법. 판결문에 과세연도가 명시되지 않아 event_date는 null. 1995. 12. 31. 이전부터 소유한 사 -/
def «2019두55903-1» : Facts := { date := 20171228, assessed := .general, land := some .listedSeparate, itemSubject := some false, itemUse := some true, landArea := some 11804 }

/-- 2021두40027-1 (선고 20230914). 집단에너지사업법 제48조의 발전사업 허가 의제는 전기사업법과의 관계에 그칠 뿐이고, 집단에너지사업자는 위 제5호의 '전기사업자'에 해당하지 않으며 위 각호는 한정적 규정이라고 하여, 분리과세대상이라고 보아 처분 일부를 위법하다고 한 원심을 파기환송하였다(대법원 법리 방향: 별도합산으로 본 처분이 적법, 나머지 상고이유는 판단 생략). 소유자가 전기사업자가  -/
def «2021두40027-1» : Facts := { date := 20180601, assessed := .special, land := some .listedSeparate, itemSubject := some false }

/-- 2026두30417-1 (선고 20260709). 분양의 경우 토지 공급 완료일은 매수자의 취득일(2021. 5. 10.)이고 '건축공사 착공일 등 사실상 사용하는 날'은 시행자 직접 사용의 경우에만 적용되므로, 2021. 6. 1. 당시 분리과세 적용기간의 종기가 이미 지나 분리과세대상이 아니라는 원심을 지지하였다. 처분은 '나대지 상태의 토지로서 분리과세대상이 아니라고 보아' 부과한 것으로만 적혀 있어 -/
def «2026두30417-1» : Facts := { date := 20210601, land := some .listedSeparate, itemUse := some false, landArea := some 8911 }

/-- 2026두30417-2 (선고 20260709). 원고는 2022. 11. 2.에야 공장 건축허가를 받았으므로 2022. 6. 1. 당시 이 사건 토지는 공장용 건축물의 부속토지가 아니어서 분리과세를 적용할 수 없고, 건축허가를 받지 못한 데 정당한 사유가 있더라도 달리 볼 수 없다는 원심을 지지하였다. 처분의 실제 적용 구분은 판결문에 없어 null, holding_reason은 other(분리과세 아님 -/
def «2026두30417-2» : Facts := { date := 20220601, land := some .factory, completed := some false, construction := some false, permitted := some false, sepZone := some true, landArea := some 8911 }

theorem «2011두5551-1_ok» : calibrated «2011두5551-1» = lawful := by decide
theorem «2012두7073-1_ok» : calibrated «2012두7073-1» = lawful := by decide
theorem «2012두7073-3_ok» : calibrated «2012두7073-3» = unlawful := by decide
theorem «2016두58406-1_ok» : calibrated «2016두58406-1» = unlawful := by decide
theorem «2019두55903-1_ok» : calibrated «2019두55903-1» = lawful := by decide
theorem «2021두40027-1_fail» : calibrated «2021두40027-1» ≠ lawful := by decide
theorem «2026두30417-1_ok» : calibrated «2026두30417-1» = lawful := by decide
theorem «2026두30417-2_ok» : calibrated «2026두30417-2» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2011두5551-1_literal» : literal «2011두5551-1» = lawful := by decide
theorem «2012두7073-1_literal» : literal «2012두7073-1» = lawful := by decide
theorem «2012두7073-3_literal» : literal «2012두7073-3» = unlawful := by decide
theorem «2016두58406-1_literal» : literal «2016두58406-1» = unlawful := by decide
theorem «2019두55903-1_literal» : literal «2019두55903-1» = lawful := by decide
theorem «2021두40027-1_literal_fails» : literal «2021두40027-1» ≠ lawful := by decide
theorem «2026두30417-1_literal» : literal «2026두30417-1» = lawful := by decide
theorem «2026두30417-2_literal» : literal «2026두30417-2» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2011두5551-1", «2011두5551-1», lawful),
  ("2012두7073-1", «2012두7073-1», lawful),
  ("2012두7073-3", «2012두7073-3», unlawful),
  ("2016두58406-1", «2016두58406-1», unlawful),
  ("2019두55903-1", «2019두55903-1», lawful),
  ("2021두40027-1", «2021두40027-1», lawful),
  ("2026두30417-1", «2026두30417-1», lawful),
  ("2026두30417-2", «2026두30417-2», lawful)
]

end VJK.LocalTax.PropertyClass.Validation
