import VerifiedJudgeKr.NTS.Penalty

/-!
# 가산세 정당한 사유 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/nts48/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Penalty.Holdout

open Verdict

/-- 79누286-1 (선고 19791211). 원고는 부가가치세법 부칙 제4조 제1항의 재고상품 간접세 공제신고에 할부판매 미수금 원가까지 포함했는데, 이는 사실상 허위신고이나 탈세 고의가 아니라 법 시행 절차를 잘 알지 못한 담당공무원의 권장·지도에 따른 것이고, 원고는 같은 법 제6조와 시행령 제6조에 의해 그 원가에 대한 간접세 공제를 받을 수 있는 입장이었다. 대법원은 이를 인정한 원심을 수긍해 -/
def «79누286-1» : Facts := { date := 19791211, penaltyType := some .underreport, reliance := some true }

/-- 90누6149-2 (선고 19910625). 원고는 일반과세자에서 과세특례자로 변경된 뒤 종전에 공제받은 매입세액을 가산하여 신고납부하지 않았다. 대법원은 시행령 제74조의2 제3항상 과세특례 규정은 세무서장의 통지와 관계없이 적용되고 과세관청의 처분을 요하지 않으므로 통지를 받지 못했다는 사유만으로는 정당한 사유가 없다고 하여 신고납부불성실가산세 부과를 유지한 원심을 수긍했다. -/
def «90누6149-2» : Facts := { date := 19910625, penaltyType := some .underreport, reliance := some false }

/-- 91누5341-2 (선고 19911126). 원고는 1988. 11. 14. 받은 합의금을 양도소득세로 신고납부했다. 대법원은 원고가 피고로부터 종합소득으로 신고납부하라는 권고를 받고도 양도소득세로 신고했고 소개료 원천징수 의무도 알고 있었던 점에서 세법을 몰라 오인했다고 볼 수 없고, 설령 오인했더라도 세법을 숙지하지 못한 것에 불과해 정당한 사유가 아니라며 가산세를 적법하다고 본 원심을 수긍했다( -/
def «91누5341-2» : Facts := { date := 19881231, penaltyType := some .underreport, ignorance := some true, dispute := some false, reliance := some false }

/-- 91누6415-4 (선고 19920225). 대법원은 과세특례 적용은 법 제25조에 따라 결정되고 과세관청의 처분을 요하지 않으므로 통지를 받지 못했다는 사유만으로는 정당한 사유가 없다며 신고납부불성실가산세 부과를 유지한 원심을 수긍했다. -/
def «91누6415-4» : Facts := { date := 19920225, penaltyType := some .underreport, reliance := some false }

/-- 91누9848-3 (선고 19920428). 대법원은 원심이 신의칙 위반이 아니라는 이유만으로 정당한 사유를 부정한 것은 논리의 비약이라 흠잡을 여지가 있다면서도, 원고가 회신을 비과세 회신으로 믿은 것은 귀책사유에 의한 것이고, 원고 이사가 1989. 6. 3.경 재무부장관으로부터 과세대상이라는 회신을 받아 신고기한인 1989. 6. 17.까지 10여 일 여유가 있었는데도 신고하지 않았으며 오히려  -/
def «91누9848-3» : Facts := { date := 19890617, penaltyType := some .underreport, reliance := some false, impossibility := some false }

/-- 91누9015-2 (선고 19920512). 원고는 1987. 4. 8. 현물출자로 토지를 취득한 뒤 1년 내 고유목적에 사용하지 않았다. 대법원은 취득 후 1년이 될 때까지 업무용으로 사용하지 않으면 중과세요건이 완성되어 그때부터 20일 이내에 신고·자진납부해야 하고, 당초 일단 면제되었다는 사정은 그 의무 해태에 정당한 사유가 되지 않는다며 가산세 부과를 적법하다고 본 원심을 수긍했다. 참조조문란 -/
def «91누9015-2» : Facts := { date := 19920512, penaltyType := some .underreport, reliance := some false }

/-- 92누14816-2 (선고 19930525). 원고는 1990. 5. 23. 수용토지 소유권이전등기를 하면서 등록세를 자진신고납부하지 않고 같은 해 6. 29. 신고납부했다. 원심은 등기 당시 실시계획상 과세대상(단독주택용지)과 면제대상(공공시설용지)이 명확히 구별되어 있었고 수용보상금을 과세표준으로 신고하는 데 지장이 없었다며 정당한 사유를 부정했고, 대법원은 이를 수긍하면서 한정된 인력으로 필지마다 -/
def «92누14816-2» : Facts := { date := 19900523, penaltyType := some .underreport, impossibility := some false }

/-- 93누15939-1 (선고 19931123). 원고는 1991. 12. 30. 아파트를 취득한 뒤 1992. 1. 20. 분양면적이 표시된 분양계약서를 제시하며 담당공무원의 조언을 구했고 중과대상임을 간과한 공무원으로부터 일반세율 안내와 납부서를 받아 납부했다. 원심은 담당공무원의 조언을 믿은 데 정당한 사유가 있다고 했으나, 대법원은 연면적 298㎡ 초과 고급주택으로서 중과대상임이 법령상 의문이 없고 -/
def «93누15939-1» : Facts := { date := 19931123, penaltyType := some .underreport, ignorance := some true, dispute := some false, reliance := some true }

/-- 95누92-3 (선고 19951107). 원심은 원고가 양도소득과 종합소득을 구분하지 못했더라도 세법을 제대로 알지 못한 것에 불과하다며 가산세 부과에 잘못이 없다고 했고, 대법원은 이를 정당하다고 했다. 양도소득세 자진납부세액 미공제 주장은 새로운 주장으로 배척했다. 과세연도는 1986~1990년 거래로 특정 기한은 판결에 없다. -/
def «95누92-3» : Facts := { date := 19951107, penaltyType := some .underreport, ignorance := some true, dispute := some false }

/-- 95누10181-3 (선고 19951114). 원심은 국세청장 회신에 따라 감면신청서를 첨부해 예정신고하고 피고가 전액 감면 예정결정을 하여 원고가 문제가 종결된 것으로 믿고 있었다가 감사원 지적으로 추징된 사정에서 원고가 납부의무를 알지 못한 것이 무리가 아니었거나 이행을 기대하는 것이 무리라며 양도소득세·방위세 가산세 부과처분을 위법하다고 했다. 대법원은 이를 정당하다고 하여 피고의 상고를 기각했다 -/
def «95누10181-3» : Facts := { date := 19951114, penaltyType := some .underreport, reliance := some true }

/-- 95누3596-1 (선고 19960209). 원고는 골프장 지목변경 취득세 55억여 원을 1993. 9. 16. 자진신고하고 수해 보상 등으로 사업에 현저한 손실을 받았다며 27억여 원에 대해 징수유예를 신청한 뒤 나머지만 납부했고, 피고는 납부기한(1993. 9. 22.) 경과 후인 10. 6. 징수유예결정을 했다. 원심은 징수유예제도 악용 등 특별한 사정이 없는 이상 정당한 사유가 있다고 했으나, -/
def «95누3596-1» : Facts := { date := 19930922, penaltyType := some .latePayment, impossibility := some false }

/-- 95누17274-2 (선고 19961011). 원고는 1993. 7. 30. 중간예납세액 약 50%의 납부기한을 1993. 9. 29.까지 연장받고 주식을 담보로 공탁했으나 자금사정으로 납부할 수 없게 되자 기한 전에 주식 처분·충당을 신청했고 피고는 담보기한 미도래를 이유로 거절한 뒤 1993. 10. 4. 무납부가산세를 고지했다. 대법원은 담보 제공이 무효여서 원고는 언제든 반환받아 처분할 수 있었 -/
def «95누17274-2» : Facts := { date := 19930929, penaltyType := some .latePayment, impossibility := some true }

/-- 96누15404-2 (선고 19970822). 원고들은 담당 세무공무원이 작성해 준 상속세 신고납부서대로 상속세를 신고납부하면 증여세를 별도로 신고납부할 필요가 없는 것으로 알았다(그 결과 세액공제 한도 제한이 적용되지 않아 부담세액이 줄었다). 대법원은 세무공무원의 잘못된 설명을 믿었더라도 관계 법령에 어긋남이 명백한 때에는 그 사유만으로 정당한 사유가 없다며 원심을 수긍했다. 국세환급가산금 미가산  -/
def «96누15404-2» : Facts := { date := 19970822, penaltyType := some .underreport, ignorance := some true, dispute := some false, reliance := some true }

/-- 96누16308-3 (선고 19981127). 1991. 4. 30. 상속개시된 사안에서, 대법원은 상속재산가액의 평가방법이나 자산 평가차익에 대한 법인세 부과 여부를 알지 못해 과소신고한 사정은 단순한 법률의 부지나 오해에 불과해 정당한 사유가 아니라는 원심을 수긍했다. 신고기한 일자는 판결에 없다. -/
def «96누16308-3» : Facts := { date := 19981127, penaltyType := some .underreport, ignorance := some true, dispute := some false }

/-- 98두2379-2 (선고 19990309). 대법원은 원고들이 주민세 납부기간 기산일을 법률과 달리 잘못 알았다는 사정만으로는 납부의무 해태에 정당한 사유가 없다는 원심을 수긍했다. -/
def «98두2379-2» : Facts := { date := 19990309, penaltyType := some .latePayment, ignorance := some true, dispute := some false }

/-- 99두3515-2 (선고 19990820). 국세심판소는 계약 이전부터 완성된 건물 공급은 중간지급조건부 공급이 아니라는 견해를 거듭 표명했으나 대법원은 그 이전부터 포함됨을 전제로 판결해 왔다(1992. 7. 28. 선고 91누6221 판결). 대법원은 원고가 대법원과 다른 심판소 결정을 그대로 믿어 의무를 해태했더라도 정당한 사유가 없다며 원심 결론을 유지했다. 심판소 결정을 과세관청의 공적 견해 -/
def «99두3515-2» : Facts := { date := 19990820, penaltyType := some .underreport, dispute := some false }

/-- 98두16705-2 (선고 19990917). 대법원은 원고가 조세감면규제법 규정을 잘못 해석해 공제요건에 해당한다고 알았더라도 법령의 부지에 불과해 신고·납부불성실가산세를 면할 정당한 사유가 없다는 원심을 수긍했다. -/
def «98두16705-2» : Facts := { date := 19990917, penaltyType := some .underreport, ignorance := some true, dispute := some false }

/-- 98두3532-3 (선고 19991228). 원고는 세무사를 통해 1991년 기준시가로 취득가액을 신고했고 광명세무서장도 그대로 인정해 과세하지 않았으나 약 2년 후 감사원이 1990년 기준시가 적용을 지적해 피고가 처분했다. 원심은 정당한 사유를 인정해 신고불성실·납부불성실가산세 부분을 위법하다고 했으나, 대법원은 1990년 기준시가를 적용해야 함에도 1991년 기준시가를 적용한 것은 법령의 부지가 -/
def «98두3532-3» : Facts := { date := 19991228, penaltyType := some .underreport, ignorance := some true, dispute := some false, reliance := some false }

theorem «79누286-1_ok» : calibrated «79누286-1» = noPenalty := by decide
theorem «90누6149-2_ok» : calibrated «90누6149-2» = penalty := by decide
theorem «91누5341-2_ok» : calibrated «91누5341-2» = penalty := by decide
theorem «91누6415-4_ok» : calibrated «91누6415-4» = penalty := by decide
theorem «91누9848-3_ok» : calibrated «91누9848-3» = penalty := by decide
theorem «91누9015-2_ok» : calibrated «91누9015-2» = penalty := by decide
theorem «92누14816-2_ok» : calibrated «92누14816-2» = penalty := by decide
theorem «93누15939-1_fail» : calibrated «93누15939-1» ≠ penalty := by decide
theorem «95누92-3_ok» : calibrated «95누92-3» = penalty := by decide
theorem «95누10181-3_ok» : calibrated «95누10181-3» = noPenalty := by decide
theorem «95누3596-1_ok» : calibrated «95누3596-1» = penalty := by decide
theorem «95누17274-2_ok» : calibrated «95누17274-2» = noPenalty := by decide
theorem «96누15404-2_fail» : calibrated «96누15404-2» ≠ penalty := by decide
theorem «96누16308-3_ok» : calibrated «96누16308-3» = penalty := by decide
theorem «98두2379-2_ok» : calibrated «98두2379-2» = penalty := by decide
theorem «99두3515-2_ok» : calibrated «99두3515-2» = penalty := by decide
theorem «98두16705-2_ok» : calibrated «98두16705-2» = penalty := by decide
theorem «98두3532-3_ok» : calibrated «98두3532-3» = penalty := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «79누286-1_literal_fails» : literal «79누286-1» ≠ noPenalty := by decide
theorem «90누6149-2_literal» : literal «90누6149-2» = penalty := by decide
theorem «91누5341-2_literal» : literal «91누5341-2» = penalty := by decide
theorem «91누6415-4_literal» : literal «91누6415-4» = penalty := by decide
theorem «91누9848-3_literal» : literal «91누9848-3» = penalty := by decide
theorem «91누9015-2_literal» : literal «91누9015-2» = penalty := by decide
theorem «92누14816-2_literal» : literal «92누14816-2» = penalty := by decide
theorem «93누15939-1_literal» : literal «93누15939-1» = penalty := by decide
theorem «95누92-3_literal» : literal «95누92-3» = penalty := by decide
theorem «95누10181-3_literal_fails» : literal «95누10181-3» ≠ noPenalty := by decide
theorem «95누3596-1_literal» : literal «95누3596-1» = penalty := by decide
theorem «95누17274-2_literal_fails» : literal «95누17274-2» ≠ noPenalty := by decide
theorem «96누15404-2_literal» : literal «96누15404-2» = penalty := by decide
theorem «96누16308-3_literal» : literal «96누16308-3» = penalty := by decide
theorem «98두2379-2_literal» : literal «98두2379-2» = penalty := by decide
theorem «99두3515-2_literal» : literal «99두3515-2» = penalty := by decide
theorem «98두16705-2_literal» : literal «98두16705-2» = penalty := by decide
theorem «98두3532-3_literal» : literal «98두3532-3» = penalty := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("79누286-1", «79누286-1», noPenalty),
  ("90누6149-2", «90누6149-2», penalty),
  ("91누5341-2", «91누5341-2», penalty),
  ("91누6415-4", «91누6415-4», penalty),
  ("91누9848-3", «91누9848-3», penalty),
  ("91누9015-2", «91누9015-2», penalty),
  ("92누14816-2", «92누14816-2», penalty),
  ("93누15939-1", «93누15939-1», penalty),
  ("95누92-3", «95누92-3», penalty),
  ("95누10181-3", «95누10181-3», noPenalty),
  ("95누3596-1", «95누3596-1», penalty),
  ("95누17274-2", «95누17274-2», noPenalty),
  ("96누15404-2", «96누15404-2», penalty),
  ("96누16308-3", «96누16308-3», penalty),
  ("98두2379-2", «98두2379-2», penalty),
  ("99두3515-2", «99두3515-2», penalty),
  ("98두16705-2", «98두16705-2», penalty),
  ("98두3532-3", «98두3532-3», penalty)
]

end VJK.NTS.Penalty.Holdout
