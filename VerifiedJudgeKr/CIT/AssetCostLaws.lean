import VerifiedJudgeKr.CIT.AssetCost

/-! # 법인의 자산 취득가액 규칙의 일반 성질 -/

namespace VJK.CIT.AssetCost

/-- 교환·증여 등 그 밖의 방법으로 취득한 자산은 취득 당시의 시가. 내준 자산의 장부가액을 기준으로 삼으면 문언상 위법. -/
example : literal { date := some 20050101, method := some .other, basis := some .bookGiven } = .unlawful := by decide
/-- calibrated는 그 가액이 시가로 인정되는지로 가른다: 인정되면 적법, 증명하지 못하면 위법, 심리가 남았으면 판단 유보. -/
example : calibrated { date := some 20050101, method := some .other, basis := some .bookGiven, fmvShown := some true } = .lawful := by decide
example : calibrated { date := some 20050101, method := some .other, basis := some .bookGiven, fmvShown := some false } = .unlawful := by decide
example : calibrated { date := some 20050101, method := some .other, basis := some .bookGiven } = .undetermined := by decide
/-- 과세관청이 시가를 잰 날이 취득시기와 다르면 '취득 당시의 시가'가 아니다(날짜 비교). -/
example : literal { date := some 20000726, method := some .other, basis := some .fmvAcquired, acqDate := some 20000726, valuedAt := some 20000725 } = .unlawful := by decide
example : literal { date := some 20000726, method := some .other, basis := some .fmvAcquired, acqDate := some 20000726, valuedAt := some 20000726 } = .lawful := by decide
/-- 현물출자·합병으로 취득한 자산: 취득일 구간에 따라 법정 기준이 바뀐다. -/
example : literal { date := some 19980601, method := some .inKindAsset, basis := some .bookRecorded } = .unlawful := by decide
example : literal { date := some 20050601, method := some .inKindAsset, basis := some .bookRecorded } = .lawful := by decide
example : literal { date := some 20050601, method := some .inKindAsset, basis := some .bookRecorded, bookExceedsFmv := some true } = .unlawful := by decide
example : literal { date := some 20100630, method := some .inKindAsset, basis := some .bookRecorded } = .lawful := by decide
example : literal { date := some 20100701, method := some .inKindAsset, basis := some .bookRecorded } = .unlawful := by decide
example : literal { date := some 20100701, method := some .inKindAsset, basis := some .transferorBook, qualified := some true } = .lawful := by decide
example : literal { date := some 20100701, method := some .inKindAsset, basis := some .transferorBook, qualified := some false } = .unlawful := by decide
/-- 취득일을 모르고 구간에 따라 결론이 갈리면 판단 유보, 갈리지 않으면 그 결론. -/
example : literal { method := some .inKindAsset, basis := some .bookRecorded } = .undetermined := by decide
example : literal { method := some .purchase, basis := some .price } = .lawful := by decide
/-- 합병으로 주주가 취득한 주식: 1999년부터 종전 장부가액. 1999년 전은 문언상 정상가액이나 calibrated는 종전 취득가액 승계. -/
example : literal { date := some 20000101, method := some .mergerShare, basis := some .priorBook } = .lawful := by decide
example : literal { date := some 19981230, method := some .mergerShare, basis := some .priorBook } = .unlawful := by decide
example : calibrated { date := some 19981230, method := some .mergerShare, basis := some .priorBook } = .lawful := by decide
/-- 요건을 갖춘 출자전환 주식을 채권 장부가액으로 하는 규정은 2006-02-09부터. -/
example : literal { date := some 20060208, method := some .debtSwap, basis := some .bookGiven, qualified := some true } = .unlawful := by decide
example : literal { date := some 20060209, method := some .debtSwap, basis := some .bookGiven, qualified := some true } = .lawful := by decide
/-- 장기할부 이자: 현재가치할인차금을 계상한 경우에만 취득가액에서 빠진다. -/
example : literal { method := some .purchase, item := some .installmentInterest, taxIncluded := some true, pvBooked := some false } = .lawful := by decide
example : literal { method := some .purchase, item := some .installmentInterest, taxIncluded := some true, pvBooked := some true } = .unlawful := by decide
/-- 부대비용: 매입·제작 자산은 문언상 포함. 그 밖의 취득 방법은 calibrated에서만 포함. 취득과 무관하면 어느 쪽도 불포함. -/
example : literal { method := some .purchase, item := some .incidental, taxIncluded := some false } = .unlawful := by decide
example : literal { method := some .other, item := some .incidental, taxIncluded := some false } = .lawful := by decide
example : calibrated { method := some .other, item := some .incidental, taxIncluded := some false } = .unlawful := by decide
example : calibrated { method := some .other, item := some .incidental, taxIncluded := some false, forAcquisition := some false } = .lawful := by decide
/-- 재고자산의 건설자금이자: 문언상 불포함. 특별부가세에서는 calibrated가 포함하되 관련성이 미정이면 판단 유보. -/
example : literal { method := some .purchase, item := some .constructionInterest, taxIncluded := some false, inventory := some true, surtax := some true } = .lawful := by decide
example : calibrated { method := some .purchase, item := some .constructionInterest, taxIncluded := some false, inventory := some true, surtax := some true, forAcquisition := some true } = .unlawful := by decide
example : calibrated { method := some .purchase, item := some .constructionInterest, taxIncluded := some false, inventory := some true } = .lawful := by decide
/-- 특수관계인 고가매입의 시가초과액은 취득가액에서 뺀다. -/
example : literal { method := some .purchase, item := some .excessOverFmv, taxIncluded := some false, relatedParty := some true } = .lawful := by decide
example : literal { method := some .purchase, item := some .excessOverFmv, taxIncluded := some false, relatedParty := some false } = .unlawful := by decide
/-- 취득한 자산이 없으면 어떤 항목도 취득가액이 아니다. -/
example : literal { method := some .selfMade, item := some .cost, taxIncluded := some true, assetExists := some false } = .unlawful := by decide
/-- 일괄취득 안분: 토지·건물 시가 비례 안분 문언은 2012-02-02부터. calibrated는 가치 차이를 무시한 일률 안분을 위법으로 본다. -/
example : literal { date := some 20120201, method := some .purchase, allocation := some .uniform, landBuilding := some true } = .lawful := by decide
example : literal { date := some 20120202, method := some .purchase, allocation := some .uniform, landBuilding := some true } = .unlawful := by decide
example : calibrated { date := some 20000101, method := some .purchase, allocation := some .uniform } = .unlawful := by decide
/-- calibrated의 금액 비교: 익금 쪽이면 과세관청 가액이 정당한 가액 이하일 때, 손금 쪽이면 이상일 때 적법. -/
example : calibrated { date := some 19950529, method := some .other, basis := some .fmvAcquired, fmvShown := some false, role := some .income, taxValue := some 333000, properValue := some 400000 } = .lawful := by decide
example : calibrated { date := some 19950529, method := some .other, basis := some .fmvAcquired, fmvShown := some false, role := some .income, taxValue := some 400001, properValue := some 400000 } = .unlawful := by decide
example : calibrated { date := some 20050101, method := some .purchase, basis := some .price, role := some .deduction, taxValue := some 90, properValue := some 100 } = .unlawful := by decide

end VJK.CIT.AssetCost
