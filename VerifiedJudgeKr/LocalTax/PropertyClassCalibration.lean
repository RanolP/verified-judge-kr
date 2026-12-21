import VerifiedJudgeKr.LocalTax.PropertyClass

/-!
# 토지 과세대상 구분 보정용 판례 (2000~2014년 선고)

`scripts/ltx106/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.PropertyClass.Calibration

open Verdict

/-- 2000두5746-1 (선고 20001128). 상수원보호구역 안 임야를 1990. 5. 31. 이전부터 소유하던 회사를 원고가 1996. 1. 27. 흡수합병하여 취득하였다. 합병 취득을 포함하는 개정규정은 2000. 1. 1. 이후 과세기준일이 도래하는 분부터 적용되고, 종전 규정의 상속을 합병까지 확장·유추해석할 수 없다고 하여 분리과세대상이 아니라고 본 원심을 지지하였다. -/
def «2000두5746-1» : Facts := { date := 19980601, land := some .forest, forestKind := some .waterSource, acq := some .merger, ownedSince := some 19960127 }

/-- 99두5511-2 (선고 20001212). 과세기준일(1996. 6. 1.) 전후 현장조사에서 토지 상당 부분에 모델하우스가 건립되어 사용 중이고 나머지에는 건축폐자재가 방치되어 있었으며 건축공사의 진척이 없었다. 과세기준일 현재 건축 중인 토지로 볼 수 없다고 한 원심을 지지하였다. -/
def «99두5511-2» : Facts := { date := 19960601, land := some .building, completed := some false, construction := some false }

/-- 2001두5101-4 (선고 20011214). 분리과세대상 토지를 정한 시행령 제194조의15 제4항 각 호는 한정적 규정이어서 개인 소유 위토인 농지는 그에 해당하지 않고, 종중 농지만 분리과세하는 것이 평등원칙에 반하지도 않는다. 제1항 제2호 가목 본문 요건을 갖추어도 시지역 도시계획구역 안 농지는 개발제한구역·녹지지역 안에 있어야만 분리과세대상이라고 하여, 분리과세대상이 아니라고 본 원심을 지지 -/
def «2001두5101-4» : Facts := { date := 19990601, land := some .farmland, urban := some true, owner := some .individual }

/-- 2000두9847-1 (선고 20020208). 분리과세대상이 되는 전·답·과수원은 공부상 지목과 관계없이 사실상 현황이 경작에 이용되는 토지여야 하고, 정당한 사유가 있어 경작하지 못하였더라도 달리 볼 것이 아니다. 지목은 전이지만 과세기준일 현재 실제 경작에 사용하지 않는 토지를 종합합산과세대상으로 삼은 처분이 적법하다고 한 원심을 지지하였다. -/
def «2000두9847-1» : Facts := { date := 19980601, assessed := .general, land := some .farmland, farmed := some false }

/-- 2000두9854-1 (선고 20020723). 소유권보존등기가 되어 있어도 완공되지 않은 건물은 과세기준일 현재 건축물이 아니라 건축 중인 건축물이고, 건축 중인 건축물이라도 정당한 사유 없이 공사가 6월 이상 중단되면 그 부속토지는 종합합산과세표준에서 제외되는 건축물의 부속토지가 아니다. 공사 중단에 정당한 사유가 없다고 본 원심을 지지하였다. -/
def «2000두9854-1» : Facts := { date := 19980715, land := some .building, completed := some false, construction := some true, haltJustified := some false, haltMonths := some 6 }

/-- 2007두14237-1 (선고 20080229). 주거용 건축물의 부속토지를 종합합산과세대상으로 한 취지는 주거용 건축물의 과다보유 억제에 있고 공급을 규제하려는 것이 아니다. 주택건설촉진법상 사업계획승인 대상에서 제외되어 건축허가를 받은 주상복합건물의 주거부분은 건축 중일 때에는 종합합산과세대상인 주거용 건축물에 해당하지 않는다고 본 원심을 지지하여 피고 상고를 기각하였다. -/
def «2007두14237-1» : Facts := { date := 20011230, land := some .building, completed := some false, construction := some true, permitted := some true, residential := some true }

/-- 2006두2626-2 (선고 20080626). 전기사업자인 원고가 특례법 제5조 제1항 단서에 따라 주무장관의 승인을 얻지 않고 취득한 변전소 부지를 승인을 얻어 취득한 토지와 달리 취급할 이유가 없으므로 시행령 제194조의15 제4항 제5호의 분리과세대상토지에 해당한다고 본 원심을 지지하여 피고들 상고를 기각하였다. -/
def «2006두2626-2» : Facts := { date := 20031229, land := some .power, approval := some .exempt, siteUse := some .facility }

/-- 2007두7741-1 (선고 20091029). 과세기준일(2004. 6. 1.) 현재 각 건물의 시가표준액이 부속토지 시가표준액의 3%에 미달하는 이상, 정비구역 내 건축 제한이나 과세기준일 이후의 정비계획승인신청은 고려할 사유가 아니어서 각 토지는 종합합산과세대상이라고 본 원심을 지지하였다. -/
def «2007두7741-1» : Facts := { date := 20040601, assessed := .general, land := some .building, completed := some true, ratioBelow := some true }

/-- 2009두5008-1 (선고 20110714). 경계구역 내 토지는 원자력 발전시설 그 자체가 들어서 있어 발전시설에 직접 사용하고 있는 토지에 해당한다고 본 원심 판단을 수긍하였다. 다만 그 밖의 토지 부분 때문에 피고 패소 부분 전부를 파기환송하였다. -/
def «2009두5008-1» : Facts := { date := 20061229, land := some .power, siteUse := some .facility }

/-- 2009두5008-2 (선고 20110714). 제한구역 내 토지는 원자력법에 의하여 확보가 강제되고 확보하지 않으면 운영허가가 취소·정지될 수 있어 발전시설의 가동·운영에 필수불가결한 토지이므로 분리과세대상이라고 본 원심 판단을 수긍하였다. 다만 그 밖의 토지 부분 때문에 피고 패소 부분 전부를 파기환송하였다. -/
def «2009두5008-2» : Facts := { date := 20061229, land := some .power, siteUse := some .indispensable }

/-- 2009두5008-3 (선고 20110714). 경계구역과 제한구역 밖의 토지는 나대지, 보안유지를 위한 임야, 공원용지 등으로 이용될 뿐 확보하지 않아도 발전시설의 가동·운영에 지장이 없어 필수불가결한 토지가 아니므로 분리과세대상이 아니다. 이 부분까지 분리과세대상으로 본 원심을 파기환송하였다. -/
def «2009두5008-3» : Facts := { date := 20061229, land := some .power, siteUse := some .related }

/-- 2009두9390-1 (선고 20110908). 과세기준일(2006. 6. 1.) 현재 공업지역 내 토지 위 건물에서 자동차종합수리업만 영위되었고 자동차 개조·재생업(제조업)은 2008년에야 추가되었다. 제조·가공을 수반하지 않고 자동차정비 등 수선 목적으로만 쓰는 건축물의 부속토지는 공장용 건축물의 부속토지(분리과세)가 아니라 별도합산과세대상이라고 하여 처분이 적법하다고 본 원심을 지지하였다. -/
def «2009두9390-1» : Facts := { date := 20060601, assessed := .special, land := some .factory, completed := some true, manufacturing := some false, sepZone := some true, zone := some .industrial }

/-- 2011두19963-1 (선고 20130726). 분리과세대상을 정한 시행령 제132조 제5항 각 호는 한정적 규정이고, 제24호는 도시개발법의 규율을 받는 도시개발사업에 제공하는 토지로 제한된다. 원고가 종전 도시계획법에 따라 사업시행자 지정과 실시계획변경인가를 받아 시가지조성사업에 제공하는 주택건설용 토지는 이에 해당하지 않는다고 본 원심을 지지하였다. -/
def «2011두19963-1» : Facts := { date := 20090729, land := some .listedSeparate, itemSubject := some false, itemUse := some true }

/-- 2013두10687-1 (선고 20131011). 한국토지공사가 외국인투자유치시설 용지를 임대기간 20년(연장 가능)으로 임대하였고 임대 후 매각할 예정이었다고 할 수 없어 임대할 목적으로 소유하는 토지이다. 한국토지공사법이 공급과 임대를 구분하므로 시행령 제132조 제5항 제1호의 공급에는 소유권 처분이 수반되지 않는 임대가 포함되지 않는다고 하여 종합합산과세한 2008·2009년분 처분이 적법하다고 본 -/
def «2013두10687-1» : Facts := { date := 20090601, assessed := .general, land := some .listedSeparate, itemSubject := some true, itemUse := some false }

theorem «2000두5746-1_ok» : calibrated «2000두5746-1» = lawful := by decide
theorem «99두5511-2_ok» : calibrated «99두5511-2» = lawful := by decide
theorem «2001두5101-4_fail» : calibrated «2001두5101-4» ≠ lawful := by decide
theorem «2000두9847-1_ok» : calibrated «2000두9847-1» = lawful := by decide
theorem «2000두9854-1_ok» : calibrated «2000두9854-1» = lawful := by decide
theorem «2007두14237-1_ok» : calibrated «2007두14237-1» = unlawful := by decide
theorem «2006두2626-2_ok» : calibrated «2006두2626-2» = unlawful := by decide
theorem «2007두7741-1_ok» : calibrated «2007두7741-1» = lawful := by decide
theorem «2009두5008-1_ok» : calibrated «2009두5008-1» = unlawful := by decide
theorem «2009두5008-2_ok» : calibrated «2009두5008-2» = unlawful := by decide
theorem «2009두5008-3_ok» : calibrated «2009두5008-3» = lawful := by decide
theorem «2009두9390-1_ok» : calibrated «2009두9390-1» = lawful := by decide
theorem «2011두19963-1_ok» : calibrated «2011두19963-1» = lawful := by decide
theorem «2013두10687-1_ok» : calibrated «2013두10687-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2000두5746-1_literal» : literal «2000두5746-1» = lawful := by decide
theorem «99두5511-2_literal» : literal «99두5511-2» = lawful := by decide
theorem «2001두5101-4_literal_fails» : literal «2001두5101-4» ≠ lawful := by decide
theorem «2000두9847-1_literal_fails» : literal «2000두9847-1» ≠ lawful := by decide
theorem «2000두9854-1_literal» : literal «2000두9854-1» = lawful := by decide
theorem «2007두14237-1_literal_fails» : literal «2007두14237-1» ≠ unlawful := by decide
theorem «2006두2626-2_literal_fails» : literal «2006두2626-2» ≠ unlawful := by decide
theorem «2007두7741-1_literal» : literal «2007두7741-1» = lawful := by decide
theorem «2009두5008-1_literal» : literal «2009두5008-1» = unlawful := by decide
theorem «2009두5008-2_literal_fails» : literal «2009두5008-2» ≠ unlawful := by decide
theorem «2009두5008-3_literal» : literal «2009두5008-3» = lawful := by decide
theorem «2009두9390-1_literal_fails» : literal «2009두9390-1» ≠ lawful := by decide
theorem «2011두19963-1_literal» : literal «2011두19963-1» = lawful := by decide
theorem «2013두10687-1_literal» : literal «2013두10687-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2000두5746-1", «2000두5746-1», lawful),
  ("99두5511-2", «99두5511-2», lawful),
  ("2001두5101-4", «2001두5101-4», lawful),
  ("2000두9847-1", «2000두9847-1», lawful),
  ("2000두9854-1", «2000두9854-1», lawful),
  ("2007두14237-1", «2007두14237-1», unlawful),
  ("2006두2626-2", «2006두2626-2», unlawful),
  ("2007두7741-1", «2007두7741-1», lawful),
  ("2009두5008-1", «2009두5008-1», unlawful),
  ("2009두5008-2", «2009두5008-2», unlawful),
  ("2009두5008-3", «2009두5008-3», lawful),
  ("2009두9390-1", «2009두9390-1», lawful),
  ("2011두19963-1", «2011두19963-1», lawful),
  ("2013두10687-1", «2013두10687-1», lawful)
]

end VJK.LocalTax.PropertyClass.Calibration
