import VerifiedJudgeKr.PIT.Rate

/-! # 양도소득세 세율 구분 규칙의 일반 성질 -/

namespace VJK.PIT.Rate

/-! ## 미등기양도자산 -/

/-- 미등기 세율은 양도일로 갈린다: 80%(1979~80), 75%(1981~98), 65%(1999~2001), 60%(2002~03), 70%(2004~). -/
example : unregisteredRate 19801231 = some 80 ∧ unregisteredRate 19981231 = some 75 ∧ unregisteredRate 20011231 = some 65
    ∧ unregisteredRate 20031231 = some 60 ∧ unregisteredRate 20040101 = some 70 := by decide
/-- 취득 등기 없이 양도한 부동산은 중과, 등기를 마쳤으면 위법. -/
example : literal { date := some 20100101, applied := some .unregistered, asset := some .realEstate, registered := some false } = .lawful := by decide
example : literal { date := some 20100101, applied := some .unregistered, asset := some .realEstate, registered := some true } = .unlawful := by decide
/-- 처분이 적용한 세율이 양도일의 미등기 세율과 다르면 위법. -/
example : literal { date := some 20030601, applied := some .unregistered, registered := some false, appliedRate := some 70 } = .unlawful := by decide
example : literal { date := some 20030601, applied := some .unregistered, registered := some false, appliedRate := some 60 } = .lawful := by decide
/-- 시행령 제외 자산은 그 호가 있던 기간에만 제외된다: 5호는 2000. 1. 1.~2018. 2. 12., 6·7호는 2010. 2. 18.부터. -/
example : literal { date := some 20050101, applied := some .unregistered, registered := some false, exclusion := some .inheritedPublic } = .unlawful := by decide
example : literal { date := some 19990101, applied := some .unregistered, registered := some false, exclusion := some .inheritedPublic } = .lawful := by decide
example : literal { date := some 20180213, applied := some .unregistered, registered := some false, exclusion := some .inheritedPublic } = .lawful := by decide
example : literal { date := some 20100217, applied := some .unregistered, registered := some false, exclusion := some .reservedLand } = .lawful := by decide
example : literal { date := some 20100218, applied := some .unregistered, registered := some false, exclusion := some .reservedLand } = .unlawful := by decide
/-- 문언과 보정의 차이 1: 부동산을 취득할 수 있는 권리는 등기가 가능했던 사정이 없으면 보정 규칙에서 중과할 수 없다. -/
example : literal { date := some 20060101, applied := some .unregistered, asset := some .acquireRight, registered := some false } = .lawful := by decide
example : calibrated { date := some 20060101, applied := some .unregistered, asset := some .acquireRight, registered := some false } = .unlawful := by decide
/-- 문언과 보정의 차이 2: 부득이한 사정이 있으면 보정 규칙에서 제외. -/
example : literal { date := some 20060101, applied := some .unregistered, asset := some .realEstate, registered := some false, unavoidable := some true } = .lawful := by decide
example : calibrated { date := some 20060101, applied := some .unregistered, asset := some .realEstate, registered := some false, unavoidable := some true } = .unlawful := by decide
/-- 보정 규칙은 문언 규칙보다 미등기 중과를 넓히지 않는다(부동산·취득할 수 있는 권리, 사실이 모두 적힌 경우). -/
example : ∀ r g u : Bool,
    unregisteredCalibrated { date := some 20060101, asset := some .realEstate, registered := some r, regFeasible := some g, unavoidable := some u } = true →
    unregisteredLiteral { date := some 20060101, asset := some .realEstate, registered := some r, regFeasible := some g, unavoidable := some u } = true := by decide
example : ∀ r g u : Bool,
    unregisteredCalibrated { date := some 20060101, asset := some .acquireRight, registered := some r, regFeasible := some g, unavoidable := some u } = true →
    unregisteredLiteral { date := some 20060101, asset := some .acquireRight, registered := some r, regFeasible := some g, unavoidable := some u } = true := by decide

/-! ## 단기보유 -/

/-- 보유기간은 취득일과 양도일로 계산한다. -/
example : holdOf { date := some 20060630, acqDate := some 20050701 } = some .under1y := by decide
example : holdOf { date := some 20060701, acqDate := some 20050701 } = some .y1to2 := by decide
example : holdOf { date := some 20070701, acqDate := some 20050701 } = some .over2y := by decide
/-- 상속받은 자산은 피상속인의 취득일부터 센다(제104조②). -/
example : literal { date := some 20060601, applied := some .shortTerm, acqDate := some 20060101, succession := some .inheritance, predAcqDate := some 19900101 } = .unlawful := by decide
example : literal { date := some 20060601, applied := some .shortTerm, acqDate := some 20060101 } = .lawful := by decide
/-- 2002~2003년에는 1년 이상 보유 자산에 단기보유 세율이 없었다. -/
example : literal { date := some 20030601, applied := some .shortTerm, acqDate := some 20020101 } = .unlawful := by decide
example : literal { date := some 20040601, applied := some .shortTerm, acqDate := some 20030101 } = .lawful := by decide
/-- 2014. 1. 1.~2021. 5. 31. 주택은 1년 이상 보유하면 단기보유 세율이 없다. -/
example : literal { date := some 20150601, applied := some .shortTerm, acqDate := some 20140101, housing := some true } = .unlawful := by decide
example : literal { date := some 20150601, applied := some .shortTerm, acqDate := some 20140101, housing := some false } = .lawful := by decide
/-- 2년 이상 보유하면 언제나 위법, 보유기간을 모르면 판단 유보. -/
example : literal { date := some 20100601, applied := some .shortTerm, acqDate := some 20080101 } = .unlawful := by decide
example : literal { date := some 20100601, applied := some .shortTerm } = .undetermined := by decide
/-- 1년 미만 세율을 적용했는데 실제로는 1년 이상 2년 미만이면 위법(2002년 이후). -/
example : literal { date := some 20060901, applied := some .shortTerm, acqDate := some 20050701, appliedHold := some .under1y } = .unlawful := by decide
/-- 단기보유 세율표. -/
example : shortTermRate 20060101 .under1y false = some 50 ∧ shortTermRate 20060101 .y1to2 false = some 40
    ∧ shortTermRate 20030101 .under1y false = some 36 ∧ shortTermRate 20030101 .y1to2 false = none
    ∧ shortTermRate 20150101 .under1y true = some 40 ∧ shortTermRate 20220101 .under1y true = some 70
    ∧ shortTermRate 20220101 .y1to2 true = some 60 := by decide

/-! ## 비사업용 토지 -/

/-- 비사업용 토지 구분은 2006. 1. 1.부터 있다. -/
example : literal { date := some 20051231, applied := some .nonBusinessLand, useMet := some false } = .unlawful := by decide
example : literal { date := some 20060101, applied := some .nonBusinessLand, useMet := some false } = .lawful := by decide
/-- 사업용 요건을 충족하면 위법, 심리되지 않았으면 판단 유보. -/
example : literal { date := some 20080101, applied := some .nonBusinessLand, useMet := some true } = .unlawful := by decide
example : calibrated { date := some 20080101, applied := some .nonBusinessLand } = .undetermined := by decide
/-- 60% 세율은 2007. 1. 1.~2009. 3. 15. 양도분에만 있다. -/
example : literal { date := some 20080101, applied := some .nonBusinessLand, useMet := some false, appliedRate := some 60 } = .lawful := by decide
example : literal { date := some 20080101, applied := some .nonBusinessLand, useMet := some false, appliedRate := some 50 } = .unlawful := by decide
/-- 문언과 보정의 차이: 피상속인 보유 중 생긴 부득이한 사유. -/
example : literal { date := some 20080101, applied := some .nonBusinessLand, useMet := some false, excuse := some true, excuseDecedent := some true } = .lawful := by decide
example : calibrated { date := some 20080101, applied := some .nonBusinessLand, useMet := some false, excuse := some true, excuseDecedent := some true } = .unlawful := by decide
/-- 문언과 보정의 차이: 한 필지의 다른 부분이 비사업용이라는 사정만으로는 보정 규칙에서 중과할 수 없다.
2018. 1. 1. 이후에는 문언(제104조⑤ 후문)도 같다. -/
example : literal { date := some 20080101, applied := some .nonBusinessLand, useMet := some true, otherPartNonBiz := some true } = .lawful := by decide
example : calibrated { date := some 20080101, applied := some .nonBusinessLand, useMet := some true, otherPartNonBiz := some true } = .unlawful := by decide
example : literal { date := some 20180101, applied := some .nonBusinessLand, useMet := some true, otherPartNonBiz := some true } = .unlawful := by decide

/-! ## 1세대 다주택 -/

/-- 3주택 중과는 2004. 1. 1.부터, 2주택 중과는 2007. 1. 1.~2008. 12. 31.과 2018. 4. 1.(조정대상지역)부터. -/
example : literal { date := some 20031231, applied := some .multiHouse, threshold := some 3, houses := some 3 } = .unlawful := by decide
example : literal { date := some 20040101, applied := some .multiHouse, threshold := some 3, houses := some 3 } = .lawful := by decide
example : literal { date := some 20061231, applied := some .multiHouse, threshold := some 2, houses := some 2 } = .unlawful := by decide
example : literal { date := some 20070101, applied := some .multiHouse, threshold := some 2, houses := some 2 } = .lawful := by decide
example : literal { date := some 20100101, applied := some .multiHouse, threshold := some 2, houses := some 2 } = .unlawful := by decide
/-- 2009. 3. 16. 이후에는 지정지역(2018. 4. 1.부터 조정대상지역) 밖이면 중과하지 않는다. -/
example : literal { date := some 20100101, applied := some .multiHouse, threshold := some 3, houses := some 3, regulatedArea := some false } = .unlawful := by decide
example : literal { date := some 20190101, applied := some .multiHouse, threshold := some 2, houses := some 2, regulatedArea := some true } = .lawful := by decide
/-- 주택 수가 기준에 못 미치면 위법. -/
example : literal { date := some 20060101, applied := some .multiHouse, threshold := some 3, houses := some 2 } = .unlawful := by decide
/-- 혼인 5년 특례(시행령 제167조의3⑨)는 2012. 2. 2. 이후 양도분부터 문언에 있다. -/
example : literal { date := some 20130101, applied := some .multiHouse, threshold := some 3, houses := some 3, marriageDate := some 20100101, spouseHouses := some 1 } = .unlawful := by decide
example : literal { date := some 20160101, applied := some .multiHouse, threshold := some 3, houses := some 3, marriageDate := some 20100101, spouseHouses := some 1 } = .lawful := by decide
/-- 문언과 보정의 차이: 그 전 양도분에서 혼인 1년 이내는 위법, 1년 넘고 5년 이내는 판단 유보, 5년 넘으면 적법. -/
example : literal { date := some 20060101, applied := some .multiHouse, threshold := some 3, houses := some 3, marriageDate := some 20050601, spouseHouses := some 1 } = .lawful := by decide
example : calibrated { date := some 20060101, applied := some .multiHouse, threshold := some 3, houses := some 3, marriageDate := some 20050601, spouseHouses := some 1 } = .unlawful := by decide
example : calibrated { date := some 20080101, applied := some .multiHouse, threshold := some 3, houses := some 3, marriageDate := some 20050601, spouseHouses := some 1 } = .undetermined := by decide
example : calibrated { date := some 20080101, applied := some .multiHouse, threshold := some 3, houses := some 3, marriageDate := some 20010601, spouseHouses := some 1 } = .lawful := by decide
/-- 문언과 보정의 차이: 제외 주택을 뺀 일반주택이 2개인 3주택 중과는 대체취득 사정에 달려 있다. -/
example : literal { date := some 20080101, applied := some .multiHouse, threshold := some 3, generalHouses := some 2 } = .lawful := by decide
example : calibrated { date := some 20080101, applied := some .multiHouse, threshold := some 3, generalHouses := some 2 } = .undetermined := by decide
example : calibrated { date := some 20080101, applied := some .multiHouse, threshold := some 3, generalHouses := some 2, tempReplacement := some true } = .unlawful := by decide
example : calibrated { date := some 20080101, applied := some .multiHouse, threshold := some 3, generalHouses := some 2, tempReplacement := some false } = .lawful := by decide
/-- 일반주택이 1개뿐이면 문언으로도 위법(시행령 제167조의3①10호). -/
example : literal { date := some 20080101, applied := some .multiHouse, threshold := some 3, generalHouses := some 1 } = .unlawful := by decide

/-! ## 주식·국외자산 -/

/-- 중소기업 주식에 20%를 적용하면 위법. 2016. 1. 1.부터 중소기업 대주주는 20%. -/
example : literal { date := some 20080101, applied := some .shareGeneral, sme := some true } = .unlawful := by decide
example : literal { date := some 20080101, applied := some .shareGeneral, sme := some false } = .lawful := by decide
example : literal { date := some 20151231, applied := some .shareGeneral, sme := some true, major := some true } = .unlawful := by decide
example : literal { date := some 20160101, applied := some .shareGeneral, sme := some true, major := some true } = .lawful := by decide
/-- 국내 주식에 국외자산 세율을 적용하면 위법. -/
example : literal { applied := some .foreignAsset, asset := some .domesticShare } = .unlawful := by decide
example : literal { applied := some .foreignAsset, asset := some .foreignShare } = .lawful := by decide

/-! ## 공통 -/

/-- 세율 구분이 적혀 있지 않으면 판단 유보. -/
example : literal {} = .undetermined ∧ calibrated {} = .undetermined := by decide
/-- 주식·국외자산·단기보유에서는 문언 규칙과 보정 규칙이 같다(판단 함수가 보정 여부를 받지 않는다). -/
example : ∀ f : Facts, categoryOk true { f with applied := some .shareGeneral } = categoryOk false { f with applied := some .shareGeneral } := fun _ => rfl
example : ∀ f : Facts, categoryOk true { f with applied := some .shortTerm } = categoryOk false { f with applied := some .shortTerm } := fun _ => rfl
example : ∀ f : Facts, categoryOk true { f with applied := some .foreignAsset } = categoryOk false { f with applied := some .foreignAsset } := fun _ => rfl

end VJK.PIT.Rate
