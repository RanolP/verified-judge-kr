import VerifiedJudgeKr.CIT.DomesticSource

/-!
# 외국법인·비거주자 국내원천소득 보정용 판례 (2000~2014년 선고)

`scripts/cit93/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.DomesticSource.Calibration

open Verdict

/-- 97누11065-1 (선고 20000121). 도입가격이 거액이고 비밀 내용의 제3자 공개 금지 약정이 있으며 당시 국내에서 개발·공급이 불가능한 고도 기술이 담긴 소프트웨어의 도입은 노하우 도입이고 그 대가는 사용료소득이라는 원심을 지지하였다. 원시코드를 받아 재생산하지 않았다는 주장은 배척하였다. 지급 시기는 1989. 10. 24.~1991. 2. 25. -/
def «97누11065-1» : Facts := { date := 19910225, category := some .royalty, taxKind := some .corporate, royaltyKind := some .knowhow, domesticPayer := some true, secretKnowhow := some true }

/-- 97누11065-2 (선고 20000121). 불특정 다수 업체가 범용하도록 상용화된 자료처리용 소프트웨어를 특별한 개작 없이 구입한 것은 노하우 도입이 아니라 상품 수입이므로 사용료소득이 아니라고 보아 이 부분 원심을 파기환송하였다. 지급일은 판결에 따로 적혀 있지 않다(1991 사업연도 귀속). -/
def «97누11065-2» : Facts := { date := 19941221, category := some .royalty, taxKind := some .corporate, royaltyKind := some .knowhow, domesticPayer := some true, secretKnowhow := some false }

/-- 2004두2059-1 (선고 20050429). '국내에서 행하는 사업'의 주체는 내국법인이 아니라 외국법인만을 가리키고, 국내 사업장이 없거나 선박구매와 무관한 국내 사업장만 가진 해외 선주들이 납품회사를 지정해 준 것을 국내에서 사업을 한 것으로 볼 수 없으므로, 수수료는 외국법인이 국내에서 행하는 사업과 관련하여 제공받은 경제적 이익이 아니라는 원심을 지지하였다. -/
def «2004두2059-1» : Facts := { date := 20001228, category := some .other, taxKind := some .corporate, otherKind := some .benefit, domesticPayer := some true, recipientBusiness := some false, payerBusiness := some true }

/-- 2005두8641-1 (선고 20070907). 특허기술이 국내에 특허권으로 등록되지 않았고 지급금은 미국 자회사가 미국에서 판매한 제품의 미국 특허실시권 침해·사용에 기인한 것이지 국내 사용의 대가가 아니며, 미국에서 등록되면서 공개된 특허기술은 (나)목의 정보·노하우도 아니라는 원심을 지지하였다. 한미 조세협약 제6조 제3항(사용지 기준)을 함께 들었다. -/
def «2005두8641-1» : Facts := { date := 20031229, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, domesticPayer := some true, usedInKorea := some false, registeredInKorea := some false, secretKnowhow := some false, treatyUseBased := some true }

/-- 2005두16475-1 (선고 20080118). 통신위성·해저케이블의 점유·관리·통제·운용 주체는 외국법인들이고 원고는 전파 송수신 서비스를 이용한 것이어서, 외국법인들이 장비·설비를 임대하여 원고가 사용하게 한 것이 아니라 국외에서 통신사업 서비스를 제공한 것이므로 사용료소득이 아니라는 원심을 지지하였다. -/
def «2005두16475-1» : Facts := { date := 20031229, category := some .royalty, taxKind := some .corporate, royaltyKind := some .equipment, domesticPayer := some true, performedInKorea := some false, equipmentLease := some false }

/-- 2007두14190-1 (선고 20100128). 원고는 독립된 계약자로서 실반이 개발하거나 사용권을 가진 시스템·자료의 사용을 허락받아 국내 시험센터를 운영하였고, 제공받은 것은 비공개 기술정보(노하우)에 해당하므로 그 대가는 (나)목과 한·호 조세조약 제12조 제3호 (다)목의 사용료라는 원심을 지지하였다. 이 사건에서 사용료 판단은 부가가치세 대리납부 대상 여부의 전제로 다루어졌고, 부가가치세 부과처 -/
def «2007두14190-1» : Facts := { date := 20081225, category := some .royalty, taxKind := some .corporate, royaltyKind := some .knowhow, domesticPayer := some true, usedInKorea := some true, secretKnowhow := some true }

/-- 2007두6632-1 (선고 20100128). 원고는 독립된 계약자로서 실반이 개발하거나 사용권을 가진 시스템·자료의 사용을 허락받아 국내 시험센터를 운영하였고, 제공받은 것은 비공개 기술정보(노하우)에 해당하므로 그 대가는 (나)목과 한·호 조세조약 제12조 제3호 (다)목의 사용료라는 원심을 지지하였다. -/
def «2007두6632-1» : Facts := { date := 20081225, category := some .royalty, taxKind := some .corporate, royaltyKind := some .knowhow, domesticPayer := some true, usedInKorea := some true, secretKnowhow := some true }

/-- 2007두7574-1 (선고 20100128). 원고는 독립된 계약자로서 실반이 개발하거나 사용권을 가진 시스템·자료의 사용을 허락받아 국내 시험센터를 운영하였고, 제공받은 것은 비공개 기술정보(노하우)에 해당하므로 그 대가는 (나)목과 한·호 조세조약 제12조 제3호 (다)목의 사용료라는 원심을 지지하였다. -/
def «2007두7574-1» : Facts := { date := 20081225, category := some .royalty, taxKind := some .corporate, royaltyKind := some .knowhow, domesticPayer := some true, usedInKorea := some true, secretKnowhow := some true }

/-- 2007두19447-1 (선고 20100429). 양산참여권은 투자금과 대가관계에 있는 투자수익이 아니라 인센티브이고, 포기 대가는 재산권에 관한 계약의 위약·해약에 따른 손해배상금으로서 현실적 손해의 전보가 아니라 장차 양산사업에 참여하였을 경우 얻을 기대이익에 대한 배상이므로 본래 계약내용이 되는 지급 자체에 대한 손해를 넘는 배상이라는 원심을 지지하였다. 2003. 12. 22. 지급. -/
def «2007두19447-1» : Facts := { date := 20031222, category := some .other, taxKind := some .corporate, otherKind := some .penalty, domesticPayer := some true, exceedsLoss := some true }

/-- 2008두9959-1 (선고 20110526). 거래의 실질은 중계무역의 외관을 띤 자금차입이고 원고가 해외수출자에게 지급한 유산스 이자는 차입금 이자로서 외국법인의 국내원천 이자소득이라는 원심을 지지하였다. 거래는 1999~2004 사업연도. -/
def «2008두9959-1» : Facts := { date := 20041230, category := some .interest, taxKind := some .corporate, domesticPayer := some true, loanInterest := some true }

/-- 2010두5950-1 (선고 20120127). 원고는 구성원들과 별개의 재산을 보유하고 고유한 사업활동을 하는 영리단체로서 구성원과 독립된 권리·의무의 주체이므로 법인세법상 외국법인으로 보아 법인세를 과세해야 하고, 원고를 1비거주자로 보아 양도소득세를 부과한 처분은 위법하다는 원심을 지지하였다. -/
def «2010두5950-1» : Facts := { date := 20061229, category := some .realEstateGain, taxKind := some .income, assessed := some .entity, domesticAsset := some true, shareTransfer := some true, distributes := some true, entitySeparate := some true }

/-- 2010두11948-1 (선고 20120426). 벨기에 법인들은 형식상 거래당사자일 뿐 실질적 주체는 원고들이고 그 괴리는 조세회피 목적에서 비롯되었으므로 실질귀속자인 원고들(영국 법인)에게는 한·벨 조세조약 제13조 제3항이 적용되지 않는다는 원심을 지지하였다. 원고 2에 대하여는 자산비율요건(50% 이상)만으로 구 법인세법 제93조 제7호 소득이 된다고 정한 구 시행령 제132조 제10항 제2호가 무 -/
def «2010두11948-1» : Facts := { date := 20040909, category := some .realEstateGain, taxKind := some .corporate, domesticAsset := some true, shareTransfer := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some false }

/-- 2010두20164-1 (선고 20121011). 구 법인세법 제93조 제7호는 구 소득세법 제94조 제1항 제4호의 위임 근거까지 인용한 것이어서 시행령이 주식 등의 요건을 소득세법 시행령과 달리 정할 수 있다고 보아, 시행령 규정이 무효라는 원심을 파기환송하였다. 대법원 법리 방향(과세 가능)으로 적는다. 발행법인 자산비율 수치와 양도일은 판결에 없다. -/
def «2010두20164-1» : Facts := { date := 20031229, category := some .realEstateGain, taxKind := some .corporate, shareTransfer := some true }

/-- 2010두26858-1 (선고 20121011). 구 법인세법 제93조 제7호는 구 소득세법 제94조 제1항 제4호의 위임 근거까지 인용한 것이어서 시행령이 주식 등의 요건을 소득세법 시행령과 달리 정할 수 있다고 보아, 시행령 규정이 무효라는 원심을 파기환송하였다. 대법원 법리 방향(과세 가능)으로 적는다. 발행법인 자산비율 수치와 양도일은 판결에 없다. 다투어진 처분은 그 법인세를 과세표준으로 한 주민 -/
def «2010두26858-1» : Facts := { date := 20031229, category := some .realEstateGain, shareTransfer := some true }

/-- 2010두25466-1 (선고 20121025). 벨기에 법인과 룩셈부르크 법인은 명목상 회사이고 실질적 주체는 CVC 아시아이며 그 괴리는 조세회피 목적에서 비롯되었으므로 한·벨 조세조약 제10조, 제13조 제3항이 적용되지 않는다는 원심을 지지하였다. CVC 아시아는 구성원과 별개로 권리·의무의 주체가 될 수 있는 영리단체로서 외국법인이므로 그 구성원들에게 소득세를 과세해야 한다는 주장을 배척하였다.  -/
def «2010두25466-1» : Facts := { date := 20051125, taxKind := some .corporate, assessed := some .entity, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some false, distributes := some true, entitySeparate := some true }

/-- 2011두4411-1 (선고 20130711). 라부안 법인이 명목상 회사라는 원심 판단은 수긍하였으나, AIG 모펀드(유한 파트너십 등)가 구 법인세법상 외국법인으로 볼 수 있는 단체인지를 먼저 심리하지 않고 출자자들을 납세의무자로 본 것은 심리미진이라고 하여 파기환송하였다. 양도대금 지급일 2000. 7. 26. -/
def «2011두4411-1» : Facts := { date := 20000726, category := some .securitiesGain, taxKind := some .corporate, assessed := some .members, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some true, distributes := some true }

/-- 2011두7311-1 (선고 20130711). 벨기에 법인은 형식상 거래당사자일 뿐 실질적 주체는 케이만군도의 유한 파트너십으로서 법인인 소외 10 회사이고 그 괴리는 조세회피 목적에서 비롯되었으므로 원천납세의무자는 소외 10 회사라는 원심을 지지하였다(한·벨 조세조약 적용 배제). 양도일 2005. 1. 12. 판결 전체는 징수처분의 단위에 관한 다른 이유로 파기환송되었다. -/
def «2011두7311-1» : Facts := { date := 20050112, category := some .securitiesGain, taxKind := some .corporate, assessed := some .entity, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some false, entitySeparate := some true }

/-- 2011두7311-2 (선고 20130711). 투자자들이 법인이라는 증거가 없다는 이유만으로 위법하다고 본 원심을 파기하였다. 중간 단체인 소외 11 회사가 외국법인이나 외국법인으로 볼 수 있는 영리단체인지를 먼저 가려야 하고, 그렇다면 투자자들은 납세의무자가 될 수 없다고 하여 심리하도록 환송하였다. -/
def «2011두7311-2» : Facts := { date := 20050112, category := some .securitiesGain, taxKind := some .corporate, assessed := some .members, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some true }

/-- 2011두12917-1 (선고 20130926). 라부안 단체는 지분 취득에 관하여 형식상 거래당사자일 뿐 실질적 보유 주체는 법인인 파트너십 양수인이고 그 괴리는 조세회피 목적에서 비롯되었으므로 원천납세의무자는 파트너십 양수인이라는 원심을 지지하였다. 원천징수분 법인세 징수처분 부분은 상고기각. 배당은 2001~2002년. -/
def «2011두12917-1» : Facts := { date := 20031229, category := some .dividend, taxKind := some .corporate, assessed := some .entity, domesticPayer := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some false, entitySeparate := some true }

/-- 2011두22747-1 (선고 20131024). 라부안 법인은 전환사채 취득에 관하여 형식상 거래당사자일 뿐 실질적 주체는 구 법인세법상 외국법인인 미국 유한 파트너십들이고 그 괴리는 조세회피 목적에서 비롯되었다는 원심을 지지하였다. 파트너십들은 한·미 조세협약 제12조 제2항 (b)의 10% 세율 요건(법인)을 갖추지 못하여 (a)의 15%가 적용된다고 보았다. -/
def «2011두22747-1» : Facts := { date := 20031229, category := some .dividend, taxKind := some .corporate, assessed := some .entity, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some false, entitySeparate := some true }

/-- 2010두7208-1 (선고 20131128). 합병에 따른 주식 이전을 계기로 주식에 내재된 가치증가분이 실현된 것으로 볼 수 있고 외국법인에는 과세이연 특례가 없으므로 주식의 양도에 해당한다고 보아, 포괄승계는 양도가 아니라고 한 원심을 파기환송하였다. 대법원 법리 방향(과세 가능)으로 적는다. 합병일 2006. 8. 1. -/
def «2010두7208-1» : Facts := { date := 20060801, category := some .securitiesGain, taxKind := some .corporate, domesticAsset := some true, byMerger := some true, ownershipPct := some 32 }

/-- 2012두18356-1 (선고 20141127). 2008. 12. 26. 개정으로 국내 미등록 특허권도 국내 제조·판매 등에 사용되면 국내 사용으로 본다는 후문이 생겼으나, 국제조세조정에 관한 법률 제28조에 따라 한미 조세협약이 우선하고, 협약상 특허권은 등록국에서만 사용될 수 있으므로 사실상 사용 여부를 따질 필요 없이 국내 미등록 특허권 사용대가는 국내원천소득이 아니라고 보았다(경정청구 거부처분 위 -/
def «2012두18356-1» : Facts := { date := 20090306, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, domesticPayer := some true, registeredInKorea := some false, treatyUseBased := some true }

/-- 2013두9670-1 (선고 20141211). 2012두18356과 같은 법리로, 미국에 등록되었으나 국내에는 등록되지 않은 특허권의 사용대가는 한미 조세협약상 국내원천소득이 아니라고 보아 경정청구 거부처분이 위법하다는 원심을 지지하였다. 지급일 2009. 10. 14. -/
def «2013두9670-1» : Facts := { date := 20091014, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, domesticPayer := some true, usedInKorea := some false, registeredInKorea := some false, treatyUseBased := some true }

theorem «97누11065-1_ok» : calibrated «97누11065-1» = lawful := by decide
theorem «97누11065-2_ok» : calibrated «97누11065-2» = unlawful := by decide
theorem «2004두2059-1_ok» : calibrated «2004두2059-1» = unlawful := by decide
theorem «2005두8641-1_ok» : calibrated «2005두8641-1» = unlawful := by decide
theorem «2005두16475-1_ok» : calibrated «2005두16475-1» = unlawful := by decide
theorem «2007두14190-1_ok» : calibrated «2007두14190-1» = lawful := by decide
theorem «2007두6632-1_ok» : calibrated «2007두6632-1» = lawful := by decide
theorem «2007두7574-1_ok» : calibrated «2007두7574-1» = lawful := by decide
theorem «2007두19447-1_ok» : calibrated «2007두19447-1» = lawful := by decide
theorem «2008두9959-1_ok» : calibrated «2008두9959-1» = lawful := by decide
theorem «2010두5950-1_ok» : calibrated «2010두5950-1» = unlawful := by decide
theorem «2010두11948-1_ok» : calibrated «2010두11948-1» = lawful := by decide
theorem «2010두20164-1_ok» : calibrated «2010두20164-1» = lawful := by decide
theorem «2010두26858-1_ok» : calibrated «2010두26858-1» = lawful := by decide
theorem «2010두25466-1_ok» : calibrated «2010두25466-1» = lawful := by decide
theorem «2011두4411-1_ok» : calibrated «2011두4411-1» = undetermined := by decide
theorem «2011두7311-1_ok» : calibrated «2011두7311-1» = lawful := by decide
theorem «2011두7311-2_ok» : calibrated «2011두7311-2» = undetermined := by decide
theorem «2011두12917-1_ok» : calibrated «2011두12917-1» = lawful := by decide
theorem «2011두22747-1_ok» : calibrated «2011두22747-1» = lawful := by decide
theorem «2010두7208-1_ok» : calibrated «2010두7208-1» = lawful := by decide
theorem «2012두18356-1_ok» : calibrated «2012두18356-1» = unlawful := by decide
theorem «2013두9670-1_ok» : calibrated «2013두9670-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «97누11065-1_literal» : literal «97누11065-1» = lawful := by decide
theorem «97누11065-2_literal_fails» : literal «97누11065-2» ≠ unlawful := by decide
theorem «2004두2059-1_literal_fails» : literal «2004두2059-1» ≠ unlawful := by decide
theorem «2005두8641-1_literal» : literal «2005두8641-1» = unlawful := by decide
theorem «2005두16475-1_literal_fails» : literal «2005두16475-1» ≠ unlawful := by decide
theorem «2007두14190-1_literal» : literal «2007두14190-1» = lawful := by decide
theorem «2007두6632-1_literal» : literal «2007두6632-1» = lawful := by decide
theorem «2007두7574-1_literal» : literal «2007두7574-1» = lawful := by decide
theorem «2007두19447-1_literal» : literal «2007두19447-1» = lawful := by decide
theorem «2008두9959-1_literal» : literal «2008두9959-1» = lawful := by decide
theorem «2010두5950-1_literal» : literal «2010두5950-1» = unlawful := by decide
theorem «2010두11948-1_literal_fails» : literal «2010두11948-1» ≠ lawful := by decide
theorem «2010두20164-1_literal» : literal «2010두20164-1» = lawful := by decide
theorem «2010두26858-1_literal» : literal «2010두26858-1» = lawful := by decide
theorem «2010두25466-1_literal_fails» : literal «2010두25466-1» ≠ lawful := by decide
theorem «2011두4411-1_literal_fails» : literal «2011두4411-1» ≠ undetermined := by decide
theorem «2011두7311-1_literal_fails» : literal «2011두7311-1» ≠ lawful := by decide
theorem «2011두7311-2_literal_fails» : literal «2011두7311-2» ≠ undetermined := by decide
theorem «2011두12917-1_literal_fails» : literal «2011두12917-1» ≠ lawful := by decide
theorem «2011두22747-1_literal_fails» : literal «2011두22747-1» ≠ lawful := by decide
theorem «2010두7208-1_literal_fails» : literal «2010두7208-1» ≠ lawful := by decide
theorem «2012두18356-1_literal_fails» : literal «2012두18356-1» ≠ unlawful := by decide
theorem «2013두9670-1_literal» : literal «2013두9670-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("97누11065-1", «97누11065-1», lawful),
  ("97누11065-2", «97누11065-2», unlawful),
  ("2004두2059-1", «2004두2059-1», unlawful),
  ("2005두8641-1", «2005두8641-1», unlawful),
  ("2005두16475-1", «2005두16475-1», unlawful),
  ("2007두14190-1", «2007두14190-1», lawful),
  ("2007두6632-1", «2007두6632-1», lawful),
  ("2007두7574-1", «2007두7574-1», lawful),
  ("2007두19447-1", «2007두19447-1», lawful),
  ("2008두9959-1", «2008두9959-1», lawful),
  ("2010두5950-1", «2010두5950-1», unlawful),
  ("2010두11948-1", «2010두11948-1», lawful),
  ("2010두20164-1", «2010두20164-1», lawful),
  ("2010두26858-1", «2010두26858-1», lawful),
  ("2010두25466-1", «2010두25466-1», lawful),
  ("2011두4411-1", «2011두4411-1», undetermined),
  ("2011두7311-1", «2011두7311-1», lawful),
  ("2011두7311-2", «2011두7311-2», undetermined),
  ("2011두12917-1", «2011두12917-1», lawful),
  ("2011두22747-1", «2011두22747-1», lawful),
  ("2010두7208-1", «2010두7208-1», lawful),
  ("2012두18356-1", «2012두18356-1», unlawful),
  ("2013두9670-1", «2013두9670-1», unlawful)
]

end VJK.CIT.DomesticSource.Calibration
