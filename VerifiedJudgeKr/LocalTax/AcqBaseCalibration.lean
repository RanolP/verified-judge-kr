import VerifiedJudgeKr.LocalTax.AcqBase

/-!
# 취득세 과세표준 보정용 판례 (2000~2014년 선고)

`scripts/acq10/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.AcqBase.Calibration

open Verdict

/-- 98두19193-1 (선고 20001013). 합병으로 인한 취득은 무상취득으로 보아야 하므로 법인장부에 기재된 토지 가격을 사실상의 취득가격으로 보아 과세표준으로 삼을 수 없고, 시가표준액에 의하여야 한다는 원심을 지지하여 피고의 상고를 기각하였다. 처분이 장부가격을 썼다는 점은 판시사항과 피고의 상고이유에서 드러난다. -/
def «98두19193-1» : Facts := { date := 19970930, kind := .method, acqType := some .gratuitous, corp := some true, basis := some .actual, proof := some .corpBooks }

/-- 99두9919-1 (선고 20010727). 골프장 조성공사가 준공되어 체육용지로 지목변경되는 때가 간주취득 시기이므로 토목공사비는 물론 잔디 파종·식재, 임목 이식비용 등 골프장 조성에 들인 비용은 모두 지목변경으로 인한 가액증가에 소요된 비용으로 과세표준에 포함된다. 입목에 명인방법을 취한 것으로 볼 수 없어 토지와 별개의 물건이라는 원고 주장을 배척한 원심을 지지하였다. -/
def «99두9919-1» : Facts := { date := 19941231, kind := .scope, acqType := some .deemedChange, corp := some true, item := some .landscape, relation := some .object, beforeAcq := some true, included := some true }

/-- 99두9919-2 (선고 20010727). 도로 및 주차장 조성비용, 체육시설금, 개업비용 일부는 골프장 조성에 들인 비용으로 간주취득에 따른 중과대상이고, 카펫 등 비품은 골프장용 건축물에 부합된 것으로 중과대상이라는 원심을 지지하였다. -/
def «99두9919-2» : Facts := { date := 19941231, kind := .scope, acqType := some .deemedChange, corp := some true, item := some .other, relation := some .object, included := some true }

/-- 2001두5316-1 (선고 20011109). 취득일(등기일)에 당해 연도 개별공시지가가 고시되지 않았던 이상 납부기한 안에(1999. 6. 30.) 더 낮은 당해 연도 가격이 고시되었더라도 직전 연도(1998년) 개별공시지가를 적용한 처분은 적법하다. 지방세법은 시가주의를 취하지 않으므로 감정평가액을 과세표준의 기준으로 삼을 수 없고, 무단점유로 사용수익이 제한되어도 과세표준을 감경할 수 없다는 원심 -/
def «2001두5316-1» : Facts := { date := 20011109, kind := .method, basis := some .standard, proof := some .noProof, noticedAtAcq := some false, priceYear := some .prior }

/-- 2000두7018-1 (선고 20020517). 법인장부로 공사비가 구분되어 부지매립공사비를 알 수 있으면 그 부지매립공사비가 사실상의 취득가격이다. 호안제방·연료하역부두가 매립지의 조성·유실방지에 필요불가결하거나 편익에 제공되더라도 그 부지가 준공과 동시에 국가에 귀속되는 이상 총 공사비를 면적 비율로 안분한 금액을 취득가격으로 볼 수 없다는 원심을 지지하여 피고의 상고를 기각하였다. -/
def «2000두7018-1» : Facts := { date := 20001231, kind := .scope, acqType := some .original, corp := some true, item := some .other, relation := some .otherObject, included := some true }

/-- 2000두6404-1 (선고 20020614). 호텔 주변의 조경은 건축물의 부대설비가 아니라 토지의 구성부분이 되는 데 불과하고, 조형물은 호텔 외부 토지에 설치되어 거래상 독립한 권리의 객체성을 유지하며, 모두 과세대상인 건물·구축물·특수한 부대설비가 아니므로 이를 건축물 과세표준에 포함한 처분은 위법하다는 원심을 지지하였다. -/
def «2000두6404-1» : Facts := { date := 19941231, kind := .scope, acqType := some .original, corp := some true, item := some .landscape, relation := some .otherObject, included := some true }

/-- 2001두5521-1 (선고 20020726). 시행령 제82조의2 제1항 제1호가 판결문을 확정판결문으로 한정하고 화해 등에 의한 것을 제외하므로 재판상 화해의 경우에는 법 제111조 제5항 제3호가 적용되지 않는다. 화해로 취득가액이 밝혀졌으니 그 가액을 과세표준으로 삼아야 한다는 원고 주장을 배척한 원심을 지지하였다. 취득은 2000. 5.경이다. -/
def «2001두5521-1» : Facts := { date := 20020726, kind := .method, basis := some .nonActual, proof := some .settlement }

/-- 2002두240-1 (선고 20030926). 사실상의 취득가액이 없는 무상취득은 시가표준액으로 과세표준을 산정하여야 하고 법인장부에 기재된 가격을 과세표준으로 삼을 수 없다. 감면신청서에 기재한 가액(장부가액)은 신고가액이 될 수 없으므로 처분 중 시가표준액에 의한 세액을 초과하는 부분은 위법하다는 원심을 지지하였다. -/
def «2002두240-1» : Facts := { date := 20000202, kind := .method, acqType := some .gratuitous, corp := some true, basis := some .actual, proof := some .corpBooks }

/-- 2005두11128-1 (선고 20060706). 제111조 제5항에 열거된 사유는 사실상의 취득가격에 의할 수 있는 제한적·한정적 요건이므로 그 요건에 해당하지 않는 이상 과세관청이 계약서 등으로 사실상의 취득가격을 입증하여 과세할 수 없다. 신고가액이 시가표준액에 미달하지 않고 제5항 각 호에도 해당하지 않는데 승계 채무 합계액을 과세표준으로 한 처분은 위법하다고 보아 처분을 적법하다고 한 원심을 파기 -/
def «2005두11128-1» : Facts := { date := 20050104, kind := .method, acqType := some .gratuitous, corp := some false, basis := some .actual, proof := some .otherEvidence, reported := some 1089962175, standard := some 1089962175, actual := some 1312779000 }

/-- 2007두11399-1 (선고 20080314). 과점주주는 과점주주가 된 때에 법인의 자산을 취득한 것으로 의제되고 과세표준은 취득의제 당시 법인의 자산총액을 기준으로 하며, 결산서 기타 장부에 의할 때에는 취득의제 당시의 장부가액을 기준으로 한다. 감가상각비가 반영되지 않은 재무제표상 취득가액으로 차량의 과세표준을 산정한 처분이 적법하다는 원심을 지지하였다. -/
def «2007두11399-1» : Facts := { date := 20050104, kind := .method, acqType := some .deemedShareholder, basis := some .corpBookTotal }

/-- 2009두5343-1 (선고 20090910). 취득가격에는 물건 자체의 가격은 물론 실제로 그 물건 자체의 가격으로 지급되었다고 볼 수 있거나 그에 준하는 취득절차비용도 간접비용으로 포함된다. 진입도로 공사비 등은 송전철탑 설치공사의 특성상 반드시 설치하거나 지출해야 하는 비용으로 송전철탑 취득에 필요불가결한 준비행위·수반행위에 소요된 것이어서 취득비용에 포함된다는 원심을 지지하였다. -/
def «2009두5343-1» : Facts := { date := 20061231, kind := .scope, acqType := some .original, corp := some true, item := some .other, relation := some .necessary, included := some true }

/-- 2007두17373-1 (선고 20100211). 건물 신축의 과세표준은 건축공사비와 부대비용의 합계액이고 도급계약에 의한 경우 도급계약상 공사대금이 원칙이다. 원고가 지급한 공사대금 전액이 아파트 취득에 소요된 비용이고 시공사가 내부적으로 충당금을 설정한 것은 공사대금 지급액에 영향이 없으므로 충당금 상당액도 취득가격에 포함된다는 원심을 지지하였다. -/
def «2007두17373-1» : Facts := { date := 20051231, kind := .scope, acqType := some .original, corp := some true, item := some .other, relation := some .object, beforeAcq := some true, included := some true }

/-- 2007두15643-3 (선고 20100325). 취득의 대상이 아닌 물건이나 권리에 관한 것이어서 당해 물건 자체의 가격이라고 볼 수 없는 것은 취득시기 이전에 지급원인이 발생·확정된 것이라도 취득가격에 포함되지 않는다. 임시시설물 설치비용은 건물 자체를 취득하기 위하여 지급한 비용으로 볼 수 없어 취득가격에 포함되지 않는다는 원심을 지지하여 피고의 상고를 기각하였다. 신고납부(처분으로 간주)에 그 비용 -/
def «2007두15643-3» : Facts := { date := 20091231, kind := .scope, acqType := some .original, corp := some true, item := some .other, relation := some .otherObject, beforeAcq := some true, included := some true }

/-- 2009두12150-1 (선고 20101223). 주택분양보증은 사업주체의 신축건물 취득을 보증하는 제도가 아니라 수분양자에 대한 분양계약 이행을 보증하는 제도이고, 보증을 받지 못해도 건물을 취득할 수 없는 것이 아니며, 수수료는 본질상 분양을 위한 비용으로 기업회계상 판매비와 관리비로 처리된다. 건축물 자체의 가격이나 그에 준하는 취득절차비용 등 간접비용이 아니므로 이를 취득가격에 산입한 처분은 위법하 -/
def «2009두12150-1» : Facts := { date := 20051231, kind := .scope, acqType := some .original, corp := some true, item := some .advertisingSales, relation := some .sale, beforeAcq := some true, included := some true }

/-- 2009두22034-1 (선고 20110113). 대리사무보수와 신탁보수는 토지·건축물을 신탁받아 보전·관리하고 분양수입금 등 사업자금을 관리·집행하며 분양현황을 관리하는 업무의 대가이므로 건축에 관한 비용이라기보다 분양에 관한 비용이어서 취득가격에 포함되지 않는다는 원심 판단 부분을 수긍하였다. -/
def «2009두22034-1» : Facts := { date := 20081231, kind := .scope, acqType := some .original, corp := some true, item := some .other, relation := some .sale, included := some true }

/-- 2009두22034-2 (선고 20110113). 용역이 건축물 신축에 필요한 인·허가나 신축 자금 대출에 관한 자문이거나 신축 여부를 결정하기 위한 사업성 검토 등을 포함한다면 신축에 필요불가결한 준비행위로서 취득 전에 이루어진 직·간접 부대비용에 해당할 여지가 있다. 용역의 구체적 내용을 심리하지 않고 전부 취득가격에 포함될 수 없다고 한 원심을 파기환송하였다. -/
def «2009두22034-2» : Facts := { date := 20081231, kind := .scope, acqType := some .original, corp := some true, item := some .other, relation := some .unclear, included := some true }

/-- 2008두17783-1 (선고 20110610). 부동산거래신고법의 검증은 신고가액이 적정한지만 판정하는 절차이지 신고가액과 다른 실제 거래가격을 밝혀내는 절차가 아니므로, 제5항 제5호는 검증체계에 의하여 적정하다고 판정된 신고가액을 사실상의 취득가격으로 본다는 뜻이다. 실제 거래가격 6억 3천만 원은 신고되거나 검증된 바 없고 실지조사로 밝혀낸 것에 불과하므로 이를 과세표준으로 한 처분은 위법하다고 보 -/
def «2008두17783-1» : Facts := { date := 20071231, kind := .method, acqType := some .onerous, basis := some .actual, proof := some .taxNoticeOrInvestigation, reportFiled := some true, reported := some 30000000, actual := some 630000000 }

/-- 2009두23570-1 (선고 20110610). 제111조 제5항에 열거된 사유는 제한적·한정적 요건이므로 거래신고를 하였더라도 검증체계에 의한 적정성 검증이 이루어지지 않은 경우는 제5호에 해당하지 않는다. 신고필증을 교부받았다는 사정만으로 검증이 이루어졌다고 볼 수 없어 시가표준액을 과세표준으로 한 신고가 무효가 아니라는 원심을 지지하였다. 매매대금은 4억 원, 원고가 신고한 과세표준은 시가표준액이다 -/
def «2009두23570-1» : Facts := { date := 20081231, kind := .method, acqType := some .onerous, basis := some .reported, proof := some .transactionReport, reportFiled := some true, reportVerified := some false, reported := some 2318177720, standard := some 2318177720, actual := some 400000000 }

/-- 2012두1600-1 (선고 20130711). 건축물을 신축하면서 그에 부합되거나 부수되는 시설물을 함께 설치하면 그 설치비용도 건축물의 취득가격에 포함된다. 터널들은 지하발전소와 분리할 수 없을 정도로 부착·합체되어 일체로서 효용가치를 이루고 독립한 거래 객체가 될 수 없어 부합·부수 시설물이므로 터널 공사비를 포함한 처분이 위법하다고 본 원심을 파기환송하였다(대법원 법리상 적법). -/
def «2012두1600-1» : Facts := { date := 20080320, kind := .scope, acqType := some .original, corp := some true, item := some .other, relation := some .attached, included := some true }

/-- 2013두5517-1 (선고 20130912). 취득세 과세표준에 산입되는 건설자금이자는 특정차입금의 차입일부터 취득일까지 발생한 이자에서 일시예금 수입이자를 차감하여 산정하고, 특정차입금을 실제 사용하기 전에 미리 차입하였더라도 그 이자는 취득에 소요된 비용이므로 제외할 것이 아니라고 보아 원고의 상고이유를 배척하였다. -/
def «2013두5517-1» : Facts := { date := 20091231, kind := .scope, acqType := some .original, corp := some true, item := some .constructionInterest, relation := some .necessary, beforeAcq := some true, included := some true }

/-- 2013두5517-2 (선고 20130912). 수입이자를 차감하지 않아야 한다는 피고 주장은 배척하였으나, 자본화는 이자 발생일(2005. 11. 3.)부터 개시되므로 2006. 1. 24.부터 개시된다고 단정한 원심에는 법리오해가 있다고 하여 피고 패소 부분을 파기환송하였다. 다만 2006. 1. 23. 이전 발생 이자를 산입하지 않는 비과세 관행이 있었는지 심리할 필요가 있다고 하였다. 정당한 산입 -/
def «2013두5517-2» : Facts := { date := 20091231, kind := .scope, acqType := some .original, corp := some true, item := some .constructionInterest, beforeAcq := some true, included := some true }

/-- 2013두5517-3 (선고 20130912). 급여, 상여금, 보험료, 복리후생비, 여비교통비, 차량유지비, 통신비, 수도광열비, 운반비, 도서인쇄비 중 취득일(2007. 9. 6.) 이전에 지출된 금액은 골프장의 취득에 관한 비용이어서 과세표준에 산입되어야 한다는 원심을 지지하였다. -/
def «2013두5517-3» : Facts := { date := 20091231, kind := .scope, acqType := some .original, corp := some true, item := some .other, relation := some .necessary, beforeAcq := some true, included := some true }

/-- 2013두11680-1 (선고 20131024). 판결문·법인장부에 의하여 입증되는 가격이라도 그것이 당해 물건의 사실상의 취득가격이 아니면 과세표준으로 삼을 수 없다. 지분참여약정은 대지지분과 신축상가를 교환하고 차액을 정산하는 교환계약인데 시가감정 없이 가액 차이만 정산하였으므로 사실상의 취득가격이 확인되지 않고, 쟁점금액 15억 원은 등기를 보장받기 위해 받아 두었다가 반환하는 돈일 뿐 취득 대가가  -/
def «2013두11680-1» : Facts := { date := 20081231, kind := .method, acqType := some .exchange, corp := some false, basis := some .actual, proof := some .judgment, simpleExchange := some true, unverifiable := some true, reported := some 1193293017, standard := some 1193293017, actual := some 2223134087 }

theorem «98두19193-1_ok» : calibrated «98두19193-1» = unlawful := by decide
theorem «99두9919-1_ok» : calibrated «99두9919-1» = lawful := by decide
theorem «99두9919-2_ok» : calibrated «99두9919-2» = lawful := by decide
theorem «2001두5316-1_ok» : calibrated «2001두5316-1» = lawful := by decide
theorem «2000두7018-1_ok» : calibrated «2000두7018-1» = unlawful := by decide
theorem «2000두6404-1_ok» : calibrated «2000두6404-1» = unlawful := by decide
theorem «2001두5521-1_ok» : calibrated «2001두5521-1» = lawful := by decide
theorem «2002두240-1_ok» : calibrated «2002두240-1» = unlawful := by decide
theorem «2005두11128-1_ok» : calibrated «2005두11128-1» = unlawful := by decide
theorem «2007두11399-1_ok» : calibrated «2007두11399-1» = lawful := by decide
theorem «2009두5343-1_ok» : calibrated «2009두5343-1» = lawful := by decide
theorem «2007두17373-1_ok» : calibrated «2007두17373-1» = lawful := by decide
theorem «2007두15643-3_ok» : calibrated «2007두15643-3» = unlawful := by decide
theorem «2009두12150-1_ok» : calibrated «2009두12150-1» = unlawful := by decide
theorem «2009두22034-1_ok» : calibrated «2009두22034-1» = unlawful := by decide
theorem «2009두22034-2_ok» : calibrated «2009두22034-2» = undetermined := by decide
theorem «2008두17783-1_ok» : calibrated «2008두17783-1» = unlawful := by decide
theorem «2009두23570-1_ok» : calibrated «2009두23570-1» = lawful := by decide
theorem «2012두1600-1_ok» : calibrated «2012두1600-1» = lawful := by decide
theorem «2013두5517-1_ok» : calibrated «2013두5517-1» = lawful := by decide
theorem «2013두5517-2_fail» : calibrated «2013두5517-2» ≠ undetermined := by decide
theorem «2013두5517-3_ok» : calibrated «2013두5517-3» = lawful := by decide
theorem «2013두11680-1_ok» : calibrated «2013두11680-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두19193-1_literal» : literal «98두19193-1» = unlawful := by decide
theorem «99두9919-1_literal» : literal «99두9919-1» = lawful := by decide
theorem «99두9919-2_literal» : literal «99두9919-2» = lawful := by decide
theorem «2001두5316-1_literal» : literal «2001두5316-1» = lawful := by decide
theorem «2000두7018-1_literal_fails» : literal «2000두7018-1» ≠ unlawful := by decide
theorem «2000두6404-1_literal_fails» : literal «2000두6404-1» ≠ unlawful := by decide
theorem «2001두5521-1_literal» : literal «2001두5521-1» = lawful := by decide
theorem «2002두240-1_literal» : literal «2002두240-1» = unlawful := by decide
theorem «2005두11128-1_literal» : literal «2005두11128-1» = unlawful := by decide
theorem «2007두11399-1_literal» : literal «2007두11399-1» = lawful := by decide
theorem «2009두5343-1_literal» : literal «2009두5343-1» = lawful := by decide
theorem «2007두17373-1_literal» : literal «2007두17373-1» = lawful := by decide
theorem «2007두15643-3_literal_fails» : literal «2007두15643-3» ≠ unlawful := by decide
theorem «2009두12150-1_literal» : literal «2009두12150-1» = unlawful := by decide
theorem «2009두22034-1_literal» : literal «2009두22034-1» = unlawful := by decide
theorem «2009두22034-2_literal» : literal «2009두22034-2» = undetermined := by decide
theorem «2008두17783-1_literal_fails» : literal «2008두17783-1» ≠ unlawful := by decide
theorem «2009두23570-1_literal» : literal «2009두23570-1» = lawful := by decide
theorem «2012두1600-1_literal» : literal «2012두1600-1» = lawful := by decide
theorem «2013두5517-1_literal» : literal «2013두5517-1» = lawful := by decide
theorem «2013두5517-2_literal_fails» : literal «2013두5517-2» ≠ undetermined := by decide
theorem «2013두5517-3_literal» : literal «2013두5517-3» = lawful := by decide
theorem «2013두11680-1_literal_fails» : literal «2013두11680-1» ≠ unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두19193-1", «98두19193-1», unlawful),
  ("99두9919-1", «99두9919-1», lawful),
  ("99두9919-2", «99두9919-2», lawful),
  ("2001두5316-1", «2001두5316-1», lawful),
  ("2000두7018-1", «2000두7018-1», unlawful),
  ("2000두6404-1", «2000두6404-1», unlawful),
  ("2001두5521-1", «2001두5521-1», lawful),
  ("2002두240-1", «2002두240-1», unlawful),
  ("2005두11128-1", «2005두11128-1», unlawful),
  ("2007두11399-1", «2007두11399-1», lawful),
  ("2009두5343-1", «2009두5343-1», lawful),
  ("2007두17373-1", «2007두17373-1», lawful),
  ("2007두15643-3", «2007두15643-3», unlawful),
  ("2009두12150-1", «2009두12150-1», unlawful),
  ("2009두22034-1", «2009두22034-1», unlawful),
  ("2009두22034-2", «2009두22034-2», undetermined),
  ("2008두17783-1", «2008두17783-1», unlawful),
  ("2009두23570-1", «2009두23570-1», lawful),
  ("2012두1600-1", «2012두1600-1», lawful),
  ("2013두5517-1", «2013두5517-1», lawful),
  ("2013두5517-2", «2013두5517-2», undetermined),
  ("2013두5517-3", «2013두5517-3», lawful),
  ("2013두11680-1", «2013두11680-1», unlawful)
]

end VJK.LocalTax.AcqBase.Calibration
