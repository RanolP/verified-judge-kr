import VerifiedJudgeKr.CIT.AssetCost

/-!
# 법인의 자산 취득가액 보정용 판례 (2000~2014년 선고)

`scripts/cit41/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.AssetCost.Calibration

open Verdict

/-- 98두16774-1 (선고 20000211). 과세관청이 원용한 감정가액(㎡당 333,000원)은 철거할 시설물을 고려하지 않아 시가로 볼 수 없고 일부 수정으로 시가를 산정할 수도 없으므로 시가 산정이 어려운 경우로서 보충적 평가방법(개별공시지가)에 의해야 한다고 보았다. 다만 증여 후 고시된 1995년도 개별공시지가(㎡당 400,000원)가 감정가액을 웃도므로 세액이 정당한 세액을 초과하지 않을 개 -/
def «98두16774-1» : Facts := { date := some 19950529, method := some .other, basis := some .fmvAcquired, role := some .income, acqDate := some 19950529, valuedAt := some 19950615, fmvShown := some false, taxValue := some 333000, properValue := some 400000 }

/-- 2005두1022-1 (선고 20051110). 합병으로 주주가 취득한 주식의 취득가액은 의제배당소득에 법인세가 과세되었는지와 무관하게 종전 장부가액에 의제배당소득금액을 가산한 가액이라고 보았다. 가산하지 않으면 비과세 효과가 없어지기 때문이다. 같은 취지로 경정거부처분을 위법하다고 본 원심을 지지하여 피고 상고를 기각하였다. -/
def «2005두1022-1» : Facts := { method := some .mergerShare, item := some .deemedDividend, role := some .deduction, taxIncluded := some false }

/-- 2004두8194-1 (선고 20060609). 집합건물을 하나의 거래단위로 일괄취득한 뒤 여러 차례 분할 양도한 경우, 층별 시가 차이를 무시하고 면적비율 또는 기준시가로 일률 안분한 과세관청의 취득가액 산정은 불합리하고, 총취득가액을 취득시기에 가까운 시점의 층별 감정가액에 비례하여 안분해야 한다는 원심을 지지하였다. -/
def «2004두8194-1» : Facts := { allocation := some .uniform, role := some .deduction, landBuilding := some false }

/-- 2006두2558-1 (선고 20080911). 환율조정계정은 대차대조표상의 가공자산에 불과하여 영업양도의 대상 자산이 아니고, 원고가 계상한 영업권은 환율조정계정의 명목만 바꾼 것으로 초과수익력에 대한 평가도 없고 초과수익력도 인정되지 않는다고 보았다. 이를 자산(영업권)의 취득으로 인정하지 않은 처분을 적법하다고 본 원심을 지지하였다. -/
def «2006두2558-1» : Facts := { date := some 19981227, method := some .purchase, item := some .cost, role := some .deduction, taxIncluded := some false, assetExists := some false }

/-- 2006두18270-1 (선고 20090130). 국적취득조건부 용선계약은 장기할부조건부 매매와 같이 취급하고, 그 취득가액은 장래 지급할 할부금을 모두 합산하는 것이 원칙이며 기업회계기준에 따라 현재가치할인차금을 계상한 경우에만 그 차금을 제외한다고 보았다. 원고가 현재가치할인차금을 계상하지 않았으므로 약정 할부이자도 취득가액에 포함되어 이자비용으로 손금산입할 수 없다고 한 원심을 지지하였다. -/
def «2006두18270-1» : Facts := { date := some 19991030, method := some .purchase, item := some .installmentInterest, role := some .deduction, acqDate := some 19991030, taxIncluded := some true, pvBooked := some false }

/-- 2007두18017-2 (선고 20100325). 사업부 양도와 주식 취득을 교환거래로 본 것은 정당하나, 교환으로 취득한 주식의 취득가액은 취득 당시의 시가로 해야 한다고 보았다. 과세관청은 주식의 취득가액이 양도한 사업부의 장부가액과 같다는 전제에서 처분손실을 부인하였는데, 원심이 주식의 시가가 액면가액인지 사업부 장부가액과 같은지를 심리하지 않았다는 이유로 파기환송하였다. -/
def «2007두18017-2» : Facts := { date := some 19991123, method := some .other, basis := some .bookGiven, role := some .income, acqDate := some 19991123 }

/-- 2007두19799-1 (선고 20100610). 현물출자로 취득한 자산의 취득가액은 장부에 계상한 출자가액(시가 초과분 제외)이고, 원고가 장부에 계상한 토지 가액은 2개 감정평가법인 평가액의 평균으로 시가 범위 안에 있다고 보았다. 분양대금에서 그 장부가액과 공사비를 공제한 소득이 발생하였다고 보아 경정청구 거부처분을 유지한 원심 결론을 지지하였다. -/
def «2007두19799-1» : Facts := { date := some 20080228, method := some .inKindAsset, basis := some .bookRecorded, role := some .deduction, bookExceedsFmv := some false }

/-- 2008두68-2 (선고 20101014). 특별부가세의 취득가액에는 사업용 고정자산뿐 아니라 재고자산의 건설자금에 충당한 차입금의 이자도 포함된다고 보았다. 원심이 토지가 재고자산이라는 이유만으로 그 이자가 이 토지 매입에 소요된 차입금의 이자인지 심리하지 않고 이자를 취득가액에서 뺀 처분을 적법하다고 한 것은 위법하다며 파기환송하였다. -/
def «2008두68-2» : Facts := { date := some 20000307, method := some .purchase, item := some .constructionInterest, role := some .deduction, surtax := some true, taxIncluded := some false, inventory := some true }

/-- 2008두2330-1 (선고 20110210). 합병구주와 합병신주의 교체는 주주가 구주를 처분하고 신주를 취득하는 것이 아니라 보유 자산이 대체되는 것에 불과하므로, 신주의 시가가 구주의 취득가액에 미달해도 그 차액은 평가차손일 뿐 손금이 아니라고 보았다. 신주를 시가로 취득한 것으로 보아 차액을 손금에 넣은 신고를 부인한 처분을 적법하다고 한 원심을 지지하였다. -/
def «2008두2330-1» : Facts := { date := some 19981230, method := some .mergerShare, basis := some .priorBook, role := some .deduction, acqDate := some 19981231 }

/-- 2007두21587-2 (선고 20110224). 원고가 위성방송사업권 취득을 위해 사업단을 구성하여 인건비를 지출하였으나 사업권을 취득하지 못하였다. 그 인건비는 무형고정자산에 해당하지 않으므로 이를 당기비용이 아닌 자산의 취득가액으로 보아 손금불산입한 처분 부분은 위법하다는 원심을 지지하였다. -/
def «2007두21587-2» : Facts := { date := some 19981227, method := some .selfMade, item := some .cost, role := some .deduction, taxIncluded := some true, assetExists := some false }

/-- 2008두18939-1 (선고 20110630). 토지를 제공하고 사업기간 만료 때 휴게소 건물을 무상 이전받기로 한 경우, 법인세 과세표준에는 사업기간 만료 시 건물의 시가 중 각 사업연도에 대응하는 부분을 익금에 산입해야 한다고 보았다. 과세관청은 건물의 신축원가를 임대료로 보아 안분하였으므로 그 법인세 부과처분은 위법하다는 원심 결론을 지지하였다. 부가가치세 부분은 별개 쟁점이다. -/
def «2008두18939-1» : Facts := { date := some 20060208, method := some .other, basis := some .counterpartyCost, role := some .income, fmvShown := some false }

/-- 2008두17479-2 (선고 20110714). 현물출자로 취득한 자산의 취득가액은 장부에 계상한 출자가액(시가 초과분 제외)이라는 규정에 비추어, 일반분양대금에서 취득원가인 일반분양분 토지 지분의 장부가액과 공사비 등을 공제한 금액 상당의 소득이 조합에 발생하였다고 보아 법인세 부과대상이라는 원심 결론을 지지하였다. -/
def «2008두17479-2» : Facts := { date := some 20070227, method := some .inKindAsset, basis := some .bookRecorded, role := some .deduction }

/-- 2008두21614-1 (선고 20110728). 교환으로 발생하는 익금은 교환으로 취득하는 자산의 취득 당시 시가에 의하고, 경영권 프리미엄이 수반된 대량 주식도 일반적·정상적 거래에서 약정가격이 객관적 교환가치를 적정하게 반영하면 그 약정가격을 시가로 볼 수 있다고 보았다. 전액 현금을 받은 양도인의 가장 낮은 거래가격(1주당 32,845원)을 다른 양도인에게서 취득한 주식의 시가로 본 원심을 파기하고 -/
def «2008두21614-1» : Facts := { date := some 20000726, method := some .other, basis := some .fmvAcquired, role := some .income, acqDate := some 20000726 }

/-- 2008두5650-1 (선고 20110728). 교환으로 발생하는 익금인 자산의 양도금액은 교환으로 취득하는 자산의 취득 당시 시가에 현금 수령액을 합산한 금액이고, 교환으로 취득하는 자산의 취득시기는 실질적인 처분권을 취득한 때라고 보았다. 원고가 주권을 교부받은 2000. 7. 26. 당시 시가(1주당 339,000원)로 산정해야 한다는 원심을 지지하고, 양도시기를 감액 합의일인 2000. 7. 25 -/
def «2008두5650-1» : Facts := { date := some 20000726, method := some .other, basis := some .fmvAcquired, role := some .income, acqDate := some 20000726, valuedAt := some 20000725, fmvShown := some false }

/-- 2011두29250-1 (선고 20130614). 교환으로 취득한 자산의 취득가액인 시가는 법인세법 제52조의 시가를 뜻하고, 불분명하면 상속세 및 증여세법의 보충적 평가방법에 의하며, 시가의 증명책임은 과세관청에 있다고 보았다. 주식의 취득 당시 시가가 양도한 사업부의 장부가액과 같다고 단정할 수 없고 피고가 시가를 증명하지 못하였으므로 처분손실 부인 부분이 전부 위법하다는 원심을 지지하였다. 보충적 평 -/
def «2011두29250-1» : Facts := { date := some 20001228, method := some .other, basis := some .bookGiven, role := some .income, fmvShown := some false }

/-- 2011두20369-1 (선고 20131226). 교환으로 취득한 자산의 취득가액은 취득 당시의 시가이므로, 합병법인이 포괄적 주식교환으로 취득한 포합주식의 취득가액은 취득한 포합주식 그 자체의 취득 당시 시가로 산정해야 한다고 보았다. 대가로 교부한 합병법인 주식의 시가로 산정해야 한다는 피고 주장을 배척한 원심을 지지하였다. -/
def «2011두20369-1» : Facts := { date := some 20090203, method := some .other, basis := some .fmvGiven, role := some .income, fmvShown := some false }

/-- 2011두1719-1 (선고 20140327). 매입·제조 외의 방법으로 취득한 자산도 취득에 소요된 부대비용은 취득가액에 포함되고, 합병 취득 주식의 취득가액 규정(종전 장부가액에 의제배당 등 가산)은 이중과세 방지 취지일 뿐 예외가 아니라고 보았다. 당초 합병비율대로 합병이 이루어지도록 지급한 농어촌특별세 분담금은 주식 취득을 위한 비용으로 취득가액에 포함되어 주식 양도 사업연도의 손금이 되므로 경정 -/
def «2011두1719-1» : Facts := { date := some 19990914, method := some .mergerShare, item := some .incidental, role := some .deduction, acqDate := some 19990914, taxIncluded := some false, assetExists := some true, forAcquisition := some true }

theorem «98두16774-1_ok» : calibrated «98두16774-1» = lawful := by decide
theorem «2005두1022-1_ok» : calibrated «2005두1022-1» = unlawful := by decide
theorem «2004두8194-1_ok» : calibrated «2004두8194-1» = unlawful := by decide
theorem «2006두2558-1_ok» : calibrated «2006두2558-1» = lawful := by decide
theorem «2006두18270-1_ok» : calibrated «2006두18270-1» = lawful := by decide
theorem «2007두18017-2_ok» : calibrated «2007두18017-2» = undetermined := by decide
theorem «2007두19799-1_ok» : calibrated «2007두19799-1» = lawful := by decide
theorem «2008두68-2_ok» : calibrated «2008두68-2» = undetermined := by decide
theorem «2008두2330-1_ok» : calibrated «2008두2330-1» = lawful := by decide
theorem «2007두21587-2_ok» : calibrated «2007두21587-2» = unlawful := by decide
theorem «2008두18939-1_ok» : calibrated «2008두18939-1» = unlawful := by decide
theorem «2008두17479-2_ok» : calibrated «2008두17479-2» = lawful := by decide
theorem «2008두21614-1_ok» : calibrated «2008두21614-1» = undetermined := by decide
theorem «2008두5650-1_ok» : calibrated «2008두5650-1» = unlawful := by decide
theorem «2011두29250-1_ok» : calibrated «2011두29250-1» = unlawful := by decide
theorem «2011두20369-1_ok» : calibrated «2011두20369-1» = unlawful := by decide
theorem «2011두1719-1_ok» : calibrated «2011두1719-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두16774-1_literal_fails» : literal «98두16774-1» ≠ lawful := by decide
theorem «2005두1022-1_literal» : literal «2005두1022-1» = unlawful := by decide
theorem «2004두8194-1_literal_fails» : literal «2004두8194-1» ≠ unlawful := by decide
theorem «2006두2558-1_literal» : literal «2006두2558-1» = lawful := by decide
theorem «2006두18270-1_literal» : literal «2006두18270-1» = lawful := by decide
theorem «2007두18017-2_literal_fails» : literal «2007두18017-2» ≠ undetermined := by decide
theorem «2007두19799-1_literal» : literal «2007두19799-1» = lawful := by decide
theorem «2008두68-2_literal_fails» : literal «2008두68-2» ≠ undetermined := by decide
theorem «2008두2330-1_literal_fails» : literal «2008두2330-1» ≠ lawful := by decide
theorem «2007두21587-2_literal» : literal «2007두21587-2» = unlawful := by decide
theorem «2008두18939-1_literal» : literal «2008두18939-1» = unlawful := by decide
theorem «2008두17479-2_literal» : literal «2008두17479-2» = lawful := by decide
theorem «2008두21614-1_literal_fails» : literal «2008두21614-1» ≠ undetermined := by decide
theorem «2008두5650-1_literal» : literal «2008두5650-1» = unlawful := by decide
theorem «2011두29250-1_literal» : literal «2011두29250-1» = unlawful := by decide
theorem «2011두20369-1_literal» : literal «2011두20369-1» = unlawful := by decide
theorem «2011두1719-1_literal_fails» : literal «2011두1719-1» ≠ unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두16774-1", «98두16774-1», lawful),
  ("2005두1022-1", «2005두1022-1», unlawful),
  ("2004두8194-1", «2004두8194-1», unlawful),
  ("2006두2558-1", «2006두2558-1», lawful),
  ("2006두18270-1", «2006두18270-1», lawful),
  ("2007두18017-2", «2007두18017-2», undetermined),
  ("2007두19799-1", «2007두19799-1», lawful),
  ("2008두68-2", «2008두68-2», undetermined),
  ("2008두2330-1", «2008두2330-1», lawful),
  ("2007두21587-2", «2007두21587-2», unlawful),
  ("2008두18939-1", «2008두18939-1», unlawful),
  ("2008두17479-2", «2008두17479-2», lawful),
  ("2008두21614-1", «2008두21614-1», undetermined),
  ("2008두5650-1", «2008두5650-1», unlawful),
  ("2011두29250-1", «2011두29250-1», unlawful),
  ("2011두20369-1", «2011두20369-1», unlawful),
  ("2011두1719-1", «2011두1719-1», unlawful)
]

end VJK.CIT.AssetCost.Calibration
