import VerifiedJudgeKr.NTS.Penalty

/-!
# 가산세 정당한 사유 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/nts48/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Penalty.Validation

open Verdict

/-- 2014두9912-1 (선고 20160923). 원고는 2010년 제1기·제2기에 소외 1이 꾸민 가공 순환거래의 일부로 실물 없는 세금계산서를 수수했다. 대법원은 원고가 이미 정해진 매입처·매출처 사이에 끼어들어 배송·검수에 관여하지 않고 위험 없이 수수료만 얻었으며 배송 확인 조치를 전혀 취하지 않은 점 등에 비추어 정당한 사유가 없고, 매입처가 공기업이라거나 소외 1에게 속아 몰랐다는 사정만으로 달 -/
def «2014두9912-1» : Facts := { date := 20101231, penaltyType := some .invoice, ignorance := some false, dispute := some false, impossibility := some false, thirdParty := some true }

/-- 2014두39760-1 (선고 20161013). 원고는 2010년 제2기 소외 1의 사기적 가공거래에 따라 세금계산서를 수수했다. 원심은 소외 1이 허위 화물입출고확인증까지 꾸민 점, 원고가 다른 업체와 달리 4개월만 거래하고 증빙을 모두 수취한 점, 가공거래를 인식하자 탈세제보한 점 등에서 원고가 가공거래를 알지 못했고 의심할 상황도 아니었다며 정당한 사유를 인정했다. 대법원은 거래 규모·횟수·경과·원 -/
def «2014두39760-1» : Facts := { date := 20101231, penaltyType := some .invoice, ignorance := some false, dispute := some false, thirdParty := some true }

/-- 2014두39760-2 (선고 20161013). 피고는 세금계산서불성실가산세와 함께 과소신고가산세(부당→일반으로 경정)와 납부불성실가산세를 부과했다. 대법원은 이 사건 처분(각 가산세 합계) 전부에 대해 원고에게 의무해태를 탓할 수 없는 정당한 사유가 있다는 원심 판단을 유지했다. 납부불성실가산세도 같은 결론이다. -/
def «2014두39760-2» : Facts := { date := 20101231, penaltyType := some .underreport, ignorance := some false, dispute := some false, thirdParty := some true }

/-- 2016두44391-1 (선고 20161027). 원고는 2012. 2. 29. 상계합의로 대금을 지급하여 사업부지 중 연부취득분을 사실상 취득했다. 대법원은 상계합의 시점에 사실상 취득이 이루어진 것이 분명하고, 피고의 재산세 부과 혼선은 원고 등이 대금지급 처리 사실을 명확히 밝히지 않았거나 사실상 소유자가 뒤늦게 파악된 데서 생긴 것이므로 취득세 신고·납부의무 이행을 기대하는 것이 무리라고 볼 정당한 -/
def «2016두44391-1» : Facts := { date := 20161027, penaltyType := some .underreport, ignorance := some true, dispute := some false, reliance := some false, impossibility := some false }

/-- 2016두44711-2 (선고 20161027). 위탁자 레이포드가 취득세를 신고하고 피고도 레이포드에 부과했다가, 2012. 6. 14. 선고 2010두2395 판결로 수탁자가 납세의무자라는 법리가 선고되자 피고가 이를 직권취소하고 수탁자인 원고에게 취득세 등과 가산세를 고지했다. 대법원은 대법원판결 선고 전까지 납세의무자에 관해 세법해석상 견해 대립이 있었던 점, 과세관청도 당초 위탁자에게 부과한 점, -/
def «2016두44711-2» : Facts := { date := 20161027, penaltyType := some .underreport, ignorance := some false, dispute := some true, reliance := some true }

/-- 2016두31920-1 (선고 20161110). 원고는 2007년 제2기~2010년 제2기 소외 1이 운영하는 제일3사에 매입·매출업무를 포괄 위탁했고 소외 1은 이를 악용해 가공순환거래를 꾸몄다. 원심은 원고가 과도한 권한을 주고 관리하지 않았으며 입고서류·대금내역만 확인하고 별도 확인절차를 거치지 않는 등 확인의무를 게을리했다며 정당한 사유를 부정하고 선의 거래당사자 주장도 간접 배척했다. 대법원은  -/
def «2016두31920-1» : Facts := { date := 20101231, penaltyType := some .invoice, ignorance := some false, dispute := some false, impossibility := some false, thirdParty := some true }

/-- 2017두36885-3 (선고 20170711). 파산관재인 보수가 사업소득인지에 관해 처분 이전까지 명시적 판단이 없고 세법 해석상 견해가 나뉘었으며, 과세관청은 2000. 2. 11.자 질의회신에서 '일시적' 용역 대가만 기타소득이라 했을 뿐 계속·반복 수행의 경우는 밝힌 적이 없고, 2011년 해명자료 요청 후 아무 조치 없다가 2015년에야 2009~2013년 귀속분을 부과했다. 대법원은 견해 대립 -/
def «2017두36885-3» : Facts := { date := 20131231, penaltyType := some .underreport, ignorance := some false, dispute := some true, reliance := some false }

/-- 2017두61508-2 (선고 20200611). 원고는 2011. 12. 13. 대체토지를 취득했고 위탁자들이 2012. 2. 3. 피고의 신고·납부고지에 따라 취득세 등을 납부했으며, 2012. 6. 14. 2010두2395 판결 후 원고가 2014. 8. 21. 기한 후 신고하자 피고가 신고불성실·납부불성실가산세를 포함해 고지했고 조세심판원은 신고불성실가산세만 취소했다. 대법원은 대법원판결 전까지 납 -/
def «2017두61508-2» : Facts := { date := 20200611, penaltyType := some .latePayment, ignorance := some false, dispute := some true, reliance := some true }

/-- 2020두44725-2 (선고 20210128). 원고들은 이 사건 오피스텔 공급이 조세특례제한법 제106조 제1항 제4호의 면세대상이라고 보고 부가가치세를 신고하지 않았다. 대법원은 공부상 업무시설인 오피스텔은 국민주택에 해당하지 않고 달리 해석할 여지가 없으며, 조세심판원 결정이 2017. 12. 20. 합동회의 전까지 일관되지 않았다는 사정만으로 견해 대립이 있었다고 볼 수 없고, 오히려 국세청은 예 -/
def «2020두44725-2» : Facts := { date := 20140630, penaltyType := some .underreport, ignorance := some true, dispute := some false, reliance := some false, impossibility := some false }

/-- 2020두44725-3 (선고 20210128). 원고들은 이 사건 오피스텔 공급이 조세특례제한법 제106조 제1항 제4호의 면세대상이라고 보고 부가가치세를 신고하지 않았다. 대법원은 공부상 업무시설인 오피스텔은 국민주택에 해당하지 않고 달리 해석할 여지가 없으며, 조세심판원 결정이 2017. 12. 20. 합동회의 전까지 일관되지 않았다는 사정만으로 견해 대립이 있었다고 볼 수 없고, 오히려 국세청은 예 -/
def «2020두44725-3» : Facts := { date := 20150630, penaltyType := some .underreport, ignorance := some true, dispute := some false, reliance := some false, impossibility := some false }

/-- 2017두41108-3 (선고 20220114). 원심은 원고들이 종업원 고소일인 2013. 2. 6.경에야 횡령 사실을 알았으므로 그 전에는 정당한 사유가 있으나 그 후에는 신고할 수 있었다며 신고불성실가산세를 적법하다고 보았다. 대법원은 정당한 사유는 특별한 사정이 없는 한 개별 세법상 신고·납부기한을 기준으로 판단해야 하고, 누락 매출에 관한 종합소득세·부가가치세·개별소비세·교육세의 신고·납부기한이  -/
def «2017두41108-3» : Facts := { date := 20220114, penaltyType := some .underreport, ignorance := some false, thirdParty := some true }

/-- 2017두41108-4 (선고 20220114). 원심은 2013. 2. 6. 이전 발생 납부불성실가산세는 정당한 사유로 위법하지만 2013. 2. 7. 이후 발생분은 적법하다고 했다. 대법원은 이전 부분에 관한 원심 판단은 정당하다며 피고들의 상고를 기각하고, 납부기한 당시 정당한 사유가 있었던 이상 2013. 2. 7. 이후 발생분도 부과할 수 없다며 그 부분을 파기환송했다. -/
def «2017두41108-4» : Facts := { date := 20220114, penaltyType := some .latePayment, ignorance := some false, thirdParty := some true }

/-- 2020두49539-1 (선고 20221201). 원고는 2010. 1. 15. 수송자와 자본비를 상환 직전 항차에 일시 지급하기로 변경합의하고 그에 따라 신고했으나 세관 지적으로 2017. 9. 14.~10. 13. 197건을 수정신고하고 가산세를 납부한 뒤 구 관세법 시행령 제39조 제2항 제5호에 따른 면제를 신청했고 피고들은 거부했다. 원심은 변경합의로 항차별 운임 자체가 변경되어 최초신고에 잘못이 -/
def «2020두49539-1» : Facts := { date := 20221201, penaltyType := some .underreport, ignorance := some false }

/-- 2024두66181-2 (선고 20250612). 원심은 계약서상 하나의 용역으로 기재되어 두 개의 공급으로 볼 여지가 처음부터 없었고 면세 오인은 단순한 법률의 부지·오해라며 정당한 사유를 부정했다. 대법원은 구 문화예술진흥법 제9조 제1항 준수를 위한 계약으로 처분문서에 심의통과 등과 면세 대상인 예술창작품 제작 내용이 혼재되어 원고가 단일 용역인지 별개 공급인지 일의적으로 평가할 수 있었다고 단정할  -/
def «2024두66181-2» : Facts := { date := 20250612, penaltyType := some .underreport }

/-- 2026두30500-2 (선고 20260812). 원심은 원고가 영세율 적용을 알지 못한 단순한 법률의 부지·오해라며 정당한 사유를 부정했다. 대법원은 일반세율 적용과 매입세액 공제가 부가가치세 집행기준 60-0-19에 기초한 거래 전제였고(집행기준의 법규성은 없다고 하면서도), 소외 회사가 제대로 납부했다면 2017~2018년분처럼 공제가 사실상 용인되었을 것이며, 체납 시작 후에도 원고가 부가가치세 상 -/
def «2026두30500-2» : Facts := { date := 20201231, penaltyType := some .underreport, reliance := some true, thirdParty := some true }

theorem «2014두9912-1_ok» : calibrated «2014두9912-1» = penalty := by decide
theorem «2014두39760-1_fail» : calibrated «2014두39760-1» ≠ noPenalty := by decide
theorem «2014두39760-2_fail» : calibrated «2014두39760-2» ≠ noPenalty := by decide
theorem «2016두44391-1_ok» : calibrated «2016두44391-1» = penalty := by decide
theorem «2016두44711-2_ok» : calibrated «2016두44711-2» = noPenalty := by decide
theorem «2016두31920-1_ok» : calibrated «2016두31920-1» = penalty := by decide
theorem «2017두36885-3_ok» : calibrated «2017두36885-3» = noPenalty := by decide
theorem «2017두61508-2_ok» : calibrated «2017두61508-2» = noPenalty := by decide
theorem «2020두44725-2_ok» : calibrated «2020두44725-2» = penalty := by decide
theorem «2020두44725-3_ok» : calibrated «2020두44725-3» = penalty := by decide
theorem «2017두41108-3_fail» : calibrated «2017두41108-3» ≠ noPenalty := by decide
theorem «2017두41108-4_fail» : calibrated «2017두41108-4» ≠ noPenalty := by decide
theorem «2020두49539-1_fail» : calibrated «2020두49539-1» ≠ noPenalty := by decide
theorem «2024두66181-2_fail» : calibrated «2024두66181-2» ≠ undetermined := by decide
theorem «2026두30500-2_fail» : calibrated «2026두30500-2» ≠ undetermined := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014두9912-1_literal» : literal «2014두9912-1» = penalty := by decide
theorem «2014두39760-1_literal_fails» : literal «2014두39760-1» ≠ noPenalty := by decide
theorem «2014두39760-2_literal_fails» : literal «2014두39760-2» ≠ noPenalty := by decide
theorem «2016두44391-1_literal» : literal «2016두44391-1» = penalty := by decide
theorem «2016두44711-2_literal» : literal «2016두44711-2» = noPenalty := by decide
theorem «2016두31920-1_literal» : literal «2016두31920-1» = penalty := by decide
theorem «2017두36885-3_literal» : literal «2017두36885-3» = noPenalty := by decide
theorem «2017두61508-2_literal» : literal «2017두61508-2» = noPenalty := by decide
theorem «2020두44725-2_literal» : literal «2020두44725-2» = penalty := by decide
theorem «2020두44725-3_literal» : literal «2020두44725-3» = penalty := by decide
theorem «2017두41108-3_literal_fails» : literal «2017두41108-3» ≠ noPenalty := by decide
theorem «2017두41108-4_literal_fails» : literal «2017두41108-4» ≠ noPenalty := by decide
theorem «2020두49539-1_literal_fails» : literal «2020두49539-1» ≠ noPenalty := by decide
theorem «2024두66181-2_literal_fails» : literal «2024두66181-2» ≠ undetermined := by decide
theorem «2026두30500-2_literal_fails» : literal «2026두30500-2» ≠ undetermined := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014두9912-1", «2014두9912-1», penalty),
  ("2014두39760-1", «2014두39760-1», noPenalty),
  ("2014두39760-2", «2014두39760-2», noPenalty),
  ("2016두44391-1", «2016두44391-1», penalty),
  ("2016두44711-2", «2016두44711-2», noPenalty),
  ("2016두31920-1", «2016두31920-1», penalty),
  ("2017두36885-3", «2017두36885-3», noPenalty),
  ("2017두61508-2", «2017두61508-2», noPenalty),
  ("2020두44725-2", «2020두44725-2», penalty),
  ("2020두44725-3", «2020두44725-3», penalty),
  ("2017두41108-3", «2017두41108-3», noPenalty),
  ("2017두41108-4", «2017두41108-4», noPenalty),
  ("2020두49539-1", «2020두49539-1», noPenalty),
  ("2024두66181-2", «2024두66181-2», undetermined),
  ("2026두30500-2", «2026두30500-2», undetermined)
]

end VJK.NTS.Penalty.Validation
