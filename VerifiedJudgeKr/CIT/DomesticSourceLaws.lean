import VerifiedJudgeKr.CIT.DomesticSource

/-! # 외국법인·비거주자 국내원천소득 규칙의 일반 성질 -/

namespace VJK.CIT.DomesticSource

/-- 요건이 다투어지지 않은 국내 지급 이자·배당은 국내원천소득이다. -/
example : literal { date := 20050101, category := some .interest, domesticPayer := some true } = .lawful := by decide
example : literal { date := 20050101, category := some .dividend } = .lawful := by decide
/-- 금전 대차의 대가가 아니면 이자소득으로 과세할 수 없다. -/
example : literal { date := 20050101, category := some .interest, loanInterest := some false } = .unlawful := by decide

/-- 사용료 사용지·지급지: 1988년까지는 사용지만, 1989년부터 국내 지급도 포함. -/
example : literal { date := 19881231, category := some .royalty, usedInKorea := some false, domesticPayer := some true } = .unlawful := by decide
example : literal { date := 19890101, category := some .royalty, usedInKorea := some false, domesticPayer := some true } = .lawful := by decide
/-- 1997년부터 사용지 기준 조세조약이 있으면 국외 사용분은 국내 지급이어도 제외. -/
example : literal { date := 19961231, category := some .royalty, usedInKorea := some false, domesticPayer := some true, treatyUseBased := some true } = .lawful := by decide
example : literal { date := 19970101, category := some .royalty, usedInKorea := some false, domesticPayer := some true, treatyUseBased := some true } = .unlawful := by decide

/-- 국내 미등록 특허: 문언은 국내 제조·판매에 사실상 사용되면 국내원천, 판례 반영 규칙은 사용지 기준 조약이 있으면 부정. -/
example : literal { date := 20100101, category := some .royalty, royaltyKind := some .patent, registeredInKorea := some false, usedInKorea := some true, treatyUseBased := some true } = .lawful := by decide
example : calibrated { date := 20100101, category := some .royalty, royaltyKind := some .patent, registeredInKorea := some false, usedInKorea := some true, treatyUseBased := some true } = .unlawful := by decide
/-- 사용지 기준 조약이 없으면 2009년 이후 발생분은 두 규칙이 같다. -/
example : calibrated { date := 20100101, category := some .royalty, royaltyKind := some .patent, registeredInKorea := some false, usedInKorea := some true, treatyUseBased := some false } = .lawful := by decide
/-- 국제조세조정에 관한 법률 제28조 삭제(2019. 1. 1.) 뒤 지급분은 `calibrated`도 문언과 같다(보정용 판례 없음). -/
example : calibrated { date := 20181231, category := some .royalty, royaltyKind := some .patent, registeredInKorea := some false, usedInKorea := some true, treatyUseBased := some true } = .unlawful := by decide
example : calibrated { date := 20200101, category := some .royalty, royaltyKind := some .patent, registeredInKorea := some false, usedInKorea := some true, treatyUseBased := some true } = .lawful := by decide
example : calibrated { date := 20200101, category := some .royalty, royaltyKind := some .patent, registeredInKorea := some false, usedInKorea := some false, treatyUseBased := some true } = .unlawful := by decide
/-- 국내 등록 특허의 국내 사용 대가는 국내원천소득이다. -/
example : calibrated { date := 20100101, category := some .royalty, royaltyKind := some .patent, registeredInKorea := some true, usedInKorea := some true, treatyUseBased := some true } = .lawful := by decide

/-- 노하우: 판례 반영 규칙은 비공개 기술정보를 요구한다. -/
example : literal { date := 19910101, category := some .royalty, royaltyKind := some .knowhow, secretKnowhow := some false } = .lawful := by decide
example : calibrated { date := 19910101, category := some .royalty, royaltyKind := some .knowhow, secretKnowhow := some false } = .unlawful := by decide

/-- 장치·용구 사용료: 2004~2012년에는 사용료 호에 없다(선박등임대소득으로 이동). -/
example : literal { date := 20031231, category := some .royalty, royaltyKind := some .equipment } = .lawful := by decide
example : literal { date := 20040101, category := some .royalty, royaltyKind := some .equipment } = .unlawful := by decide
/-- 판례 반영 규칙: 외국법인이 장치를 운용하며 제공한 용역의 대가는 장치 사용료가 아니다. -/
example : calibrated { date := 20031231, category := some .royalty, royaltyKind := some .equipment, equipmentLease := some false } = .unlawful := by decide

/-- 부동산주식: 부동산 등 비율 50% 이상이고 비상장이어야 한다(1999년 이후). -/
example : literal { date := 20050101, category := some .realEstateGain, shareTransfer := some true, realEstatePct := some 50 } = .lawful := by decide
example : literal { date := 20050101, category := some .realEstateGain, shareTransfer := some true, realEstatePct := some 49 } = .unlawful := by decide
example : literal { date := 20050101, category := some .realEstateGain, shareTransfer := some true, realEstatePct := some 80, listed := some true } = .unlawful := by decide

/-- 유가증권: 시장 양도이고 지분 25% 미만이면 제외, 25% 이상이면 과세, 지분율을 모르면 유보. -/
example : literal { date := 20100101, category := some .securitiesGain, viaMarket := some true, ownershipPct := some 24 } = .unlawful := by decide
example : literal { date := 20100101, category := some .securitiesGain, viaMarket := some true, ownershipPct := some 25 } = .lawful := by decide
example : literal { date := 20100101, category := some .securitiesGain, viaMarket := some true } = .undetermined := by decide
/-- 합병에 따른 주식 이전: 문언 규칙은 양도가 아니라고, 판례 반영 규칙은 양도라고 본다. -/
example : literal { date := 20060801, category := some .securitiesGain, byMerger := some true } = .unlawful := by decide
example : calibrated { date := 20060801, category := some .securitiesGain, byMerger := some true } = .lawful := by decide

/-- 위약금·배상금: 본래 계약 내용이 되는 지급 자체의 손해를 넘지 않으면 기타소득이 아니다. -/
example : literal { date := 20050101, category := some .other, otherKind := some .penalty, exceedsLoss := some false } = .unlawful := by decide
/-- 경제적 이익: 판례 반영 규칙은 소득을 얻은 외국법인 자신의 국내 사업과 관련되어야 한다. -/
example : literal { date := 20000101, category := some .other, otherKind := some .benefit, recipientBusiness := some false, payerBusiness := some true } = .lawful := by decide
example : calibrated { date := 20000101, category := some .other, otherKind := some .benefit, recipientBusiness := some false, payerBusiness := some true } = .unlawful := by decide

/-- 조세조약: 문언 규칙은 명의상 수취인 기준, 판례 반영 규칙은 명목상 회사이면 실질귀속자 기준. -/
example : literal { date := 20050101, treatyBars := some true, conduit := some true, ownerTreatyBars := some false } = .unlawful := by decide
example : calibrated { date := 20050101, treatyBars := some true, conduit := some true, ownerTreatyBars := some false } = .lawful := by decide
/-- 명목상 회사가 아니면 조약이 과세를 막는다. 실질귀속자 기준으로도 조약이 막으면 과세할 수 없다. -/
example : calibrated { date := 20050101, treatyBars := some true, conduit := some false } = .unlawful := by decide
example : calibrated { date := 20050101, treatyBars := some true, conduit := some true, ownerTreatyBars := some true } = .unlawful := by decide

/-- 외국 단체(2019년까지): 독립된 귀속주체이면 단체에 법인세, 구성원 과세는 위법. 가려지지 않았으면 유보. -/
example : calibrated { date := 20050101, assessed := some .entity, taxKind := some .corporate, entitySeparate := some true } = .lawful := by decide
example : calibrated { date := 20050101, assessed := some .members, entitySeparate := some true } = .unlawful := by decide
example : calibrated { date := 20050101, assessed := some .members, entitySeparate := some false } = .lawful := by decide
example : calibrated { date := 20050101, assessed := some .members } = .undetermined := by decide
example : literal { date := 20050101, assessed := some .members } = .lawful := by decide
/-- 이익을 분배하는 영리단체 자체에 소득세를 과세할 수는 없다(외국법인이 아니어도). -/
example : calibrated { date := 20050101, assessed := some .entity, taxKind := some .income, entitySeparate := some false } = .unlawful := by decide
example : literal { date := 20050101, assessed := some .entity, taxKind := some .income, entitySeparate := some false } = .lawful := by decide

/-- 2020년 이후(법인세법 제93조의2): 원칙은 투자자, 기구가 투자자를 입증하지 못하면 기구가 실질귀속자. -/
example : calibrated { date := 20200101, assessed := some .members } = .lawful := by decide
example : calibrated { date := 20200101, assessed := some .entity } = .unlawful := by decide
example : calibrated { date := 20200101, assessed := some .entity, investorsProven := some false } = .lawful := by decide
/-- 법인 아닌 단체인 기구는 제1호만으로는 실질귀속자가 되지 않는다. -/
example : calibrated { date := 20200101, assessed := some .entity, vehicleTreatyLiable := some true, entitySeparate := some false } = .unlawful := by decide
example : calibrated { date := 20200101, assessed := some .entity, vehicleTreatyLiable := some true } = .lawful := by decide

/-- 세 부분 가운데 하나라도 부정되면 위법이다(다른 부분이 유보여도). -/
example : calibrated { date := 20050101, category := some .dividend, domesticPayer := some false, assessed := some .members } = .unlawful := by decide

end VJK.CIT.DomesticSource
