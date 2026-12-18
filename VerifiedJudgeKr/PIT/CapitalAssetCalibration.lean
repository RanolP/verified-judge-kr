import VerifiedJudgeKr.PIT.CapitalAsset

/-!
# 양도소득 과세대상 자산 보정용 판례 (2000~2014년 선고)

`scripts/pit94/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.CapitalAsset.Calibration

open Verdict

/-- 98두20018-3 (선고 20000121). 건물 부속설비는 건물의 일부이고, 건설가계정은 사회관념상 건물에 이르지 못한 신축 중 건물로서 토지의 일부를 이루므로 모두 양도소득세 과세대상 자산(토지·건물) 가액에 포함된다고 본 원심을 지지하였다. -/
def «98두20018-3» : Facts := { date := 19930917, asset := some .landBuilding }

/-- 98두205-1 (선고 20000929). 이축권은 개발제한구역 내 건축금지를 해제하여 건축허가를 받을 수 있는 권리일 뿐 부동산 자체의 취득을 목적으로 하는 권리가 아니어서 구 시행령 제44조 제4항 제2호의 '부동산을 취득할 수 있는 권리'에 해당하지 않는다. 신축건물 공부상 명의변경 약정도 양수인이 원시취득한 건물의 명의를 넘겨받는 것에 불과하다. 이를 과세대상으로 본 원심을 파기환송하였다. -/
def «98두205-1» : Facts := { date := 20000929, asset := some .other }

/-- 2006두10177-1 (선고 20070330). 주식 등 합계액의 3% 이상을 소유하게 된 때 그 취득일 이후의 주주를 대주주에 포함하는 시행령 규정은 구 소득세법 제94조, 제96조에 위반되지 않고 명확성 원칙 위반이나 과세대상의 부당한 확장도 아니라는 원심을 지지하였다. 협회중개시장 등록 후 양도한 주식도 10% 세율이 적용되며 납세고지서도 적법하다고 보았다. -/
def «2006두10177-1» : Facts := { date := 20070330, asset := some .listedShare, major := some true }

/-- 2005두5369-1 (선고 20070615). 재건축조합원의 입주자로 선정된 지위는 사업계획승인 시 취득되므로, 아파트가 철거되지 않고 주거용으로 쓰이고 있었더라도 그 양도는 '부동산을 취득할 수 있는 권리'의 양도에 해당하고 실지거래가액으로 양도차익을 산정해야 한다는 원심을 지지하였다. -/
def «2005두5369-1» : Facts := { date := 20070615, asset := some .realRight }

/-- 2006두18041-1 (선고 20071129). 시행령 제157조 제5항 제2호의 '대주주 등'은 제4항과 같이 직전 사업연도 종료일 현재 지분 3% 이상 또는 시가총액 100억 원 이상 소유 주주를 의미하고, 이 기준을 상장·비상장 주식에 동일하게 적용하는 것은 조세법률주의에 반하지 않는다고 하여, 위 조항이 무효라는 원고 주장을 배척한 원심을 지지하였다. 원고가 대주주 등에 해당한다는 점은 다투어지지 -/
def «2006두18041-1» : Facts := { date := 20071129, asset := some .listedShare, major := some true }

/-- 2007두4490-1 (선고 20080508). 신주인수권은 주주권을 표창하는 주식과 동일하다고 보기 어렵고, 소득세법은 열거주의를 택하므로 상장주식 과세조항의 '주식 등'에 신주인수권이 포함되지 않는다는 원심을 지지하여 피고 상고를 기각하였다. 비상장주식 조항은 신주인수권을 명시하나 상장주식 조항은 그렇지 않았다. -/
def «2007두4490-1» : Facts := { date := 20080508, asset := some .other }

/-- 2007두11092-1 (선고 20100429). 협회중개시장을 통해 양도한 코스닥 주식에 대해 대주주 해당 여부가 쟁점이었다. 대차주식은 기준일(1999. 12. 31.) 현재 차주에게 소유권이 이전되어 원고 소유 주식에 포함할 수 없음에도, 실질적 소유권이 원고에게 있다며 이를 포함해 대주주로 본 원심을 파기환송하였다. 대법원 법리에 따르면 원고는 대주주 요건을 충족하지 않는 방향이다. -/
def «2007두11092-1» : Facts := { date := 20001231, asset := some .listedShare, major := some false, offMarket := some false }

/-- 2010두11948-3 (선고 20120426). 법인세 부과처분 사안으로, 구 법인세법 제93조 제7호는 소득세법 제94조 제1항 제4호 (다)목을 인용하면서 범위를 독자적으로 시행령에 위임한 것이므로, 자산비율요건(부동산 등 50% 이상)만 규정한 시행령 조항은 유효하고 원고 2의 양도소득은 이에 해당한다고 보았다. 자산유동화회사가 부동산을 보유한 점에서 자산비율요건 충족이 전제되었다. -/
def «2010두11948-3» : Facts := { date := 20040909, asset := some .otherAsset, requirements := some true }

/-- 2010두20164-1 (선고 20121011). 법인세·주민세 부과처분 사안이다. 위 시행령 조항을 위임근거 없는 과세대상 확장으로 무효라 보고 처분을 취소한 원심을 파기환송하였다. 대법원은 위 조항이 유효하여 그 요건(자산비율 50% 이상)에 해당하는 주식등의 양도소득은 과세대상이라는 방향으로 판단하였다. 요건 충족 자체는 다투어지지 않은 전제이다. -/
def «2010두20164-1» : Facts := { date := 20121011, asset := some .otherAsset, requirements := some true }

/-- 2010두26858-1 (선고 20121011). 주민세 부과처분 사안이다. 위 시행령 조항을 무효로 보아 처분을 위법하다고 한 원심을 파기환송하였다. 대법원은 위 조항이 구 법인세법 제93조 제7호에 근거한 유효한 규정으로서 그 요건에 해당하는 주식등 양도소득은 과세대상이라는 방향으로 판단하였다. 요건 충족 자체는 다투어지지 않은 전제이다. -/
def «2010두26858-1» : Facts := { date := 20121011, asset := some .otherAsset, requirements := some true }

/-- 2012두7400-1 (선고 20130215). 양도소득세는 원칙적으로 과세기간 말 시행 법령이 적용되나 부칙에 따라 2005. 8. 5. 전 양도 주식에는 개정전 시행령의 3% 기준이 적용되므로, 이를 기준으로 원고를 대주주로 본 원심 조치에 위법이 없다고 하였다. -/
def «2012두7400-1» : Facts := { date := 20130215, asset := some .listedShare, major := some true }

/-- 2012두7400-2 (선고 20130215). 2005. 8. 5. 이후 양도한 코스닥등록법인 주식은 개정후 시행령의 5% 기준으로 대주주 여부를 판단해야 하는데 3% 기준을 적용한 원심을 파기환송하였다. 5% 기준 충족 여부는 환송 후 심리할 사항이다. -/
def «2012두7400-2» : Facts := { date := 20130215, asset := some .listedShare }

/-- 2012두7400-3 (선고 20130215). 당해 사업연도 중 3% 이상을 보유하여 대주주가 되었다면 그 후 보유율이 3% 미만이 되어도 그 사업연도 말까지 양도한 주식 전부는 대주주로서 양도한 것으로 과세대상이라는 원심을 지지하였다. -/
def «2012두7400-3» : Facts := { date := 20130215, asset := some .listedShare, major := some true }

/-- 2011두18557-1 (선고 20130628). 주식이 해외 예탁기관 명의로 예탁된 후에는 예탁기관이 공유지분을 가지고, 주식예탁증서는 예탁기관이 발행하여 해외 인수단이 최초 취득한 별개 유가증권이므로, 원고들은 국외자산인 주식예탁증서가 아니라 국내 비상장주식을 예탁기관에 양도한 것이다. 국외자산 양도를 전제로 20% 세율을 적용한 처분은 위법하다고 하여 피고 상고를 기각하였다. 원심 이유(주식예탁증서가 -/
def «2011두18557-1» : Facts := { date := 20060705, asset := some .unlistedShare }

/-- 2013두10519-1 (선고 20131011). 원고는 제1 매매계약상 매수인 지위를 그대로 유지하면서 토지를 전매하였으므로 이는 부동산을 취득할 수 있는 권리의 양도가 아니라 부동산(토지)의 양도이고, 잔금 완납으로 등기가 가능했음에도 곧바로 최종 매수인에게 등기를 넘겼으므로 미등기 양도자산 중과세율(60%)을 적용해야 한다. 권리 양도로 보아 중과세율 부분을 취소한 원심을 파기환송하였다. -/
def «2013두10519-1» : Facts := { date := 20020802, asset := some .landBuilding }

theorem «98두20018-3_ok» : calibrated «98두20018-3» = lawful := by decide
theorem «98두205-1_ok» : calibrated «98두205-1» = unlawful := by decide
theorem «2006두10177-1_ok» : calibrated «2006두10177-1» = lawful := by decide
theorem «2005두5369-1_ok» : calibrated «2005두5369-1» = lawful := by decide
theorem «2006두18041-1_ok» : calibrated «2006두18041-1» = lawful := by decide
theorem «2007두4490-1_ok» : calibrated «2007두4490-1» = unlawful := by decide
theorem «2007두11092-1_ok» : calibrated «2007두11092-1» = unlawful := by decide
theorem «2010두11948-3_ok» : calibrated «2010두11948-3» = lawful := by decide
theorem «2010두20164-1_ok» : calibrated «2010두20164-1» = lawful := by decide
theorem «2010두26858-1_ok» : calibrated «2010두26858-1» = lawful := by decide
theorem «2012두7400-1_ok» : calibrated «2012두7400-1» = lawful := by decide
theorem «2012두7400-2_ok» : calibrated «2012두7400-2» = undetermined := by decide
theorem «2012두7400-3_ok» : calibrated «2012두7400-3» = lawful := by decide
theorem «2011두18557-1_fail» : calibrated «2011두18557-1» ≠ unlawful := by decide
theorem «2013두10519-1_ok» : calibrated «2013두10519-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두20018-3_literal» : literal «98두20018-3» = lawful := by decide
theorem «98두205-1_literal» : literal «98두205-1» = unlawful := by decide
theorem «2006두10177-1_literal» : literal «2006두10177-1» = lawful := by decide
theorem «2005두5369-1_literal» : literal «2005두5369-1» = lawful := by decide
theorem «2006두18041-1_literal» : literal «2006두18041-1» = lawful := by decide
theorem «2007두4490-1_literal» : literal «2007두4490-1» = unlawful := by decide
theorem «2007두11092-1_literal» : literal «2007두11092-1» = unlawful := by decide
theorem «2010두11948-3_literal» : literal «2010두11948-3» = lawful := by decide
theorem «2010두20164-1_literal» : literal «2010두20164-1» = lawful := by decide
theorem «2010두26858-1_literal» : literal «2010두26858-1» = lawful := by decide
theorem «2012두7400-1_literal» : literal «2012두7400-1» = lawful := by decide
theorem «2012두7400-2_literal_fails» : literal «2012두7400-2» ≠ undetermined := by decide
theorem «2012두7400-3_literal» : literal «2012두7400-3» = lawful := by decide
theorem «2011두18557-1_literal_fails» : literal «2011두18557-1» ≠ unlawful := by decide
theorem «2013두10519-1_literal» : literal «2013두10519-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두20018-3", «98두20018-3», lawful),
  ("98두205-1", «98두205-1», unlawful),
  ("2006두10177-1", «2006두10177-1», lawful),
  ("2005두5369-1", «2005두5369-1», lawful),
  ("2006두18041-1", «2006두18041-1», lawful),
  ("2007두4490-1", «2007두4490-1», unlawful),
  ("2007두11092-1", «2007두11092-1», unlawful),
  ("2010두11948-3", «2010두11948-3», lawful),
  ("2010두20164-1", «2010두20164-1», lawful),
  ("2010두26858-1", «2010두26858-1», lawful),
  ("2012두7400-1", «2012두7400-1», lawful),
  ("2012두7400-2", «2012두7400-2», undetermined),
  ("2012두7400-3", «2012두7400-3», lawful),
  ("2011두18557-1", «2011두18557-1», unlawful),
  ("2013두10519-1", «2013두10519-1», lawful)
]

end VJK.PIT.CapitalAsset.Calibration
