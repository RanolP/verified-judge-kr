import VerifiedJudgeKr.PIT.Estimate

/-!
# 추계과세 보정용 판례 (2000~2014년 선고)

`scripts/pit80/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Estimate.Calibration

open Verdict

/-- 98두10615-1 (선고 20000706). 원고는 1993·1994년 귀속 종합소득세를 세무사 조정계산서를 붙여 신고하였다. 피고가 주장하는 공사원가 과다계상 의혹은 조정계산서가 근거 없이 허위·가공으로 작성되었다거나 신고내용 자체로 탈루·오류가 객관적으로 명백한 경우가 아니므로 추계조사로 과세표준과 세액을 결정할 수 없다고 하여, 부과처분을 위법하다고 본 원심을 지지하였다. -/
def «98두10615-1» : Facts := { date := some 19931231, tax := some .income, byEstimate := some true, writtenReview := some true, obviousError := some false }

/-- 99두11493-1 (선고 20000929). 부동산매매업자의 매매차익은 실지매매가액에서 필요경비를 공제한 금액으로 하되, 과세표준 계산에 필요한 장부와 증빙서류가 없거나 미비한 경우에는 추계의 방법으로 실지매매가액에 표준소득률을 곱하여 계산한 금액으로 하여야 한다는 원심 판단을 지지하였다. 판결문은 이 사건 장부 상태에 관한 구체적 사실을 적지 않았다. -/
def «99두11493-1» : Facts := { tax := some .income, byEstimate := some true, method := some .standardRate }

/-- 98두1581-1 (선고 20001222). 원심은 피고들이 누락 수입금액을 추계하였고 그 추계방식이 합리성이 없으며 실지조사와 추계조사를 혼합하였다고 보아 처분을 취소하였다. 대법원은 조사공무원이 산출해 제시한 월별 누락 수입금액을 원고가 확인서와 매출누락명세서로 확인해 주었고 피고들이 그 기재 금액을 근거로 과세하였으므로 실지조사방법에 의한 것이라고 하여 원심을 파기환송하였다. 부가가치세 부분도  -/
def «98두1581-1» : Facts := { date := some 19931231, tax := some .income, byEstimate := some false, otherEvidence := some true }

/-- 99두1861-1 (선고 20020329). 원고는 1989~1991년 귀속분을 조정계산서를 붙여 신고해 서면조사결정을 받았으나 실지조사에서 수입금액 누락이 확인되었고, 과세표준 결정에 필요한 장부와 증빙서류를 제출하지 않아 피고가 추계조사결정으로 경정하였다. 수입금액 탈루가 명백한 경우로서 서면조사결정의 예외사유에 해당한다는 원심을 지지하였다. 총수입금액에 소득표준율을 곱한 과세표준에 세율을 적용한 -/
def «99두1861-1» : Facts := { date := some 19891231, tax := some .income, byEstimate := some true, booksMissing := some true, writtenReview := some true, obviousError := some true, reasonable := some true, method := some .standardRate }

/-- 2001두4399-1 (선고 20030311). 1995년 귀속 약정보수금이 서면조사결정된 과세표준에서 누락되어 피고가 이를 가산해 경정하였다. 수입금액이 처음부터 탈루되었음이 명백한 경우 서면조사결정 뒤에도 경정할 수 있고, 신고누락 소득을 밝혀 가산한 처분은 실지조사에 의한 것이어서 적법하다고 본 원심을 지지하였다. 원고가 주장하는 추가 필요경비는 증명되지 않았고, 그 필요경비를 공제하기 위해 소득을 -/
def «2001두4399-1» : Facts := { date := some 19951231, tax := some .income, byEstimate := some false, writtenReview := some true, obviousError := some true, expenseOnly := some true }

/-- 2002두2673-3 (선고 20031127). 1994 사업연도 매출누락액을 실지조사로 확인해 과세한 처분에 대해 원고가 대응 경비의 공제를 주장하였다. 누락수입에 대응하는 손금은 별도 지출이 장부·증빙으로 밝혀지지 않는 한 총손금에 이미 포함된 것으로 보고, 그 증명책임은 납세의무자에게 있으며, 수입누락 부분에 대응하는 손금만을 추계조사방법으로 산출·공제할 수는 없다고 하여 원고 주장을 배척한 원심을 -/
def «2002두2673-3» : Facts := { date := some 19941231, tax := some .corporate, byEstimate := some false, expenseOnly := some true }

/-- 2002두12786-1 (선고 20031212). 피고는 원고 명의 예금계좌 입금액을 조사해 1998년 총수입금액을 결정하고 계좌로 확인된 수출주선료를 필요경비에 가산하였다. 원심은 필요경비를 인정할 장부·증빙이 없으므로 추계조사에 의해야 한다고 하여 처분을 위법하다고 보았다. 대법원은 계좌 입금액 조사는 객관성 있는 적법한 실지조사방법이고, 실지조사로 누락수입과 대응 경비를 인정한 이상 실지조사결정이 불 -/
def «2002두12786-1» : Facts := { date := some 19981231, tax := some .income, byEstimate := some false, booksMissing := some true, otherEvidence := some true, expenseOnly := some true }

/-- 2003두14284-2 (선고 20040427). 계좌 입금액을 조사해 총수입금액을 결정하는 것은 객관성 있는 적법한 실지조사방법이고, 다른 수입이 없는 이상 출처가 드러나지 않은 입금액은 지관 수입으로 추정된다고 하여 1996~1998년 수입금액을 인정한 원심을 지지하였다. 추계과세 법리오해·추계의 합리성 심리미진이라는 상고이유를 배척하였다. -/
def «2003두14284-2» : Facts := { date := some 19961231, tax := some .income, byEstimate := some false, otherEvidence := some true }

/-- 2003두14284-3 (선고 20040427). 표준소득률은 세율과 비슷한 기능을 하고 소득표준심의회 심의를 거쳐 결정되므로 문언 그대로 엄격하게 해석해야 한다. 국세청장이 정한 점술업 표준소득률의 적용 범위는 작명·관상·점술·무당·운명감정원으로 특정되어 있어 지관에게 적용할 수 없고(달리 분류되지 않은 기타 서비스업의 율 적용은 별론), 점술업 표준소득률을 곱해 과세소득을 산정한 원심을 파기환송하였다. -/
def «2003두14284-3» : Facts := { date := some 19961231, tax := some .income, byEstimate := some true, perStatute := some false, method := some .standardRate }

/-- 2002두11141-2 (선고 20040625). 원고가 사전조사 무렵 허위의 증빙자료를 만들어 제출하였고 처분과 관련된 많은 증빙자료가 이미 사라져 실지조사가 불가능하다는 사실을 인정한 다음, 이는 구 법인세법 시행령 제93조 제1항 제1호의 추계사유에 해당함이 명백하므로 소득금액을 추계한 것이 적법하다고 본 원심을 지지하였다. -/
def «2002두11141-2» : Facts := { tax := some .corporate, byEstimate := some true, booksMissing := some true, otherEvidence := some false }

/-- 2003두14116-2 (선고 20050113). 원고가 대금업을 하면서 작성하였을 장부 등이 사실심 변론종결 시까지 제출되지 않았고 필요경비를 확인할 증빙의 제출도 없으므로 1997·1998년 귀속분에 대한 추계조사결정은 정당하다고 본 원심을 지지하였다. 회수불능 주장 채권은 대손 요건이 인정되지 않았고, 추계조사방법으로 소득금액을 산정하는 이상 일부 확인되는 필요경비를 추계 과세표준에서 다시 공제할 것 -/
def «2003두14116-2» : Facts := { date := some 19971231, tax := some .income, byEstimate := some true, booksMissing := some true }

/-- 2004두8293-2 (선고 20050708). 과세관청은 제출된 장부·증빙이 불성실하면 그 부당성을 지적하고 새 자료를 제출받아 실지조사를 하고 그래도 결정할 수 없을 때 추계해야 하며 이 절차 없는 추계는 위법하지만, 그런 절차를 거쳐도 결정할 수 없음이 명백하면 절차 없이 한 추계도 위법하지 않다. 원고들은 장부를 작성·비치하지 않고 무기장자로 추계 신고하였고 필요경비 증빙을 사실심 변론종결까지 제 -/
def «2004두8293-2» : Facts := { date := some 19981231, tax := some .income, byEstimate := some true, booksMissing := some true, supplementTried := some false, clearlyFutile := some true, reasonable := some true, method := some .standardRate }

/-- 2005두14561-1 (선고 20070726). 피고는 1999~2001 사업연도 법인세 과세표준을 경정하면서 누락 매입분에 대응하는 매출누락액은 당해 사업연도 매매총이익률로 추계하고 신고 매출액은 실지조사하였다. 단일한 과세목적물에 실지조사와 추계조사를 혼합해 과세표준을 정하는 것은 법령이 인정하는 과세방법이 아니어서 위법하다고 하여, 처분을 위법하다고 본 원심을 지지하였다. 매입누락 비율이 작다거나  -/
def «2005두14561-1» : Facts := { date := some 19991231, tax := some .corporate, byEstimate := some true, mixed := some true, method := some .revenueOwnRatio }

/-- 2006두16137-3 (선고 20071026). 추계조사는 장부·증빙이 없거나 중요 부분이 미비·허위여서 신뢰성이 없고 달리 소득 실액을 밝힐 방법이 없는 때에만 예외적으로 허용되므로, 장부를 비치·기장하지 않았더라도 다른 증빙으로 과세표준을 계산할 수 있으면 실지조사에 의해야 하고, 납세자가 추계를 원한다는 사유만으로 추계 요건이 갖추어지지 않는다. 이 사건 어음할인 소득에 직접적인 장부나 증빙서류는  -/
def «2006두16137-3» : Facts := { tax := some .income, byEstimate := some false, booksMissing := some true, otherEvidence := some true, expenseOnly := some true }

/-- 2006두9535-2 (선고 20080131). 2002년 수령한 보상금을 실지조사로 총수입금액에 가산한 것은 적법하고 누락수입에 대응하는 필요경비가 있다고 인정하기 어렵다고 하여, 추계조사방법에 의해야 한다는 원고 주장을 배척한 원심을 지지하였다. 다른 사업장의 소득이 추계로 결정되었더라도 사업장별로 반드시 같은 방법으로 결정해야 하는 것은 아니라고 하였다. -/
def «2006두9535-2» : Facts := { date := some 20021231, tax := some .income, byEstimate := some false, expenseOnly := some true }

/-- 2006두11576-2 (선고 20080911). 추계사유가 있어도 추계는 합리적이고 타당한 방법에 의해야 하고 그 증명책임은 과세관청에 있다. 법인세법 시행령의 표준소득률 방법은 사업수입금액에 표준소득률을 곱한 금액에서 대표자 급료를 공제하도록 할 뿐 외환차익·외화환산이익을 가산하는 근거규정이 없고 기본통칙은 법규가 아니며, 표준소득률은 외환차손익을 모두 반영한 평균소득률이어서 가산하면 영업외수익이 이중 -/
def «2006두11576-2» : Facts := { tax := some .corporate, byEstimate := some true, perStatute := some false, reasonable := some false, method := some .standardRate }

/-- 2007두3107-1 (선고 20090423). 시행령 제143조 제3항 제1호의 매입비용에는 매입부대비용인 취득세·등록세가 포함된다고 하여, 국세청 고시에 규정이 없다는 이유로 이를 매입비용에서 제외한 처분을 정당하다고 본 원심을 파기환송하였다. -/
def «2007두3107-1» : Facts := { tax := some .income, byEstimate := some true, perStatute := some false, method := some .baseExpenseRate }

/-- 2008두7687-1 (선고 20101014). 수입금액 추계는 요건을 갖춘 것만으로 부족하고 방법이 합리적이고 타당해야 하며 증명책임은 과세관청에 있지만, 관계 규정이 정한 방법과 절차에 따라 추계하였다면 합리성과 타당성은 일단 증명되고 현저한 불합리는 납세자가 증명해야 한다. POS 입력 매출액은 신빙성이 높고 달리 실제 매출액을 확인할 자료가 제출되지 않았으며 비용관계비율이 합리적으로 산정되었다고  -/
def «2008두7687-1» : Facts := { date := some 20011231, tax := some .income, byEstimate := some true, booksMissing := some true, otherEvidence := some false, mixed := some false, perStatute := some true, reasonable := some true, method := some .revenueOwnRatio }

theorem «98두10615-1_ok» : calibrated «98두10615-1» = unlawful := by decide
theorem «99두11493-1_ok» : calibrated «99두11493-1» = lawful := by decide
theorem «98두1581-1_ok» : calibrated «98두1581-1» = lawful := by decide
theorem «99두1861-1_ok» : calibrated «99두1861-1» = lawful := by decide
theorem «2001두4399-1_ok» : calibrated «2001두4399-1» = lawful := by decide
theorem «2002두2673-3_ok» : calibrated «2002두2673-3» = lawful := by decide
theorem «2002두12786-1_ok» : calibrated «2002두12786-1» = lawful := by decide
theorem «2003두14284-2_ok» : calibrated «2003두14284-2» = lawful := by decide
theorem «2003두14284-3_ok» : calibrated «2003두14284-3» = unlawful := by decide
theorem «2002두11141-2_ok» : calibrated «2002두11141-2» = lawful := by decide
theorem «2003두14116-2_ok» : calibrated «2003두14116-2» = lawful := by decide
theorem «2004두8293-2_ok» : calibrated «2004두8293-2» = lawful := by decide
theorem «2005두14561-1_ok» : calibrated «2005두14561-1» = unlawful := by decide
theorem «2006두16137-3_ok» : calibrated «2006두16137-3» = lawful := by decide
theorem «2006두9535-2_ok» : calibrated «2006두9535-2» = lawful := by decide
theorem «2006두11576-2_ok» : calibrated «2006두11576-2» = unlawful := by decide
theorem «2007두3107-1_ok» : calibrated «2007두3107-1» = unlawful := by decide
theorem «2008두7687-1_ok» : calibrated «2008두7687-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두10615-1_literal_fails» : literal «98두10615-1» ≠ unlawful := by decide
theorem «99두11493-1_literal» : literal «99두11493-1» = lawful := by decide
theorem «98두1581-1_literal» : literal «98두1581-1» = lawful := by decide
theorem «99두1861-1_literal» : literal «99두1861-1» = lawful := by decide
theorem «2001두4399-1_literal» : literal «2001두4399-1» = lawful := by decide
theorem «2002두2673-3_literal» : literal «2002두2673-3» = lawful := by decide
theorem «2002두12786-1_literal_fails» : literal «2002두12786-1» ≠ lawful := by decide
theorem «2003두14284-2_literal» : literal «2003두14284-2» = lawful := by decide
theorem «2003두14284-3_literal» : literal «2003두14284-3» = unlawful := by decide
theorem «2002두11141-2_literal» : literal «2002두11141-2» = lawful := by decide
theorem «2003두14116-2_literal» : literal «2003두14116-2» = lawful := by decide
theorem «2004두8293-2_literal» : literal «2004두8293-2» = lawful := by decide
theorem «2005두14561-1_literal_fails» : literal «2005두14561-1» ≠ unlawful := by decide
theorem «2006두16137-3_literal_fails» : literal «2006두16137-3» ≠ lawful := by decide
theorem «2006두9535-2_literal» : literal «2006두9535-2» = lawful := by decide
theorem «2006두11576-2_literal» : literal «2006두11576-2» = unlawful := by decide
theorem «2007두3107-1_literal» : literal «2007두3107-1» = unlawful := by decide
theorem «2008두7687-1_literal» : literal «2008두7687-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두10615-1", «98두10615-1», unlawful),
  ("99두11493-1", «99두11493-1», lawful),
  ("98두1581-1", «98두1581-1», lawful),
  ("99두1861-1", «99두1861-1», lawful),
  ("2001두4399-1", «2001두4399-1», lawful),
  ("2002두2673-3", «2002두2673-3», lawful),
  ("2002두12786-1", «2002두12786-1», lawful),
  ("2003두14284-2", «2003두14284-2», lawful),
  ("2003두14284-3", «2003두14284-3», unlawful),
  ("2002두11141-2", «2002두11141-2», lawful),
  ("2003두14116-2", «2003두14116-2», lawful),
  ("2004두8293-2", «2004두8293-2», lawful),
  ("2005두14561-1", «2005두14561-1», unlawful),
  ("2006두16137-3", «2006두16137-3», lawful),
  ("2006두9535-2", «2006두9535-2», lawful),
  ("2006두11576-2", «2006두11576-2», unlawful),
  ("2007두3107-1", «2007두3107-1», unlawful),
  ("2008두7687-1", «2008두7687-1», lawful)
]

end VJK.PIT.Estimate.Calibration
