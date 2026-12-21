import VerifiedJudgeKr.LocalTax.PropertyClass

/-! # 토지 과세대상 구분 규칙의 일반 성질 -/

namespace VJK.LocalTax.PropertyClass

/-- 나대지는 종합합산. 분리과세로 과세했다면 위법. -/
example : literal { date := 20240601, land := some .bare } = .lawful := by decide
example : literal { date := 20240601, land := some .bare, assessed := .separate } = .unlawful := by decide
/-- 완공된 일반 건축물의 부속토지는 별도합산. -/
example : classify false { date := 20240601, land := some .building } = some .special := by decide

/-- 시가표준액 비율: 건물 1억 9천만 원 / 토지 100억 원 = 1.9%. 현행 2% 기준으로 미달(종합합산). -/
example : classify false { date := 20240601, land := some .building, bldgValue := some 190000000, landValue := some 10000000000 }
    = some .general := by decide
/-- 건물 2억 5천만 원 / 토지 100억 원 = 2.5%: 2009년(3%)에는 미달, 2010. 6. 1.부터(2%)는 미달 아님. -/
example : classify false { date := 20090601, land := some .building, bldgValue := some 250000000, landValue := some 10000000000 }
    = some .general := by decide
example : classify false { date := 20100601, land := some .building, bldgValue := some 250000000, landValue := some 10000000000 }
    = some .special := by decide
/-- 1995년까지는 10%. 건물 5% → 1995년 종합합산, 1996년 별도합산. -/
example : classify false { date := 19950601, land := some .building, bldgValue := some 5, landValue := some 100 } = some .general := by decide
example : classify false { date := 19960601, land := some .building, bldgValue := some 5, landValue := some 100 } = some .special := by decide

/-- 건축 중: 공사 중단 5개월은 건축물, 6개월(정당한 사유 없음)은 종합합산, 정당한 사유가 있으면 건축물. -/
example : classify false { date := 20240601, land := some .building, completed := some false, construction := some true, haltMonths := some 5 }
    = some .special := by decide
example : classify false { date := 20240601, land := some .building, completed := some false, construction := some true, haltMonths := some 6 }
    = some .general := by decide
example : classify false { date := 20240601, land := some .building, completed := some false, construction := some true, haltMonths := some 12, haltJustified := some true }
    = some .special := by decide
/-- 건축기간 경과 제외는 2010. 5. 31.까지. -/
example : classify false { date := 20090601, land := some .building, completed := some false, construction := some true, periodExpired := some true }
    = some .general := by decide
example : classify false { date := 20110601, land := some .building, completed := some false, construction := some true, periodExpired := some true }
    = some .special := by decide
/-- 착공하지 않았으면 건축 중이 아니다. 무허가 건축물은 별도합산에서 제외. -/
example : classify false { date := 20240601, land := some .building, completed := some false, construction := some false } = some .general := by decide
example : classify false { date := 20240601, land := some .building, permitted := some false } = some .general := by decide

/-- 적용배율: 상업지역 3배, 녹지지역 7배. 바닥면적 100㎡, 토지 300㎡는 한도 안. 301㎡는 구분이 섞여 판단 유보. -/
example : areaLimit 100 .commercial = 300 := by decide
example : areaLimit 100 .green = 700 := by decide
example : classify false { date := 20240601, land := some .building, floorArea := some 100, landArea := some 300, zone := some .commercial }
    = some .special := by decide
example : classify false { date := 20240601, land := some .building, floorArea := some 100, landArea := some 301, zone := some .commercial }
    = none := by decide

/-- 주거용 건축물의 부속토지: 2004년까지 종합합산, 2005년부터는 이 구분 밖(판단 유보). -/
example : classify false { date := 20040601, land := some .building, residential := some true } = some .general := by decide
example : literal { date := 20050601, land := some .building, residential := some true } = .undetermined := by decide
/-- 건축 중인 주거용 건축물: literal은 종합합산, calibrated는 별도합산(2007두14237). -/
example : classify false { date := 20000601, land := some .building, completed := some false, construction := some true, residential := some true }
    = some .general := by decide
example : classify true { date := 20000601, land := some .building, completed := some false, construction := some true, residential := some true }
    = some .special := by decide

/-- 개인 농지: 2002년부터 실제 영농에 써야 분리과세. 2001년까지 문언은 거주·영농 목적 소유(literal), calibrated는 경작 현황도 요구. -/
example : classify false { date := 20240601, land := some .farmland, farmed := some true } = some .separate := by decide
example : classify false { date := 20240601, land := some .farmland, farmed := some false } = some .general := by decide
example : classify false { date := 19980601, land := some .farmland, farmed := some false } = some .separate := by decide
example : classify true { date := 19980601, land := some .farmland, farmed := some false } = some .general := by decide
/-- 시 이상 도시지역 안 농지는 개발제한구역·녹지지역 안이어야 한다. -/
example : classify false { date := 20240601, land := some .farmland, farmed := some true, urban := some true, greenZone := some false }
    = some .general := by decide
example : classify false { date := 20240601, land := some .farmland, farmed := some true, urban := some true, greenZone := some true }
    = some .separate := by decide

/-- 종중 임야: 1990. 5. 31. 이전부터 소유. 합병 취득은 2000. 1. 1. 이후 과세기준일분부터, 상속은 1996. 4. 27.부터 포함. -/
example : classify false { date := 20240601, land := some .forest, forestKind := some .clan, ownedSince := some 19900531 } = some .separate := by decide
example : classify false { date := 20240601, land := some .forest, forestKind := some .clan, ownedSince := some 19900601 } = some .general := by decide
example : classify false { date := 19990601, land := some .forest, forestKind := some .waterSource, ownedSince := some 19960127, acq := some .merger }
    = some .general := by decide
example : classify false { date := 20000601, land := some .forest, forestKind := some .waterSource, ownedSince := some 19960127, acq := some .merger }
    = some .separate := by decide
example : classify false { date := 19950601, land := some .forest, forestKind := some .clan, ownedSince := some 19930101, acq := some .inherit }
    = some .general := by decide
example : classify false { date := 19960601, land := some .forest, forestKind := some .clan, ownedSince := some 19930101, acq := some .inherit }
    = some .separate := by decide
/-- 개발제한구역 등 임야는 1989. 12. 31. 이전부터 소유. -/
example : classify false { date := 20240601, land := some .forest, forestKind := some .restricted, ownedSince := some 19900101 } = some .general := by decide

/-- 공장: 공업지역 등에서는 공장입지기준면적 안이 분리과세, 초과분은 종합합산. 그 밖의 시 지역은 별도합산. -/
example : classify false { date := 20240601, land := some .factory, sepZone := some true, withinStd := some true } = some .separate := by decide
example : classify false { date := 20240601, land := some .factory, sepZone := some true, withinStd := some false } = some .general := by decide
example : classify false { date := 20240601, land := some .factory, sepZone := some false } = some .special := by decide

/-- 발전·송변전: 승인 면제 취득은 2003년까지 literal 불인정, 2004년부터 인정. 관련만 있는 토지는 어느 쪽도 불인정. -/
example : classify false { date := 20030601, land := some .power, approval := some .exempt, siteUse := some .facility } = some .general := by decide
example : classify false { date := 20040601, land := some .power, approval := some .exempt, siteUse := some .facility } = some .separate := by decide
example : classify true { date := 20240601, land := some .power, siteUse := some .related } = some .general := by decide

/-- 열거 토지는 주체 요건과 용도 요건을 모두 갖추어야 한다(한정적 열거). -/
example : classify true { date := 20240601, land := some .listedSeparate, itemSubject := some true, itemUse := some false } = some .general := by decide
example : classify true { date := 20240601, land := some .listedSpecial, itemSubject := some true, itemUse := some true } = some .special := by decide

/-- 종합토지세 시행(1990. 1. 1.) 전과 토지 종류 미상은 판단 유보. -/
example : literal { date := 19890601, land := some .bare } = .undetermined := by decide
example : calibrated { date := 20240601 } = .undetermined := by decide

end VJK.LocalTax.PropertyClass
