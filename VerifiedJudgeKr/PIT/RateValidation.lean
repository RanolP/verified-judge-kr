import VerifiedJudgeKr.PIT.Rate

/-!
# 양도소득세 세율 구분 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/pit104/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Rate.Validation

open Verdict

/-- 2015두36034-1 (선고 20150514). 원심은 구 소득세법 제104조 제1항 제4호 (나)목 및 시행령 제167조 제5항 등의 '중소기업의 주식' 해당 여부 판단에 공정거래법 제14조의3(소급 편입 간주)이 적용되지 않는다고 보아, 양도 후 소급 편입 통보를 이유로 20% 세율과 최대주주 할증평가를 적용한 처분이 위법하다고 판단하였다. 대법원은 이를 정당하다고 하여 피고 상고를 기각하였다. 양도 -/
def «2015두36034-1» : Facts := { date := some 20091231, applied := some .shareGeneral, asset := some .domesticShare, sme := some true, appliedRate := some 20 }

/-- 2014두7886-1 (선고 20160714). 파기환송. 원심은 쟁점토지가 구 소득세법 시행령 제168조의14 제1항 제1호의 '법령에 따라 사용이 금지 또는 제한된 토지'에 해당하지 않는다고 판단하였으나, 대법원은 쟁점토지가 본래 용도가 건축물 부지이거나 실제 이용현황이 '대' 또는 '잡종지'임에도 1993. 12. 30.부터 2009. 12. 9.까지 구 도시계획법 제4조 제1항에 의해 건축 등이  -/
def «2014두7886-1» : Facts := { date := some 20080502, applied := some .nonBusinessLand, asset := some .realEstate, useMet := some false, excuseDecedent := some false, otherPartNonBiz := some false, appliedRate := some 60 }

/-- 2016두43091-1 (선고 20161027). 원심은 이 사건 각 주택에 관한 명의신탁약정이 3자 간 등기명의신탁이고 명의신탁자인 원고가 이 사건 각 주택의 보유자임을 전제로 장기보유 특별공제를 배제하고 중과세율을 적용한 처분이 적법하다고 판단하였고, 대법원은 이를 정당하다고 하여 상고를 기각하였다. 판결문에 양도일, 구체적 주택 수, 양도 주택의 특정은 나오지 않는다. applied_rate 60은  -/
def «2016두43091-1» : Facts := { date := some 20091231, applied := some .multiHouse, asset := some .realEstate, appliedRate := some 60, threshold := some 3 }

/-- 2023두34637-1 (선고 20230629). 파기환송(피고들 패소 부분). 원심은 도시지역 농지가 도시개발구역에 편입되어 건축허가 등 통제를 받으면 대지와 마찬가지로 본래 용도에 따른 사용이 제한된다고 보아 2008. 1. 14.부터 시행령 제168조의14 제1항 제1호에 해당하므로 농지 부분 중과가 위법하다고 판단하였으나, 대법원은 이 사건 각 농지는 사실상 현황과 공부상 지목 모두 '전'이고 본래 -/
def «2023두34637-1» : Facts := { date := some 20160429, applied := some .nonBusinessLand, asset := some .realEstate, useMet := some false, excuse := some false, excuseDecedent := some false }

/-- 2023두34637-2 (선고 20230629). 원고들 상고 기각. 원심은 이 사건 각 임야가 구 소득세법 제104조의3 제1항 제2호 본문의 비사업용 토지에 해당하고 도시개발구역 지정이나 조합의 경작금지 공고 등의 사정만으로 시행령 제168조의14 제1항 제1호 등에 따른 법령상·사실상의 부득이한 사유를 인정하기 어렵다고 보아 임야 부분 처분이 적법하다고 판단하였고, 대법원은 이를 수긍하였다. 임야 중 -/
def «2023두34637-2» : Facts := { date := some 20160429, applied := some .nonBusinessLand, asset := some .realEstate, useMet := some false, excuse := some false, excuseDecedent := some false }

/-- 2024두54560-1 (선고 20260312). 원고는 1세대 3주택(2주택 및 1분양권) 중과세율로 신고·납부한 뒤 경정청구를 하였고 피고는 분양권 보유 시기를 청약당첨일(2021. 9. 24.)로 보아 거부하였다. 원심은 분양권을 분양계약일(2021. 10. 1.)부터 보유한 것으로 보아 양도일(2021. 9. 30.) 당시 분양권을 보유하지 않았으므로 처분이 위법하다고 판단하였고, 대법원은 이를 정 -/
def «2024두54560-1» : Facts := { date := some 20210930, applied := some .multiHouse, asset := some .realEstate, threshold := some 3, houses := some 2, acqDate := some 20190811 }

/-- 2026두30895-1 (선고 20260923). 원심은 제1, 2 부동산이 원고 등의 직장 소재지와 같은 안산시에 있더라도 주거 이전을 위해 제1 부동산 외에 제2 부동산까지 한꺼번에 취득하여 1세대 2주택이 될 필요가 없었던 이상 제1 부동산 중 주택 부분의 양도는 시행령 제167조의10 제1항 제3호 사유에 해당하지 않는다고 판단하였고, 대법원은 이를 수긍하여 원고 상고를 기각하였다. 사건명은 경정거 -/
def «2026두30895-1» : Facts := { applied := some .multiHouse, asset := some .realEstate, transferredSpecial := some false, threshold := some 2, houses := some 2 }

theorem «2015두36034-1_ok» : calibrated «2015두36034-1» = unlawful := by decide
theorem «2014두7886-1_fail» : calibrated «2014두7886-1» ≠ undetermined := by decide
theorem «2016두43091-1_ok» : calibrated «2016두43091-1» = lawful := by decide
theorem «2023두34637-1_ok» : calibrated «2023두34637-1» = lawful := by decide
theorem «2023두34637-2_ok» : calibrated «2023두34637-2» = lawful := by decide
theorem «2024두54560-1_ok» : calibrated «2024두54560-1» = unlawful := by decide
theorem «2026두30895-1_ok» : calibrated «2026두30895-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2015두36034-1_literal» : literal «2015두36034-1» = unlawful := by decide
theorem «2014두7886-1_literal_fails» : literal «2014두7886-1» ≠ undetermined := by decide
theorem «2016두43091-1_literal» : literal «2016두43091-1» = lawful := by decide
theorem «2023두34637-1_literal» : literal «2023두34637-1» = lawful := by decide
theorem «2023두34637-2_literal» : literal «2023두34637-2» = lawful := by decide
theorem «2024두54560-1_literal» : literal «2024두54560-1» = unlawful := by decide
theorem «2026두30895-1_literal» : literal «2026두30895-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2015두36034-1", «2015두36034-1», unlawful),
  ("2014두7886-1", «2014두7886-1», undetermined),
  ("2016두43091-1", «2016두43091-1», lawful),
  ("2023두34637-1", «2023두34637-1», lawful),
  ("2023두34637-2", «2023두34637-2», lawful),
  ("2024두54560-1", «2024두54560-1», unlawful),
  ("2026두30895-1", «2026두30895-1», lawful)
]

end VJK.PIT.Rate.Validation
