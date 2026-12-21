import VerifiedJudgeKr.PIT.Rate

/-!
# 양도소득세 세율 구분 보정용 판례 (2000~2014년 선고)

`scripts/pit104/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Rate.Calibration

open Verdict

/-- 2004두1520-2 (선고 20050513). 중소기업 해당사업을 주된 사업으로 영위하는지는 주식의 대금청산일을 기준으로 판정한다. 소외 회사는 양도시기(잔금청산일)인 1998. 6.경 아파트 신축사업(건설업)을 주된 사업으로 하는 중소기업에 해당한다고 본 원심을 지지하여 피고 상고를 기각하였다. 양도일은 연·월(1998. 6.경)만 나온다. -/
def «2004두1520-2» : Facts := { date := some 19981231, applied := some .shareGeneral, asset := some .domesticShare, sme := some true }

/-- 2004두9494-1 (선고 20051028). 원고들은 자기 명의로 소유권이전등기를 할 수 있었는데도 명의를 수탁자에게 둔 채 일부를 분할·매도하는 등 소유권을 행사하였으므로 조세회피목적이 없었다거나 부득이한 사정이 있었다고 볼 수 없어 미등기양도자산에 해당한다는 원심을 지지하였다. 미등기양도자산에는 비과세·감면 규정도 적용되지 않는다고 하였다. -/
def «2004두9494-1» : Facts := { date := some 19940913, applied := some .unregistered, asset := some .realEstate, registered := some false, regFeasible := some true, unavoidable := some false }

/-- 2009두23747-1 (선고 20100513). 구 소득세법 시행령 제167조의2는 양도일이 속하는 사업연도의 직전 사업연도 종료일 현재 중소기업기본법 제2조의 기업을 중소기업으로 정하므로 그 기준만으로 판단하여야 하고, 건물종합 건설업은 상시근로자 400명 이내이면 중소기업이다. 부영이 2000. 12. 31. 현재 387.2명을 고용하여 중소기업에 해당한다는 원심을 지지하여 피고 상고를 기각하였다.  -/
def «2009두23747-1» : Facts := { date := some 20011227, applied := some .shareGeneral, asset := some .domesticShare, sme := some true }

/-- 2010두8423-2 (선고 20100930). 자경의 의미를 농지법 제2조 제5호와 같게 정한 시행령 제168조의8 제2항은 위임범위를 벗어나지 않았다. 비사업용 토지 요건의 증명책임은 과세관청에 있어 원심이 이를 원고에게 지운 것은 잘못이나, 기록상 원고가 법정 기간 동안 상시 종사하거나 농작업의 1/2 이상을 자기 노동력으로 경작하지 않은 사실이 인정되어 결론에 영향이 없다고 보아 원고 상고를 기각 -/
def «2010두8423-2» : Facts := { date := some 20091231, applied := some .nonBusinessLand, asset := some .realEstate, useMet := some false }

/-- 2010두17281-1 (선고 20121025). 비사업용 토지 60% 세율 조항은 과잉금지 원칙이나 실질적 조세법률주의에 위배되지 않고, 시행 후 양도분에 적용하도록 한 부칙도 소급입법이나 신뢰보호 위반이 아니다. 원고들이 2005. 12. 6. 취득한 토지가 2006. 11. 15. 도시지역에 편입되어 편입 전 소유기간이 1년에 못 미치므로 시행령 제168조의8 제5항 제1호(편입일부터 소급하여 1년  -/
def «2010두17281-1» : Facts := { date := some 20071231, applied := some .nonBusinessLand, asset := some .realEstate, useMet := some false, excuse := some false, acqDate := some 20051206 }

/-- 2010두21020-1 (선고 20121115). 건축물 멸실·철거 후 2년간 비사업용 토지로 보지 않는 규정의 취지, 상속 전후를 달리 취급할 합리적 이유가 없는 점, 상속에는 투기 목적이 없고 상속인이 권리의무를 포괄승계하는 점에 비추어, 피상속인이 건축물을 철거하여 적용 사유가 생긴 뒤 상속인이 양도한 경우에도 위 규정을 적용한다는 원심을 지지하여 피고 상고를 기각하였다. 과세관청은 비사업용 토지의  -/
def «2010두21020-1» : Facts := { date := some 20071231, applied := some .nonBusinessLand, asset := some .realEstate, useMet := some false, excuse := some true, excuseDecedent := some true }

/-- 2010두12033-1 (선고 20121213). 양도되는 자산은 완공된 신축주택이므로 세율의 기준이 되는 보유기간은 신축주택의 취득일부터 양도일까지이고, 환지처분·원조합원에 관한 특례 규정은 승계조합원에게 유추적용되지 않는다. 원고가 신축아파트 취득일부터 1년 이내에 양도하였으므로 수분양권 양수일부터 보유기간을 계산해 달라는 경정청구를 거부한 처분이 적법하다는 원심을 지지하였다. 취득일·양도일의 날짜는  -/
def «2010두12033-1» : Facts := { date := some 20061231, applied := some .shortTerm, asset := some .realEstate, holdClass := some .under1y, appliedHold := some .under1y, housing := some true }

/-- 2012두17520-1 (선고 20130214). 구 중소기업기본법 제2조 제3항 본문의 3년 유예기간 중인 기업은 이미 중소기업에 해당하지 않게 된 기업이어서 다른 중소기업을 합병하더라도 단서의 요건을 충족할 수 없고 유예기간을 실효시키는 규정도 없으므로, 네오위즈는 여전히 유예기간이 적용되어 양도주식은 중소기업의 주식에 해당하고 10% 세율이 적용되어야 한다는 원심을 지지하여 피고들 상고를 기각하였다. -/
def «2012두17520-1» : Facts := { date := some 20071231, applied := some .shareGeneral, asset := some .domesticShare, sme := some true }

/-- 2011두18557-1 (선고 20130628). 주식이 해외 예탁기관 명의로 예탁된 뒤에는 예탁기관이 공유지분을 가지고, 주식예탁증서는 예탁기관이 발행하여 해외 인수단이 최초로 취득한 별개의 유가증권이므로, 원고들은 국외자산인 주식예탁증서가 아니라 그 기초가 된 국내 주식을 예탁기관에 양도한 것이다. 국외자산 양도를 전제로 제118조의5의 20% 세율을 적용한 처분은 위법하다고 보아 피고들 상고를 기각하 -/
def «2011두18557-1» : Facts := { date := some 20060705, applied := some .foreignAsset, asset := some .domesticShare, appliedRate := some 20 }

/-- 2013두1812-1 (선고 20130725). 소매 판매인과 소비자의 거래를 중개하는 영업을 주로 하는 소외 1 회사의 업종은 한국표준산업분류 적용원칙상 전자상거래업의 상위분류인 통신판매업에 해당하고, 직전 사업연도 종료일 당시 상시근로자가 200명 미만(2006년 132명)이어서 중소기업이다. 중소기업 주식이 아니라는 전제에서 더 높은 세율을 적용한 처분은 위법하다는 원심을 지지하여 피고 상고를 기각 -/
def «2013두1812-1» : Facts := { date := some 20070709, applied := some .shareGeneral, asset := some .domesticShare, sme := some true }

/-- 2013두10519-1 (선고 20131011). 매수인 지위를 양도하고 계약에서 탈퇴하면 부동산을 취득할 수 있는 권리의 양도여서 등기 자체가 원칙적으로 불가능하므로 미등기 중과세율을 적용할 수 없으나, 원고는 제1 매매계약상 매수인 지위를 유지한 채 다시 매매계약을 체결하였으므로 부동산의 양도이고, 최종 매수인에게서 받은 잔금으로 매도인에게 잔금을 완납하여 취득 등기가 가능하였는데도 등기 없이 바로 이 -/
def «2013두10519-1» : Facts := { date := some 20020802, applied := some .unregistered, asset := some .realEstate, registered := some false, regFeasible := some true }

/-- 2010두18543-1 (선고 20131024). 법령에 따라 사용이 금지 또는 제한된 토지란 용도에 따른 통상적 제한을 넘어 특별히 사용이 제한된 토지이고 본래 용도에 따른 사용 제한 여부를 원칙적 기준으로 한다. 원고들은 증여받은 농지 소재지에 거주하거나 경작하지 않았고, 건축제한조치가 있었어도 농지로서의 사용은 제한되지 않았으므로 위 규정에 해당하지 않는다는 원심을 지지하였다. 양도는 2006. 10 -/
def «2010두18543-1» : Facts := { date := some 20061019, applied := some .nonBusinessLand, asset := some .realEstate, useMet := some false, excuse := some false, excuseDecedent := some false, acqDate := some 19990614 }

/-- 2011두14425-1 (선고 20131031). 개발행위허가신청이 불허된 날부터 불허가처분 취소일까지의 기간만 사용이 제한된 기간이고 나머지 소유기간은 사실상 장애가 있었던 것에 불과하여 비사업용 토지에서 제외되는 기간 기준을 충족하지 못한다는 원심을 지지하였다. 인근 토지에 개발행위가 허가된 점에 비추어 건축허가 등이 일률적으로 통제되었다고 볼 수 없다. 원고는 1997. 3. 29. 상속으로 취득하였 -/
def «2011두14425-1» : Facts := { date := some 20071217, applied := some .nonBusinessLand, asset := some .realEstate, useMet := some false, excuse := some false, acqDate := some 19970329 }

/-- 2011두7557-1 (선고 20131212). 대금 미청산 상태에서 매수인 지위를 양도하고 탈퇴하면 원칙적으로 미등기 중과세율을 적용할 수 없으나, 원고는 계약금·중도금과 잔금 상당 부분을 내어 잔금 일부(74,464,500원)만 내면 바로 취득 등기를 할 수 있었는데도 중과 회피 의도로 미지급한 채 양도하였으므로 미등기양도자산의 양도에 해당한다. 조세회피·전매이득 목적이 없었다거나 책임 추궁이 가혹한 -/
def «2011두7557-1» : Facts := { date := some 20060428, applied := some .unregistered, asset := some .acquireRight, registered := some false, regFeasible := some true, unavoidable := some false, appliedRate := some 70 }

/-- 2011두5056-1 (선고 20140213). 계약명의신탁에서 상대방(재건축조합)이 명의신탁 약정을 알았다는 점에 대한 피고의 증명이 없는 한 명의수탁자가 완전한 소유권을 취득하므로 처가 신규아파트 1/4 지분을 소유한다고 볼 수 없다. 그 지분을 포함하여 3주택으로 보고 60% 세율을 적용한 처분을 적법하다고 한 원심을 파기환송하였다(대법원 법리 방향은 처분 위법). 과세관청은 양도 주택, 보유 아파 -/
def «2011두5056-1» : Facts := { date := some 20091231, applied := some .multiHouse, asset := some .realEstate, appliedRate := some 60, threshold := some 3, houses := some 2 }

/-- 2010두27806-1 (선고 20140227). 장기임대주택을 빼고도 2주택이 되었더라도, 주거 이전을 위한 대체주택 취득으로 투기목적이 없고 종전주택 양도까지의 기간이 사회통념상 일시적이라고 인정되는 특별한 사정이 있으면 3주택 중과를 할 수 없다. 원심은 대체주택 취득 경위와 두 주택의 실제 용도를 심리하지 않은 채 중과 대상이라고 판단하였으므로 파기환송하였다. 장기임대주택의 수는 판결문에 숫자로 나 -/
def «2010두27806-1» : Facts := { date := some 20071220, applied := some .multiHouse, asset := some .realEstate, transferredSpecial := some false, threshold := some 3, generalHouses := some 2 }

/-- 2009두10840-1 (선고 20140904). 3주택 중과는 투기 목적 주택 소유를 억제하려는 규정인데 혼인으로 3주택이 된 것은 투기 목적이라 보기 어렵고, 혼인으로 일시적으로 3주택자가 된 경우까지 중과하는 것은 혼인의 자유를 지나치게 침해하여 헌법합치적 해석상 허용되기 어렵다. 2012. 2. 2. 개정 시행령이 혼인일부터 5년 이내 양도 시 배우자 주택 수를 차감하도록 한 점도 들었다. 중과세율 -/
def «2009두10840-1» : Facts := { date := some 20051213, applied := some .multiHouse, asset := some .realEstate, appliedRate := some 60, threshold := some 3, houses := some 3, spouseHouses := some 1, acqDate := some 20010804, marriageDate := some 20050204 }

/-- 2012두15371-1 (선고 20141030). 이 사건 토지가 시행령 제168조의14 제3항 제2호의 임야나 도시공원 안의 임야에 해당하지 않고, 법령에 따라 사용이 금지·제한된 토지나 재정경제부령이 정하는 부득이한 사유에 해당하는 토지도 아니어서 비사업용 토지라는 원심 판단을 지지하였다(상고이유 제1~3점 배척). 판결 전체는 아래 쟁점 2 때문에 파기환송되었다. -/
def «2012두15371-1» : Facts := { date := some 20071231, applied := some .nonBusinessLand, asset := some .realEstate, useMet := some false, excuse := some false }

/-- 2012두15371-2 (선고 20141030). 제104조 제1항 후문은 하나의 자산이 둘 이상의 세율에 해당하는 경우에 관한 것일 뿐이므로, 한 필지가 사업용 부분과 비사업용 부분으로 구분되면 각각을 하나의 자산으로 보아 각기 다른 세율을 적용하여야 한다. 원심은 배수로·등산로 부분이 재산세가 비과세되는 재산인지 판단하지 않고 후문을 들어 전체에 중과세율을 적용하였으므로 심리미진으로 파기환송하였다. -/
def «2012두15371-2» : Facts := { date := some 20071231, applied := some .nonBusinessLand, asset := some .realEstate, otherPartNonBiz := some true }

theorem «2004두1520-2_ok» : calibrated «2004두1520-2» = unlawful := by decide
theorem «2004두9494-1_ok» : calibrated «2004두9494-1» = lawful := by decide
theorem «2009두23747-1_ok» : calibrated «2009두23747-1» = unlawful := by decide
theorem «2010두8423-2_ok» : calibrated «2010두8423-2» = lawful := by decide
theorem «2010두17281-1_ok» : calibrated «2010두17281-1» = lawful := by decide
theorem «2010두21020-1_ok» : calibrated «2010두21020-1» = unlawful := by decide
theorem «2010두12033-1_ok» : calibrated «2010두12033-1» = lawful := by decide
theorem «2012두17520-1_ok» : calibrated «2012두17520-1» = unlawful := by decide
theorem «2011두18557-1_ok» : calibrated «2011두18557-1» = unlawful := by decide
theorem «2013두1812-1_ok» : calibrated «2013두1812-1» = unlawful := by decide
theorem «2013두10519-1_ok» : calibrated «2013두10519-1» = lawful := by decide
theorem «2010두18543-1_ok» : calibrated «2010두18543-1» = lawful := by decide
theorem «2011두14425-1_ok» : calibrated «2011두14425-1» = lawful := by decide
theorem «2011두7557-1_ok» : calibrated «2011두7557-1» = lawful := by decide
theorem «2011두5056-1_ok» : calibrated «2011두5056-1» = unlawful := by decide
theorem «2010두27806-1_ok» : calibrated «2010두27806-1» = undetermined := by decide
theorem «2009두10840-1_ok» : calibrated «2009두10840-1» = unlawful := by decide
theorem «2012두15371-1_ok» : calibrated «2012두15371-1» = lawful := by decide
theorem «2012두15371-2_ok» : calibrated «2012두15371-2» = undetermined := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2004두1520-2_literal» : literal «2004두1520-2» = unlawful := by decide
theorem «2004두9494-1_literal» : literal «2004두9494-1» = lawful := by decide
theorem «2009두23747-1_literal» : literal «2009두23747-1» = unlawful := by decide
theorem «2010두8423-2_literal» : literal «2010두8423-2» = lawful := by decide
theorem «2010두17281-1_literal» : literal «2010두17281-1» = lawful := by decide
theorem «2010두21020-1_literal_fails» : literal «2010두21020-1» ≠ unlawful := by decide
theorem «2010두12033-1_literal» : literal «2010두12033-1» = lawful := by decide
theorem «2012두17520-1_literal» : literal «2012두17520-1» = unlawful := by decide
theorem «2011두18557-1_literal» : literal «2011두18557-1» = unlawful := by decide
theorem «2013두1812-1_literal» : literal «2013두1812-1» = unlawful := by decide
theorem «2013두10519-1_literal» : literal «2013두10519-1» = lawful := by decide
theorem «2010두18543-1_literal» : literal «2010두18543-1» = lawful := by decide
theorem «2011두14425-1_literal» : literal «2011두14425-1» = lawful := by decide
theorem «2011두7557-1_literal» : literal «2011두7557-1» = lawful := by decide
theorem «2011두5056-1_literal» : literal «2011두5056-1» = unlawful := by decide
theorem «2010두27806-1_literal_fails» : literal «2010두27806-1» ≠ undetermined := by decide
theorem «2009두10840-1_literal_fails» : literal «2009두10840-1» ≠ unlawful := by decide
theorem «2012두15371-1_literal» : literal «2012두15371-1» = lawful := by decide
theorem «2012두15371-2_literal_fails» : literal «2012두15371-2» ≠ undetermined := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2004두1520-2", «2004두1520-2», unlawful),
  ("2004두9494-1", «2004두9494-1», lawful),
  ("2009두23747-1", «2009두23747-1», unlawful),
  ("2010두8423-2", «2010두8423-2», lawful),
  ("2010두17281-1", «2010두17281-1», lawful),
  ("2010두21020-1", «2010두21020-1», unlawful),
  ("2010두12033-1", «2010두12033-1», lawful),
  ("2012두17520-1", «2012두17520-1», unlawful),
  ("2011두18557-1", «2011두18557-1», unlawful),
  ("2013두1812-1", «2013두1812-1», unlawful),
  ("2013두10519-1", «2013두10519-1», lawful),
  ("2010두18543-1", «2010두18543-1», lawful),
  ("2011두14425-1", «2011두14425-1», lawful),
  ("2011두7557-1", «2011두7557-1», lawful),
  ("2011두5056-1", «2011두5056-1», unlawful),
  ("2010두27806-1", «2010두27806-1», undetermined),
  ("2009두10840-1", «2009두10840-1», unlawful),
  ("2012두15371-1", «2012두15371-1», lawful),
  ("2012두15371-2", «2012두15371-2», undetermined)
]

end VJK.PIT.Rate.Calibration
