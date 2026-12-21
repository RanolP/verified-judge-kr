import VerifiedJudgeKr.PIT.Basis

/-!
# 양도가액 산정 기준 보정용 판례 (2000~2014년 선고)

`scripts/pit96/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Basis.Calibration

open Verdict

/-- 98두1123-3 (선고 20000208). 토지·건물 양도가액이 일괄 정해졌다고 인정한 원심이, 토지만의 양도가액이 구분 결정되었음을 전제로 한 '기준시가 양도차익이 실지양도가액을 초과한다'는 원고 주장을 배척한 것은 옳다고 하였다. -/
def «98두1123-3» : Facts := { date := 20000208, assessed := .standard, actualKnown := some false }

/-- 99두7227-1 (선고 20000411). 구 시행령 제170조 제4항 제3호는 납세자가 기준시가 산정으로 불이익을 받지 않도록 보완하는 규정이므로, 신고가액이 실지거래가액으로 확인되지 않으면 달리 실가가 확인되더라도 기준시가로 산정해야 한다. 같은 취지의 원심(처분 위법)을 지지하고 피고 상고를 기각하였다. 과세관청의 실가 적용과 신고 사실은 판시사항 표현에 따른 것이다. -/
def «99두7227-1» : Facts := { date := 20000411, assessed := .actual, decreeCase := some false, actualKnown := some true, filedActual := some true }

/-- 98두2461-1 (선고 20000421). 원고가 토지를 취득해 관광호텔을 신축·경영하다 경영난으로 1991. 7. 27. 매도한 경위에 비추어 건물의 취득·양도는 투기성 없는 정상적 경제행위로서 실가 적용대상에서 제외된다는 원심을 수긍하였다. 피고가 상고심에서 새로 주장한 (마)목 부정한 방법 거래 주장도 새로운 주장이고 투기성 없으면 실가 적용대상에서 제외된다며 배척하였다. event_date는 -/
def «98두2461-1» : Facts := { date := 19910727, assessed := .actual, decreeCase := some false }

/-- 98두5811-2 (선고 20000613). 1억 원 기준은 단일 매매계약 대상으로서 각 양도인별 과세대상 전체 부동산의 양도가액 합계로 판단하며, 허가받은 부분 중 원고 지분 양도가액이 1억 원에 미달한다는 원심을 지지하였다. 다만 기준시가로 정당세액 산정이 가능한데도 처분 전부를 취소한 원심은 취소 범위에 관한 법리오해로 파기되었다. -/
def «98두5811-2» : Facts := { date := 19901108, assessed := .actual, decreeCase := some false }

/-- 98두16088-1 (선고 20000627). 1996. 1. 1. 이후 결정분에는 개정시행령 제166조 제4항이 적용되고, 신고 시 허위계약서를 증빙으로 낸 것에 불과하면 제2호에 해당하지 않는다. 원심이 부정한 방법으로 취득·양도했는지 살피지 않고 허위계약서 제출만으로 실가 적용대상이라 본 것은 법리오해·심리미진이라 파기환송하였다(실가 적용 부정 방향). -/
def «98두16088-1» : Facts := { date := 20000627, assessed := .actual, filedActual := some true }

/-- 98두8834-1 (선고 20000707). 분할 매각이 금지된 상업용지 전체를 중고차 경매업을 위해 매수한 뒤 자금난 해소를 위해 일부를 매각한 것은 정상적 경제행위로서 투기성이 없으므로, 실가로 양도차익을 산정한 처분이 위법하다는 원심을 지지하고 피고 상고를 기각하였다. 검인계약서는 허위 금액으로 작성되었다. event_date는 소유권이전등기일(매매계약 변경 1994. 4. 20.). -/
def «98두8834-1» : Facts := { date := 19940503, assessed := .actual, decreeCase := some false }

/-- 2000두307-1 (선고 20010713). 신고가 없거나 신고가액이 실지거래가액으로 확인되지 않으면 달리 실가가 확인되더라도 기준시가로 산정해야 한다는 확립된 법리에 따른 원심 판단을 정당하다고 하여 피고의 상고를 배척하였다. -/
def «2000두307-1» : Facts := { date := 20010713, assessed := .actual, decreeCase := some false }

/-- 2000두307-2 (선고 20010713). 면적 기준은 단일 매매계약 대상 전체 면적 합계(426㎡)로 판단해야 하므로 원심의 피고 주장 파악과 면적 판단은 잘못이나, 원고가 신고 시 매매계약서를 증빙으로 제출했을 뿐 허위계약서로 취득·양도했다고 인정하기 미흡하여 제2호에 해당하지 않으므로 원심 잘못은 결론에 영향이 없다고 하였다. -/
def «2000두307-2» : Facts := { date := 20010713, assessed := .actual, decreeCase := some false }

/-- 2000두5944-2 (선고 20020412). 원고가 예정신고 당시 취득가액과 양도가액을 모두 기준시가로 신고한 것이 명백하므로 기준시가주의 원칙에 따라 양도차익을 산정한 처분이 적법하다는 원심을 지지하였다. -/
def «2000두5944-2» : Facts := { date := 20020412, assessed := .standard, decreeCase := some false, filedActual := some false }

/-- 2000두10397-1 (선고 20020517). 이 사건은 확정신고시 실지거래가액을 신고하며 허위계약서를 증빙으로 제출한 것에 불과하여 제2호에 해당하지 않는다는 원심 결론을 정당하다고 보아 피고 상고를 기각하였다(원심 이유설시는 다소 미흡). 부과처분을 기납부세액 공제 전 결정세액으로 본 원심도 정당하다. -/
def «2000두10397-1» : Facts := { date := 20020517, assessed := .actual, decreeCase := some false, filedActual := some true }

/-- 2000두3443-1 (선고 20020628). 원고가 확정신고시 제출한 매매계약서·각서 등이 토지·건물 실지거래가액의 신빙성 있는 증빙이 되지 못한다고 보아 기준시가로 과세한 처분이 적법하다는 원심을 지지하고 원고 상고를 기각하였다. -/
def «2000두3443-1» : Facts := { date := 20020628, assessed := .standard, decreeCase := some false, actualKnown := some false, filedActual := some true }

/-- 2000두3443-2 (선고 20020628). 기준시가로 산정하는 경우에도 양도차익이 실지양도가액을 넘을 수 없다는 법리는 있으나, 소송과정에서도 실지양도가액이 확인되지 않으므로 그 초과 여부를 따질 필요가 없다며 원고 주장을 배척한 원심을 지지하였다. -/
def «2000두3443-2» : Facts := { date := 20020628, assessed := .standard, actualKnown := some false, filedActual := some true }

/-- 2001두5026-1 (선고 20030530). 원고가 확정신고시 사실과 다른 거래사실확인서를 첨부해 신고하였으므로 기준시가로 산정해야 하나, 실지양도가액 2억 원(취득가 175,110,000원)이 확인되는 이상 헌법상 실질적 조세법률주의·과잉금지원칙상 기준시가 세액이 실지거래가액 양도차익 범위를 넘을 수 없다고 하여 세액을 제한한 원심을 지지하였다. 대금청산일을 1998. 4. 18.로 본 원심 판단은 -/
def «2001두5026-1» : Facts := { date := 19980421, assessed := .standard, decreeCase := some false, actualKnown := some true, actualFavorable := some true, filedActual := some true }

/-- 2003두10350-1 (선고 20040924). 원고가 양도가액은 실지거래가액, 취득가액은 의제취득일 현재 기준시가로 예정신고하자 피고가 양도가액은 신고대로 인정하고 취득가액을 시행령 제176조의2에 따른 환산가액으로 경정한 처분이 적법하다는 원심을 지지하였다. assessed_basis 'actual'은 실지거래가액(환산가액 등 포함)을 뜻한다. -/
def «2003두10350-1» : Facts := { date := 20000306, assessed := .actual, decreeCase := some true, filedActual := some true }

/-- 2006두7171-1 (선고 20070426). 부담부증여의 인수채무액은 거래대금이나 급부의 대가로 보기 어려워 실지거래가액을 인정·확인할 수 없으므로 구 소득세법 제114조 제5항에 따라 기준시가에 의하고, 양도가액·취득가액 모두 기준시가에 증여가액 중 채무액 비율을 곱해 산정해야 한다는 원심을 지지하였다. 피고의 산정방식은 원심 판단과 같은 취지로 보인다. -/
def «2006두7171-1» : Facts := { date := 20070426, assessed := .standard, decreeCase := some true, actualKnown := some false }

/-- 2006두16182-1 (선고 20070510). 구 조세특례제한법 제97조 제2항은 1세대 1주택 비과세(제89조 제3호) 적용에 한하여 임대주택을 소유주택으로 보지 않는 규정이므로, 이를 다주택자 실가 과세에 유추·확장할 수 없다. 원고가 임대주택 포함 3주택 이상을 소유했으므로 주택과 아파트의 양도차익을 실지거래가액으로 산정한 처분이 적법하다는 원심을 지지하였다. -/
def «2006두16182-1» : Facts := { date := 20070510, assessed := .actual, decreeCase := some true }

/-- 2005두12640-2 (선고 20070712). 원심은 신고가액이 실가가 아니어서 기준시가로 산정하되 실가 양도차익(5,000만 원) 범위를 넘을 수 없다고 보아 양도차익 2억 원 전제의 처분을 위법하다 하였다. 대법원은 제한되는 것은 기준시가 기초 '세액'이 실가 양도차익을 넘는 것이지 기준시가 양도차익 자체가 아니라며 파기환송하였다(처분 적법 방향, 세액 비교 재심리). 피고는 실지양도가액 4억 9, -/
def «2005두12640-2» : Facts := { date := 20001215, assessed := .standard, decreeCase := some false, actualKnown := some true, actualFavorable := some true, filedActual := some true }

/-- 2009두5237-1 (선고 20100429). 제114조 제4항 단서의 '실가 예정신고 또는 확정신고를 한 경우'는 확정신고기한까지 실가 신고의 효력이 유지되는 경우를 말하므로, 실가 예정신고 후 기한 내 기준시가 확정신고로 예정신고 효력이 소멸하면 확인된 실가로 경정할 수 없고, 과세관청의 실가 확인 후의 확정신고라 하여 무효도 아니다. 확인된 실가로 한 처분을 적법하다 본 원심을 파기환송하였다. t -/
def «2009두5237-1» : Facts := { date := 20100429, assessed := .actual, decreeCase := some false, actualKnown := some true, filedActual := some false }

/-- 2007두26520-1 (선고 20100513). 원고가 2004. 1. 31. 실가로 예정신고만 한 상태에서 확정신고기한이 지났으므로 피고는 세무조사로 확인한 실지거래가액으로 경정할 수 있고, 기한 경과 후인 2005. 11. 30. 기준시가 수정신고로 달리 볼 것이 아니다. 수정신고가 단서 규정을 사문화한다는 원심 이유는 다소 부적절하나 처분 적법 결론은 정당하다고 하였다. -/
def «2007두26520-1» : Facts := { date := 20100513, assessed := .actual, decreeCase := some true, actualKnown := some true, filedActual := some true }

/-- 2009두14088-1 (선고 20110526). 원고는 지정지역(2005. 6. 30. 지정) 내 토지를 2006. 12. 7. 양도하고 실가로 신고·납부한 뒤 기준시가 특례를 이유로 경정청구했으나 피고가 거부하였다. 대법원은 특례가 사업시행인가를 받은 토지등소유자에게 양도한 경우에만 적용되고 양도 후 인가(2007. 5. 25.)를 받았어도 적용되지 않는다고 보아, 거부처분을 위법하다 한 원심을 파기환 -/
def «2009두14088-1» : Facts := { date := 20061207, assessed := .actual, decreeCase := some true, filedActual := some true }

/-- 2012두5770-1 (선고 20120927). 양도가액·취득가액을 원칙적으로 실지거래가액에 의하는 구 소득세법 하에서, 시행령 제163조 제9항 본문은 제97조 제5항에 근거한 유효 규정이고, 시가 산정이 어려운 상속 토지에 상속세 과세표준인 개별공시지가 평가액을 취득 실지거래가액으로 보는 것은 실가·기준시가 혼용을 금지한 제100조 제1항에 반하지 않는다며 처분이 적법하다는 원심을 지지하였다. ass -/
def «2012두5770-1» : Facts := { date := 20120927, assessed := .actual }

theorem «98두1123-3_ok» : calibrated «98두1123-3» = lawful := by decide
theorem «99두7227-1_ok» : calibrated «99두7227-1» = unlawful := by decide
theorem «98두2461-1_ok» : calibrated «98두2461-1» = unlawful := by decide
theorem «98두5811-2_ok» : calibrated «98두5811-2» = unlawful := by decide
theorem «98두16088-1_fail» : calibrated «98두16088-1» ≠ undetermined := by decide
theorem «98두8834-1_ok» : calibrated «98두8834-1» = unlawful := by decide
theorem «2000두307-1_ok» : calibrated «2000두307-1» = unlawful := by decide
theorem «2000두307-2_ok» : calibrated «2000두307-2» = unlawful := by decide
theorem «2000두5944-2_ok» : calibrated «2000두5944-2» = lawful := by decide
theorem «2000두10397-1_ok» : calibrated «2000두10397-1» = unlawful := by decide
theorem «2000두3443-1_ok» : calibrated «2000두3443-1» = lawful := by decide
theorem «2000두3443-2_ok» : calibrated «2000두3443-2» = lawful := by decide
theorem «2001두5026-1_ok» : calibrated «2001두5026-1» = unlawful := by decide
theorem «2003두10350-1_ok» : calibrated «2003두10350-1» = lawful := by decide
theorem «2006두7171-1_ok» : calibrated «2006두7171-1» = lawful := by decide
theorem «2006두16182-1_ok» : calibrated «2006두16182-1» = lawful := by decide
theorem «2005두12640-2_fail» : calibrated «2005두12640-2» ≠ undetermined := by decide
theorem «2009두5237-1_fail» : calibrated «2009두5237-1» ≠ unlawful := by decide
theorem «2007두26520-1_ok» : calibrated «2007두26520-1» = lawful := by decide
theorem «2009두14088-1_ok» : calibrated «2009두14088-1» = lawful := by decide
theorem «2012두5770-1_ok» : calibrated «2012두5770-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두1123-3_literal» : literal «98두1123-3» = lawful := by decide
theorem «99두7227-1_literal» : literal «99두7227-1» = unlawful := by decide
theorem «98두2461-1_literal» : literal «98두2461-1» = unlawful := by decide
theorem «98두5811-2_literal» : literal «98두5811-2» = unlawful := by decide
theorem «98두16088-1_literal_fails» : literal «98두16088-1» ≠ undetermined := by decide
theorem «98두8834-1_literal» : literal «98두8834-1» = unlawful := by decide
theorem «2000두307-1_literal» : literal «2000두307-1» = unlawful := by decide
theorem «2000두307-2_literal» : literal «2000두307-2» = unlawful := by decide
theorem «2000두5944-2_literal» : literal «2000두5944-2» = lawful := by decide
theorem «2000두10397-1_literal» : literal «2000두10397-1» = unlawful := by decide
theorem «2000두3443-1_literal» : literal «2000두3443-1» = lawful := by decide
theorem «2000두3443-2_literal» : literal «2000두3443-2» = lawful := by decide
theorem «2001두5026-1_literal_fails» : literal «2001두5026-1» ≠ unlawful := by decide
theorem «2003두10350-1_literal» : literal «2003두10350-1» = lawful := by decide
theorem «2006두7171-1_literal» : literal «2006두7171-1» = lawful := by decide
theorem «2006두16182-1_literal» : literal «2006두16182-1» = lawful := by decide
theorem «2005두12640-2_literal_fails» : literal «2005두12640-2» ≠ undetermined := by decide
theorem «2009두5237-1_literal_fails» : literal «2009두5237-1» ≠ unlawful := by decide
theorem «2007두26520-1_literal» : literal «2007두26520-1» = lawful := by decide
theorem «2009두14088-1_literal» : literal «2009두14088-1» = lawful := by decide
theorem «2012두5770-1_literal» : literal «2012두5770-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두1123-3", «98두1123-3», lawful),
  ("99두7227-1", «99두7227-1», unlawful),
  ("98두2461-1", «98두2461-1», unlawful),
  ("98두5811-2", «98두5811-2», unlawful),
  ("98두16088-1", «98두16088-1», undetermined),
  ("98두8834-1", «98두8834-1», unlawful),
  ("2000두307-1", «2000두307-1», unlawful),
  ("2000두307-2", «2000두307-2», unlawful),
  ("2000두5944-2", «2000두5944-2», lawful),
  ("2000두10397-1", «2000두10397-1», unlawful),
  ("2000두3443-1", «2000두3443-1», lawful),
  ("2000두3443-2", «2000두3443-2», lawful),
  ("2001두5026-1", «2001두5026-1», unlawful),
  ("2003두10350-1", «2003두10350-1», lawful),
  ("2006두7171-1", «2006두7171-1», lawful),
  ("2006두16182-1", «2006두16182-1», lawful),
  ("2005두12640-2", «2005두12640-2», undetermined),
  ("2009두5237-1", «2009두5237-1», unlawful),
  ("2007두26520-1", «2007두26520-1», lawful),
  ("2009두14088-1", «2009두14088-1», lawful),
  ("2012두5770-1", «2012두5770-1», lawful)
]

end VJK.PIT.Basis.Calibration
