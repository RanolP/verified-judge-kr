import VerifiedJudgeKr.NTS.Audit

/-!
# 세무조사 절차·과세전적부심사 보정용 판례 (2006~2014년 선고)

`scripts/nts81/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Audit.Calibration

open Verdict

/-- 2004두11718-1 (선고 20060525). 남인천세무서장의 1998. 11.경 조사는 조사목적과 대상이 부가가치세 탈루 여부에 한정되었고, 서울지방국세청장의 1999. 11.경 조사는 종합소득세 등 개인제세 전반에 관한 조사였으므로, 종합소득세 부과처분에 관한 한 같은 세목 및 같은 과세기간에 대한 중복조사가 아니라는 원심을 지지하였다. 조사 개시일은 "1999. 11.경"이라 1일로 적었다. -/
def «2004두11718-1» : Facts := { date := 19991101, priorAudit := some true, sameItem := some false, fieldAudit := some true, basedOnReaudit := some true }

/-- 2004두12070-1 (선고 20060602). 피고가 1998. 11.경 부가가치세 탈루 여부를 조사해 증액경정한 뒤, 서울지방국세청장이 1999. 11.경 같은 과세기간에 대하여 임대수입 누락·매입세액 부당공제 여부를 다시 조사하고 그 결과에 따라 재경정하였으므로 위법한 중복조사에 기초한 처분이라는 원심을 지지하였다. 탈루 혐의를 인정할 만한 명백한 자료에 기초했다거나 2 이상의 사업연도와 관련하여  -/
def «2004두12070-1» : Facts := { date := 19991101, priorAudit := some true, sameItem := some true, samePeriod := some true, fieldAudit := some true, basedOnReaudit := some true, material := some false, multiPeriod := some false }

/-- 2007두5004-3 (선고 20091224). 세무서장들이 양도가액·취득가액 자료를 수집하는 행위에 이르지 않은 채 신고 내용을 바탕으로 '세액 없음 결정'을 한 것, 2000. 10.경 사전통지만 하고 조사에 나아가지 않은 것은 세무조사가 아니어서, 대구지방국세청의 2001. 2. 12.~2. 28. 조사가 최초의 세무조사라고 보았다. 감사원 시정요구에 따른 이 사건 부과처분은 실지조사에 의하지 않고 -/
def «2007두5004-3» : Facts := { date := 20010212, priorAudit := some true, sameItem := some true, samePeriod := some true, fieldAudit := some false }

/-- 2008두10461-1 (선고 20101223). '조세탈루의 혐의를 인정할 만한 명백한 자료가 있는 경우'는 탈루사실이 확인될 상당한 정도의 개연성이 객관성과 합리성이 뒷받침되는 자료에 의하여 인정되는 경우로 엄격히 제한되어야 한다고 하였다. 제보자가 탈세 기간 중 법인등기부상 대표이사였고, 제보에 허위 세금계산서 수취 방법과 통장사본·계좌번호가 구체적으로 적시되고 관련 서류가 첨부되었으며, 조사 결과  -/
def «2008두10461-1» : Facts := { date := 20021217, priorAudit := some true, sameItem := some true, samePeriod := some true, fieldAudit := some true, basedOnReaudit := some true, material := some true, materialObjective := some true, materialNew := some true }

/-- 2010두6083-1 (선고 20110127). 과세·면세 겸영사업자인데 공통매입세액 전액을 공제한 잘못을 바로잡아 면세사업분 매입세액을 불공제한 부분(2003년 제1기분, 제2기분 일부)은 2차 세무조사와 무관하게 당초 경정처분의 오류를 경정한 것뿐이어서 2차 세무조사가 위법한지와 상관없이 적법하다고 하여, 이유는 달리하나 이 부분을 적법하다고 본 원심 결론을 지지하였다(상고기각 부분). -/
def «2010두6083-1» : Facts := { date := 20060904, priorAudit := some true, sameItem := some true, samePeriod := some true, fieldAudit := some true, basedOnReaudit := some false, material := some true, materialNew := some false }

/-- 2010두6083-2 (선고 20110127). '명백한 자료'에는 종전 세무조사에서 이미 조사된 자료가 포함되지 않는다고 하였다. 국세청장은 중부지방국세청이 최초 세무조사에서 획득한 자료만으로 탈루 혐의가 있다고 보아 재조사를 지시한 것으로 보이고 명백한 자료가 새로 밝혀졌다는 사정이 없으므로 재조사가 허용되는 예외에 해당하지 않는다고 하여, 명백한 자료가 있는 경우라고 본 원심을 파기환송하였다. 위법 -/
def «2010두6083-2» : Facts := { date := 20060904, priorAudit := some true, sameItem := some true, samePeriod := some true, fieldAudit := some true, basedOnReaudit := some true, material := some true, materialNew := some false }

/-- 2010두19713-1 (선고 20121011). 피고가 2006. 6. 7. 과세예고통지를 하고 원고가 2006. 7. 5. 과세전적부심사를 청구하였는데, 2006. 9. 29. 2001년 제1기분 체납으로 원고 재산이 압류되었고, 피고는 결정 없이 2007. 1. 3., 2007. 6. 1. 부과처분을 하였다. 청구 당시에는 납기 전 징수 사유가 없었더라도 그 뒤 사유가 발생하면 결정 전이라도 과세처분 -/
def «2010두19713-1» : Facts := { date := 20060607, noticeGiven := some true, requested := some true, decidedBefore := some false, earlyCollection := some true }

/-- 2010두19294-2 (선고 20121129). 2001 사업연도에 대한 제2차 세무조사가 재조사에 해당한다는 전제에서, 제2차 조사 당시에는 특수관계자가 교환사채를 양수해 교환청구권을 행사한 사실 등이 확인되어 자료가 보강되었고, 서울지방국세청장이 같은 경위·방식의 교환사채를 인수한 다른 법인을 조사해 과세자료로 통보까지 하였으므로, 탈루 개연성이 객관성과 합리성 있는 자료에 의하여 상당한 정도로 인정 -/
def «2010두19294-2» : Facts := { date := 20051027, priorAudit := some true, sameItem := some true, samePeriod := some true, fieldAudit := some true, basedOnReaudit := some true, material := some true, materialObjective := some true, materialNew := some true }

/-- 2010두19294-3 (선고 20121129). 2001 사업연도에 대한 제2차 세무조사는 허용되는 재조사일 뿐 아니라, 그것이 위법한 재조사라고 하여 곧바로 같은 쟁점에 대한 2002~2004 사업연도 세무조사도 위법하게 된다고 볼 수 없다고 하여 원고의 상고이유를 배척하였다. 제1차 세무조사(2002. 4.~5.)는 1999 사업연도 통합조사였고 2001 사업연도 일부 문제를 함께 조사한 것이어서 2 -/
def «2010두19294-3» : Facts := { date := 20051027, priorAudit := some true, sameItem := some true, samePeriod := some false, fieldAudit := some true, basedOnReaudit := some true }

/-- 2012두911-1 (선고 20140626). 제81조의5가 마련된 뒤에는 개별 세법의 질문·조사권은 그 요건과 한계 내에서만 허용되고, 선정사유 없이 세무조사대상으로 선정해 과세자료를 수집하고 그에 기해 과세처분을 하는 것은 적법절차 원칙과 제81조의5, 제81조의3 제1항을 위반한 것으로 특별한 사정이 없는 한 위법하다고 하였다. 원고가 납세협력의무를 이행하지 않았다는 증거가 없고, 과세관청은 처의 -/
def «2012두911-1» : Facts := { date := 20060906, nonCompliance := some false, clearError := some false, dishonestAnalysis := some false, assessedTax := some false }

theorem «2004두11718-1_ok» : calibrated «2004두11718-1» = lawful := by decide
theorem «2004두12070-1_ok» : calibrated «2004두12070-1» = unlawful := by decide
theorem «2007두5004-3_ok» : calibrated «2007두5004-3» = lawful := by decide
theorem «2008두10461-1_ok» : calibrated «2008두10461-1» = lawful := by decide
theorem «2010두6083-1_ok» : calibrated «2010두6083-1» = lawful := by decide
theorem «2010두6083-2_ok» : calibrated «2010두6083-2» = unlawful := by decide
theorem «2010두19713-1_ok» : calibrated «2010두19713-1» = lawful := by decide
theorem «2010두19294-2_ok» : calibrated «2010두19294-2» = lawful := by decide
theorem «2010두19294-3_ok» : calibrated «2010두19294-3» = lawful := by decide
theorem «2012두911-1_ok» : calibrated «2012두911-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2004두11718-1_literal» : literal «2004두11718-1» = lawful := by decide
theorem «2004두12070-1_literal» : literal «2004두12070-1» = unlawful := by decide
theorem «2007두5004-3_literal» : literal «2007두5004-3» = lawful := by decide
theorem «2008두10461-1_literal» : literal «2008두10461-1» = lawful := by decide
theorem «2010두6083-1_literal» : literal «2010두6083-1» = lawful := by decide
theorem «2010두6083-2_literal_fails» : literal «2010두6083-2» ≠ unlawful := by decide
theorem «2010두19713-1_literal» : literal «2010두19713-1» = lawful := by decide
theorem «2010두19294-2_literal» : literal «2010두19294-2» = lawful := by decide
theorem «2010두19294-3_literal» : literal «2010두19294-3» = lawful := by decide
theorem «2012두911-1_literal_fails» : literal «2012두911-1» ≠ unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2004두11718-1", «2004두11718-1», lawful),
  ("2004두12070-1", «2004두12070-1», unlawful),
  ("2007두5004-3", «2007두5004-3», lawful),
  ("2008두10461-1", «2008두10461-1», lawful),
  ("2010두6083-1", «2010두6083-1», lawful),
  ("2010두6083-2", «2010두6083-2», unlawful),
  ("2010두19713-1", «2010두19713-1», lawful),
  ("2010두19294-2", «2010두19294-2», lawful),
  ("2010두19294-3", «2010두19294-3», lawful),
  ("2012두911-1", «2012두911-1», unlawful)
]

end VJK.NTS.Audit.Calibration
