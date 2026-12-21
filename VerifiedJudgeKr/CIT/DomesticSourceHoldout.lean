import VerifiedJudgeKr.CIT.DomesticSource

/-!
# 외국법인·비거주자 국내원천소득 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/cit93/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.DomesticSource.Holdout

open Verdict

/-- 80누244-1 (선고 19811013). 상고기각(원고 상고). 이 사건 컨테이너는 국내에서의 외국화물 또는 보세화물의 적재수송에 사용된 용구(시행령 제122조 제3항)에 해당하고 그 임차사용료는 법인세법 제55조 제1항 제9호 (다)의 국내원천소득이므로 100분의 25 세율로 원천법인세를 부과한 처분은 적법하다는 원심을 수긍하였다. 제5호의 물적 용역업·서비스업 소득으로 2% 세율을 적용하여야  -/
def «80누244-1» : Facts := { date := 19811013, category := some .royalty, taxKind := some .corporate, royaltyKind := some .equipment, domesticPayer := some true, usedInKorea := some true, equipmentLease := some true }

/-- 83누646-1 (선고 19840424). 상고기각(원고 상고). 원고가 1979. 12. 24.부터 1981. 3. 13.까지 한국 내 조선업체들에 독일 회사 제품의 선박용품을 수입하여 공급하거나 판매를 중개하여 독일업체들과의 약정에 따른 최소한 공급가액의 5%에 해당하는 수수료를 받은 사실을 인정하고, 이를 원고 법인의 국내에서 영위하는 사업에서 발생하는 국내원천소득으로 보아 부과처분이 적법하다 -/
def «83누646-1» : Facts := { date := 19810313, category := some .business, taxKind := some .corporate, performedInKorea := some true }

/-- 86누212-1 (선고 19861028). 상고기각(피고 상고). 베켓사가 제공한 용역은 동종 용역수행자가 통상 보유하는 전문적 지식·기능으로 수행하는 단순한 인적용역(제55조 제1항 제6호)이고, 학술용역이 포함되어 있어도 학술적 정보의 제공이 아니어서 제9호의 사용료소득이 아니라는 원심을 수긍하였다. 나아가 한미조세협약 제8조 제1항, 제5항, 제6항에 따라 국내에 고정사업장이 없는 미국법인의  -/
def «86누212-1» : Facts := { date := 19861028, category := some .royalty, taxKind := some .corporate, royaltyKind := some .knowhow, domesticPayer := some true, secretKnowhow := some false, treatyBars := some true }

/-- 86누225-1 (선고 19870310). 용역은 미공개된 특별한 지식·경험을 전수하는 노하우가 아니라 동종 용역업자가 통상 수행할 수 있는 성질의 것이어서 제55조 제1항 제6호, 시행령 제122조 제2항 제4호의 인적용역에 해당한다고 보았다. 국내 고정사업장 없는 미국법인이 6개월을 넘지 않는 기간(5개월 계약) 내에 용역을 제공하고 받은 대가이므로 한미조세협약 제8조에 의하여 면세되고, 이를  -/
def «86누225-1» : Facts := { date := 19870310, category := some .royalty, taxKind := some .corporate, royaltyKind := some .knowhow, domesticPayer := some true, secretKnowhow := some false, treatyBars := some true }

/-- 85누880-1 (선고 19870609). 판매자인 외국법인이 국내에 사업장이 없고 판매된 원면도 국내에 있는 것이 아니면(미국 내 원면) 캐링차지는 시행령 제122조 제5항 제1호(국내 자산·국내 영위 사업 관련 보험금·보상금·손해배상금)에도 제7호(국내 사업·국내 제공 인적용역·국내 자산 관련 경제적 이익)에도 해당하지 않는다고 하여 원천징수의무를 부정한 원심을 지지하였다. 손해배상청구권이 국내 -/
def «85누880-1» : Facts := { date := 19870609, category := some .other, taxKind := some .corporate, domesticPayer := some true, domesticAsset := some false, recipientBusiness := some false }

/-- 87누1050-1 (선고 19890509). 훈련용역은 동종 용역수행자가 통상 보유하는 전문지식·특별한 기능으로 수행하는 기술용역에 불과하고, 다소의 기술적 정보가 전수되더라도 그것이 주된 목적이 아니라 군납에 필수적으로 부수하는 것이며, 대가(미화 41,000달러)도 파견교관의 왕복항공료·국내체재 중 숙식비·일당 등 실비변상적 성질이어서 사용료가 아니라 인적용역소득이라는 원심을 지지하고 피고 상고를 -/
def «87누1050-1» : Facts := { date := 19890509, category := some .royalty, taxKind := some .corporate, royaltyKind := some .knowhow, domesticPayer := some true, performedInKorea := some true, secretKnowhow := some false }

/-- 91누3703-2 (선고 19920121). 계약서상 매도인 '데이비 코리아'는 형식에 불과하고 실질상 원고가 매도인이므로 실질과세 원칙에 따라 국내관련 소득이 원고에게 귀속된다는 원심을 지지하였다. 판매계약은 플랜트 자체를 하나의 단위로 한 실질적 플랜트 단위 건설판매계약이고 관련 소득은 국내원천소득이며, 소득 발생지가 국내인 이상 실현이 국내지점을 거쳤는지 외국 본점·지점을 통하였는지 구별하지 않 -/
def «91누3703-2» : Facts := { date := 19920121, taxKind := some .corporate, performedInKorea := some true, treatyBars := some false }

/-- 91누6887-1 (선고 19920512). 파기환송. 원심은 실질상 원고가 국내 자동차 생산과정에서 특허를 사용하고 현지법인을 통하여 대가를 지급한 것이라며 처분을 적법하다고 하였으나, 대법원은 특허권은 등록국 영역 내에서만 효력이 미치고 제9호 가목과 한미조세협약 제6조·제14조 제4항은 대한민국에 특허권을 등록하여 국내에서 특허실시권을 가지는 경우의 사용대가를 의미한다고 하여, 이 사용료는 미국 -/
def «91누6887-1» : Facts := { date := 19890609, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, domesticPayer := some false, usedInKorea := some false, registeredInKorea := some false, treatyUseBased := some true, treatyBars := some true }

/-- 91누8852-1 (선고 19920623). 피고는 원고가 국내 고정사업장(법인세법 제56조 제1항 제4호, 한독조세협정 제5조 제2항)을 통하여 재화·용역 공급사업을 하여 국내원천소득을 얻은 것으로 보아 과세하였다. 대법원은 계약이 실질적으로 플랜트 단위의 하나의 건설판매계약으로 국내에서 이루어졌고 관련 소득이 모두 국내 사업활동 관련 소득이라는 원심을 지지하면서, 해외기자재를 FOB 조건으로 공급 -/
def «91누8852-1» : Facts := { date := 19920623, category := some .business, taxKind := some .corporate, domesticPayer := some true, performedInKorea := some true, treatyBars := some false }

/-- 94누15653-1 (선고 19950411). 사용료란 통상 노하우라고 일컫는 발명·기술·제조방법·경영방법 등에 관한 비공개 기술정보를 사용하는 대가를 말하는데, 각 소프트웨어의 기능·도입가격·특약내용 등에 비추어 그 도입은 단순한 상품 수입이 아니라 노하우 또는 그 기술의 도입이라고 보아 처분(원천징수분)을 적법하다고 한 원심을 지지하였다. 처분은 한영조세조약 제12조 제3항, 한일조세조약 제11조의 -/
def «94누15653-1» : Facts := { date := 19941221, category := some .royalty, taxKind := some .corporate, royaltyKind := some .knowhow, domesticPayer := some true, secretKnowhow := some true }

/-- 95누15438-1 (선고 19960924). 외국법인이 국내에 사업장이 없고 지급받은 금액이 '국내에 있는 자산과 관련하여' 받은 손해배상금이나 경제적 이익이 아님이 분명하므로 시행령 제122조 제7항 제1호·제8호 어느 것에도 해당하지 않는다고 하여 원심을 지지하였다. 법인세법기본통칙 6-1-29…54(현실적 손해를 초과하는 클레임 배상금 등 포함)는 법규적 효력이 없고 제1호를 확장 해석할 근거도 -/
def «95누15438-1» : Facts := { date := 19940603, category := some .other, taxKind := some .corporate, otherKind := some .penalty, domesticPayer := some true, domesticAsset := some false, recipientBusiness := some false }

/-- 95누8904-1 (선고 19961115). 수산물 거래는 실질상 매매가 아니라 한국 수산회사와 일본 도매업자 사이 매매의 중개·알선이라는 원심 인정을 지지하였다. 중개용역의 중요하고 본질적인 부분이 서울지점을 통하여 한국 내에서 이루어졌고 본점 수행분도 실질적으로 한국 내에서 용역을 제공한 것이어서 수수료 소득은 국내원천소득이며, 한일 조세협약 제6조 제2항에 따라 본점·지점 귀속 비율과 상관없이  -/
def «95누8904-1» : Facts := { date := 19881225, taxKind := some .corporate, domesticPayer := some true, performedInKorea := some true, treatyBars := some false }

/-- 97누966-1 (선고 19971209). 외국법인이 내국법인에 대하여 가지는 손해배상청구권 등을 시행령 제122조 제7항 제1호·제7호의 국내에 있는 '자산'으로 볼 수 없으므로 받은 손해배상금 등은 '국내에 있는 자산과 관련하여 받은 손해배상금이나 경제적 이익'이 아니어서 국내원천소득이 아니라고 하였다. 원심 이유에 다소 부적절한 점이 있으나 결론은 정당하다고 하여 피고 상고를 기각하였다. 기본 -/
def «97누966-1» : Facts := { date := 19950509, category := some .other, taxKind := some .corporate, otherKind := some .penalty, domesticPayer := some true, domesticAsset := some false }

/-- 97누4005-1 (선고 19971212). 나목의 사용료는 노하우라고 일컫는 비공개 기술정보를 사용하는 대가인데, 이 사건 소프트웨어는 비공개 원시코드 제공이나 개별 주문 제작·개작이 없고 경쟁제품이 많으며 가격이 정형화·확정된 범용 소프트웨어로서, 복제판매권 등을 받지 않은 채 외국 공급업자가 스스로 복제한 것을 수입·판매한 상품에 불과하여 노하우의 전수로 볼 수 없다고 한 원심을 지지하였다. 도 -/
def «97누4005-1» : Facts := { date := 19920408, category := some .royalty, taxKind := some .corporate, royaltyKind := some .knowhow, domesticPayer := some true, secretKnowhow := some false }

theorem «80누244-1_ok» : calibrated «80누244-1» = lawful := by decide
theorem «83누646-1_ok» : calibrated «83누646-1» = lawful := by decide
theorem «86누212-1_ok» : calibrated «86누212-1» = unlawful := by decide
theorem «86누225-1_ok» : calibrated «86누225-1» = unlawful := by decide
theorem «85누880-1_fail» : calibrated «85누880-1» ≠ unlawful := by decide
theorem «87누1050-1_ok» : calibrated «87누1050-1» = unlawful := by decide
theorem «91누3703-2_ok» : calibrated «91누3703-2» = lawful := by decide
theorem «91누6887-1_ok» : calibrated «91누6887-1» = unlawful := by decide
theorem «91누8852-1_ok» : calibrated «91누8852-1» = lawful := by decide
theorem «94누15653-1_ok» : calibrated «94누15653-1» = lawful := by decide
theorem «95누15438-1_fail» : calibrated «95누15438-1» ≠ unlawful := by decide
theorem «95누8904-1_ok» : calibrated «95누8904-1» = lawful := by decide
theorem «97누966-1_fail» : calibrated «97누966-1» ≠ unlawful := by decide
theorem «97누4005-1_ok» : calibrated «97누4005-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «80누244-1_literal» : literal «80누244-1» = lawful := by decide
theorem «83누646-1_literal» : literal «83누646-1» = lawful := by decide
theorem «86누212-1_literal» : literal «86누212-1» = unlawful := by decide
theorem «86누225-1_literal» : literal «86누225-1» = unlawful := by decide
theorem «85누880-1_literal_fails» : literal «85누880-1» ≠ unlawful := by decide
theorem «87누1050-1_literal_fails» : literal «87누1050-1» ≠ unlawful := by decide
theorem «91누3703-2_literal» : literal «91누3703-2» = lawful := by decide
theorem «91누6887-1_literal» : literal «91누6887-1» = unlawful := by decide
theorem «91누8852-1_literal» : literal «91누8852-1» = lawful := by decide
theorem «94누15653-1_literal» : literal «94누15653-1» = lawful := by decide
theorem «95누15438-1_literal_fails» : literal «95누15438-1» ≠ unlawful := by decide
theorem «95누8904-1_literal» : literal «95누8904-1» = lawful := by decide
theorem «97누966-1_literal_fails» : literal «97누966-1» ≠ unlawful := by decide
theorem «97누4005-1_literal_fails» : literal «97누4005-1» ≠ unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("80누244-1", «80누244-1», lawful),
  ("83누646-1", «83누646-1», lawful),
  ("86누212-1", «86누212-1», unlawful),
  ("86누225-1", «86누225-1», unlawful),
  ("85누880-1", «85누880-1», unlawful),
  ("87누1050-1", «87누1050-1», unlawful),
  ("91누3703-2", «91누3703-2», lawful),
  ("91누6887-1", «91누6887-1», unlawful),
  ("91누8852-1", «91누8852-1», lawful),
  ("94누15653-1", «94누15653-1», lawful),
  ("95누15438-1", «95누15438-1», unlawful),
  ("95누8904-1", «95누8904-1», lawful),
  ("97누966-1", «97누966-1», unlawful),
  ("97누4005-1", «97누4005-1», unlawful)
]

end VJK.CIT.DomesticSource.Holdout
