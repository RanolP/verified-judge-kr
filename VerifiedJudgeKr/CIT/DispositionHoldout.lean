import VerifiedJudgeKr.CIT.Disposition

/-!
# 소득처분 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/cit67/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.Disposition.Holdout

open Verdict

/-- 79누322-1 (선고 19800311). 원고는 직무집행정지로 대표이사 직무를 실제 행사하지 못한 명목상 대표이사에 불과하므로 귀속불분명 소득을 원고에게 상여로 처분할 수 없다고 본 원심을 지지하였다. -/
def «79누322-1» : Facts := { date := 19800311, disposition := .bonus, recipient := some .unclear, realRep := some false }

/-- 81누6-2 (선고 19811222). 손금부인된 금액을 대표자에 대한 인정상여로 본 원심의 사실인정에 위법이 없다고 보아 상고를 배척하였다. -/
def «81누6-2» : Facts := { date := 19811222, disposition := .bonus, recipient := some .representative }

/-- 82누339-1 (선고 19821214). 귀속이 분명하지 않은 소득을 대표자 상여로 처분하고 이를 대표자의 종합소득에 포함하여 과세한 것을 적법하다고 본 원심을 지지하였다. -/
def «82누339-1» : Facts := { date := 19821214, disposition := .bonus, recipient := some .unclear, realRep := some true }

/-- 82누229-1 (선고 19821228). 추계결정된 과세표준과 결산서상 당기순이익의 차액을 대표자 상여로 처분하고 사업연도 중 대표자가 교체된 경우 재직일수에 따라 안분한 처분을 적법하다고 본 원심을 지지하였다. -/
def «82누229-1» : Facts := { date := 19771231, disposition := .bonus, recipient := some .representative, estimated := some true }

/-- 82누239-1 (선고 19830712). 매출누락액이 법인에 입금되어 대표이사 가수금으로 계상된 후 상계되었으므로 사외유출되었다고 볼 수 없어 이를 상여로 처분한 것은 위법하다고 본 원심을 지지하였다. -/
def «82누239-1» : Facts := { date := 19781231, disposition := .bonus, recipient := some .unclear, outflow := some false }

/-- 84누81-1 (선고 19840424). 원고는 경영권을 양도하여 실제로 법인을 경영하지 않은 명목상 대표이사에 불과하므로 그에 대한 인정상여 처분은 위법하다고 본 원심을 지지하였다. -/
def «84누81-1» : Facts := { date := 19840424, disposition := .bonus, realRep := some false, recipient := some .representative }

/-- 85누556-1 (선고 19860909). 매출누락의 경우 대응경비를 포함한 매출누락액 전액이 사외유출된 것으로 보아야 하고, 그렇지 않다는 특별한 사정은 법인이 입증해야 한다며 대표이사 상여처분을 적법하다고 본 원심을 지지하였다. -/
def «85누556-1» : Facts := { date := 19860909, disposition := .bonus, recipient := some .representative, outflow := some true }

/-- 86누897-1 (선고 19870324). 매출누락액은 대응원가를 포함한 전액이 사외유출된 것으로 보아 대표자 상여처분을 적법하다고 본 원심을 지지하였다. -/
def «86누897-1» : Facts := { date := 19870324, disposition := .bonus, recipient := some .representative, outflow := some true }

/-- 86누732-1 (선고 19870609). 진료비 수입이 법인 장부에 가수금으로 계상된 이상 사외유출을 추정할 수 없고 그 입증책임은 과세관청에 있다며, 사외유출을 전제로 한 원심을 파기하였다. -/
def «86누732-1» : Facts := { date := 19870609, disposition := .bonus, recipient := some .unclear }

/-- 87누1238-1 (선고 19880412). 일시대표이사 직무를 행한 원고가 실질적으로 법인을 운영하지 못하였으므로 추계소득을 원고에 대한 상여로 처분한 것은 위법하다고 본 원심을 지지하였다. -/
def «87누1238-1» : Facts := { date := 19880412, disposition := .bonus, recipient := some .representative, estimated := some true, realRep := some false }

/-- 89누152-2 (선고 19900213). 부외부채 원금 상당 현금은 법인에 들어온 수익으로서 장부에 기재되지 않은 이상 사외유출된 것이고 귀속이 불분명하면 대표자 상여로 처분할 수 있다며 원심의 이 부분을 파기하였다. -/
def «89누152-2» : Facts := { date := 19900213, disposition := .bonus, recipient := some .unclear, outflow := some true }

/-- 89누8231-1 (선고 19900928). 추계결정된 과세표준과 결산상 당기순이익의 차액을 대표자 상여로 처분하는 경우 고정자산처분손을 차감하지 않는다는 취지로 원심을 파기하였다. -/
def «89누8231-1» : Facts := { date := 19851231, disposition := .bonus, recipient := some .representative, estimated := some true }

/-- 89누2233-1 (선고 19901010). 125,000,000원이 원고에게 실질적으로 귀속되었으므로 원고에 대한 상여처분은 적법하고, 사후에 법인에 환원하였더라도 이미 성립한 납세의무에 영향이 없다고 본 원심을 지지하였다. -/
def «89누2233-1» : Facts := { date := 19851231, disposition := .bonus, recipient := some .officer, outflow := some true, recovered := some true }

/-- 90누1472-1 (선고 19901016). 원고가 해임 후에도 사실상 대표자로 법인을 경영하였으므로 귀속불분명 소득을 원고에게 상여로 처분한 것이 적법하다고 본 원심을 지지하였다. -/
def «90누1472-1» : Facts := { date := 19901016, disposition := .bonus, recipient := some .unclear, realRep := some true }

/-- 90누3751-2 (선고 19901226). 매출누락액 중 원가 상당액을 사외유출에서 제외한 원심을 파기하고, 특별한 사정이 없는 한 매출누락 전액이 사외유출되어 대표자 상여 대상이 된다고 판단하였다. -/
def «90누3751-2» : Facts := { date := 19901226, disposition := .bonus, recipient := some .unclear, outflow := some true }

/-- 90누7289-2 (선고 19910312). 소외1은 출자자일 뿐 실질적으로 임원 직무를 수행하지 않았으므로 그에게 귀속된 소득은 배당으로 처분해야 하고 상여 처분은 위법하여 전부 취소된다고 본 원심을 지지하였다. -/
def «90누7289-2» : Facts := { date := 19910312, disposition := .bonus, recipient := some .shareholder }

/-- 90누6163-1 (선고 19910723). 사외유출금의 귀속자가 금강개발로 분명하므로 귀속불분명을 전제로 대표자에게 상여처분한 것은 위법하다고 본 원심을 지지하였다. -/
def «90누6163-1» : Facts := { date := 19910723, disposition := .bonus, recipient := some .business, outflow := some true }

/-- 91누4133-1 (선고 19911210). 가공채권 계상액이 언제 누구에게 귀속되었는지 심리하지 아니한 원심을 파기하였다. -/
def «91누4133-1» : Facts := { date := 19911210, disposition := .bonus, recipient := some .unclear }

/-- 91누5303-1 (선고 19911210). 부외부채의 상대계정인 현금은 법인 수익이고 장부에 기장되지 않은 이상 사외유출된 것으로 보아 귀속불분명 시 대표자 상여로 처분할 수 있다며 이와 달리 본 원심을 파기하였다. -/
def «91누5303-1» : Facts := { date := 19911210, disposition := .bonus, recipient := some .unclear, outflow := some true }

/-- 92누3120-1 (선고 19920714). 회사정리법상 관리인은 법인의 대표자가 아니므로 귀속불분명 소득을 관리인에게 상여로 처분할 수 없다고 본 원심을 지지하였다. -/
def «92누3120-1» : Facts := { date := 19920714, disposition := .bonus, recipient := some .unclear, realRep := some false }

/-- 92누4987-1 (선고 19920728). 임원이 아닌 주주에게 상여로 처분한 것은 배당으로 처분해야 할 것이나 그 자체로 취소사유는 아니고, 보전관리인 관리명령 이후에는 인정배당을 할 수 없어 처분이 위법하다고 본 원심을 지지하였다. -/
def «92누4987-1» : Facts := { date := 19920728, disposition := .bonus, recipient := some .shareholder }

/-- 92누6747-1 (선고 19920814). 해당 기간 수입은 채권자단의 채무변제에 귀속된 것이 명백하므로 대표자 상여처분은 위법하다고 판단하였다. -/
def «92누6747-1» : Facts := { date := 19920814, disposition := .bonus, recipient := some .otherPerson }

/-- 92누6747-2 (선고 19920814). 1984·1985 사업연도분에 관하여 원심을 파기하고 귀속 여부를 다시 심리하게 하였다. 귀속이 분명하다는 점의 입증책임은 납세자에게 있다고 보았다. -/
def «92누6747-2» : Facts := { date := 19920814, disposition := .bonus, recipient := some .unclear }

/-- 92누7771-1 (선고 19930525). 미결산계정 금액은 사외유출되어 귀속이 불분명한 것으로 대표자 인정상여로 처분할 수 있다는 취지로 원심을 파기하였다. -/
def «92누7771-1» : Facts := { date := 19831231, disposition := .bonus, recipient := some .unclear, outflow := some true }

/-- 93누1176-1 (선고 19940308). 원고는 대표이사 직무대행자였으나 실제로 권한을 행사하지 못하였으므로 대표자로 볼 수 없어 상여처분은 위법하다고 본 원심을 지지하였다. -/
def «93누1176-1» : Facts := { date := 19940308, disposition := .bonus, recipient := some .unclear, realRep := some false }

/-- 93누7211-1 (선고 19941118). 매출누락 전액이 소득처분 대상이고 과세관청이 법인 경비로 인정한 금액도 대표자 소득처분 범위에서 당연히 공제되지 않는다며 피고패소 부분을 파기하였다. -/
def «93누7211-1» : Facts := { date := 19941118, disposition := .bonus, recipient := some .unclear, outflow := some true }

/-- 94누149-1 (선고 19950630). 관리인 겸 대표이사로서 적극적으로 부당행위를 한 원고는 대표자로 취급되어 상여처분이 적법하다고 본 원심을 지지하였다. -/
def «94누149-1» : Facts := { date := 19950630, disposition := .bonus, recipient := some .unclear, realRep := some true, outflow := some true }

/-- 95누9365-1 (선고 19951012). 대표이사의 자금 유용은 지출 자체로 사외유출이고 사후 회수조치는 이미 성립한 납세의무에 영향이 없으며 퇴직 후에도 법인의 원천징수의무가 있다고 본 원심을 지지하였다. -/
def «95누9365-1» : Facts := { date := 19951012, disposition := .bonus, recipient := some .representative, outflow := some true, recovered := some false }

/-- 97누4456-2 (선고 19971226). 가공가수금 변제로 인출되어 대표이사 개인계좌에 입금된 금액은 사업에 사용되었다는 입증이 없으면 대표이사의 근로소득으로 추인할 수 있고, 처분사유 변경도 허용된다며 원심을 파기하였다. 처분 후 환입받았으나 다시 가수금으로 처리된 사정도 지적되었다. -/
def «97누4456-2» : Facts := { date := 19971226, disposition := .bonus, recipient := some .representative, outflow := some true }

/-- 96누14227-1 (선고 19980710). 원고가 임원으로 재직한 회사에 대한 소득처분으로 인정된 의제소득은 위헌결정으로 과세표준에 포함할 수 없다며 이를 적법하다고 본 원심을 파기하였다. -/
def «96누14227-1» : Facts := { date := 19980710, disposition := .bonus, recipient := some .officer }

/-- 97누19151-1 (선고 19990525). 매출누락액 29,883,675원 전부가 장부에 기재되지 않은 채 대표이사에게 지급되었으므로 특별한 사정이 없는 한 매입원가 상당액을 포함한 전액이 사외유출되어 대표이사에게 귀속되었다고 보아야 한다며, 매입원가 부분을 제외한 원심을 파기하였다. -/
def «97누19151-1» : Facts := { date := 19921231, disposition := .bonus, recipient := some .representative, outflow := some true }

/-- 97누9666-1 (선고 19990917). 위헌결정을 이유로 처분 전부를 위법하다고 본 원심은 대표이사의 이자 상당 경제적 이익이 근로소득으로 현실 귀속되었다는 변경된 처분사유를 심리하지 않았다며 해당 부분을 파기하였다. -/
def «97누9666-1» : Facts := { date := 19990917, disposition := .bonus, recipient := some .representative }

/-- 97누9666-2 (선고 19990917). 소외2·3이 특수관계자라는 자료가 없어 무상대여 이익이 기타소득에 해당하지 않으므로, 이 부분 처분을 위법하다고 본 원심의 결론은 정당하다며 피고 상고를 기각하였다. -/
def «97누9666-2» : Facts := { date := 19990917, disposition := .dividend, recipient := some .shareholder }

/-- 98두16347-1 (선고 19991224). 소외1이 이중장부로 비자금을 조성해 사용하였으므로 재임기간분은 사외유출되어 그에게 근로소득으로 현실 귀속되었고, 대여금 및 과세관청이 인정한 경비도 공제할 수 없다고 본 원심을 지지하였다. -/
def «98두16347-1» : Facts := { date := 19991224, disposition := .bonus, recipient := some .representative, outflow := some true }

/-- 98두16347-2 (선고 19991224). 현실귀속 소득 과세에서는 과세관청이 귀속을 입증해야 하고 귀속자가 분명하지 않다고 대표이사에게 현실 귀속되었다고 추정할 수 없으므로, 이 부분 처분을 위법하다고 본 원심을 지지하였다. -/
def «98두16347-2» : Facts := { date := 19991224, disposition := .bonus, recipient := some .unclear, outflow := some true }

/-- 98두7350-1 (선고 19991224). 부외예탁금은 회수를 전제로 한 가지급금이 아니라 사외유출된 것이고 원고가 유용한 금원은 상여 내지 임시적 급여로 귀속되었으며 사후 환수는 납세의무에 영향이 없으므로 1987년 귀속분 처분은 결론적으로 적법하다고 보았다. -/
def «98두7350-1» : Facts := { date := 19871231, disposition := .bonus, recipient := some .officer, outflow := some true, realRep := some true, recovered := some true }

/-- 98두7350-2 (선고 19991224). 1988년에는 원고에게 현실적으로 귀속된 소득이 없으므로 무상이용 이자를 기타소득으로 본 원심 부분을 파기하고, 미변제 부외예탁금을 1988년 소득으로 볼 수 없다는 결론은 유지하였다. -/
def «98두7350-2» : Facts := { date := 19881231, disposition := .bonus, recipient := some .officer }

theorem «79누322-1_fail» : calibrated «79누322-1» ≠ unlawful := by decide
theorem «81누6-2_fail» : calibrated «81누6-2» ≠ lawful := by decide
theorem «82누339-1_fail» : calibrated «82누339-1» ≠ lawful := by decide
theorem «82누229-1_ok» : calibrated «82누229-1» = lawful := by decide
theorem «82누239-1_ok» : calibrated «82누239-1» = unlawful := by decide
theorem «84누81-1_fail» : calibrated «84누81-1» ≠ unlawful := by decide
theorem «85누556-1_ok» : calibrated «85누556-1» = lawful := by decide
theorem «86누897-1_ok» : calibrated «86누897-1» = lawful := by decide
theorem «86누732-1_ok» : calibrated «86누732-1» = undetermined := by decide
theorem «87누1238-1_ok» : calibrated «87누1238-1» = unlawful := by decide
theorem «89누152-2_ok» : calibrated «89누152-2» = lawful := by decide
theorem «89누8231-1_ok» : calibrated «89누8231-1» = lawful := by decide
theorem «89누2233-1_ok» : calibrated «89누2233-1» = lawful := by decide
theorem «90누1472-1_fail» : calibrated «90누1472-1» ≠ lawful := by decide
theorem «90누3751-2_ok» : calibrated «90누3751-2» = lawful := by decide
theorem «90누7289-2_fail» : calibrated «90누7289-2» ≠ unlawful := by decide
theorem «90누6163-1_ok» : calibrated «90누6163-1» = unlawful := by decide
theorem «91누4133-1_ok» : calibrated «91누4133-1» = undetermined := by decide
theorem «91누5303-1_ok» : calibrated «91누5303-1» = lawful := by decide
theorem «92누3120-1_fail» : calibrated «92누3120-1» ≠ unlawful := by decide
theorem «92누4987-1_fail» : calibrated «92누4987-1» ≠ unlawful := by decide
theorem «92누6747-1_fail» : calibrated «92누6747-1» ≠ unlawful := by decide
theorem «92누6747-2_ok» : calibrated «92누6747-2» = undetermined := by decide
theorem «92누7771-1_ok» : calibrated «92누7771-1» = lawful := by decide
theorem «93누1176-1_fail» : calibrated «93누1176-1» ≠ unlawful := by decide
theorem «93누7211-1_ok» : calibrated «93누7211-1» = lawful := by decide
theorem «94누149-1_ok» : calibrated «94누149-1» = lawful := by decide
theorem «95누9365-1_ok» : calibrated «95누9365-1» = lawful := by decide
theorem «97누4456-2_ok» : calibrated «97누4456-2» = lawful := by decide
theorem «96누14227-1_fail» : calibrated «96누14227-1» ≠ unlawful := by decide
theorem «97누19151-1_ok» : calibrated «97누19151-1» = lawful := by decide
theorem «97누9666-1_ok» : calibrated «97누9666-1» = undetermined := by decide
theorem «97누9666-2_fail» : calibrated «97누9666-2» ≠ unlawful := by decide
theorem «98두16347-1_ok» : calibrated «98두16347-1» = lawful := by decide
theorem «98두16347-2_fail» : calibrated «98두16347-2» ≠ unlawful := by decide
theorem «98두7350-1_ok» : calibrated «98두7350-1» = lawful := by decide
theorem «98두7350-2_fail» : calibrated «98두7350-2» ≠ unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «79누322-1_literal» : literal «79누322-1» = unlawful := by decide
theorem «81누6-2_literal» : literal «81누6-2» = lawful := by decide
theorem «82누339-1_literal» : literal «82누339-1» = lawful := by decide
theorem «82누229-1_literal» : literal «82누229-1» = lawful := by decide
theorem «82누239-1_literal» : literal «82누239-1» = unlawful := by decide
theorem «84누81-1_literal» : literal «84누81-1» = unlawful := by decide
theorem «85누556-1_literal» : literal «85누556-1» = lawful := by decide
theorem «86누897-1_literal» : literal «86누897-1» = lawful := by decide
theorem «86누732-1_literal_fails» : literal «86누732-1» ≠ undetermined := by decide
theorem «87누1238-1_literal» : literal «87누1238-1» = unlawful := by decide
theorem «89누152-2_literal» : literal «89누152-2» = lawful := by decide
theorem «89누8231-1_literal» : literal «89누8231-1» = lawful := by decide
theorem «89누2233-1_literal» : literal «89누2233-1» = lawful := by decide
theorem «90누1472-1_literal» : literal «90누1472-1» = lawful := by decide
theorem «90누3751-2_literal» : literal «90누3751-2» = lawful := by decide
theorem «90누7289-2_literal» : literal «90누7289-2» = unlawful := by decide
theorem «90누6163-1_literal» : literal «90누6163-1» = unlawful := by decide
theorem «91누4133-1_literal_fails» : literal «91누4133-1» ≠ undetermined := by decide
theorem «91누5303-1_literal» : literal «91누5303-1» = lawful := by decide
theorem «92누3120-1_literal» : literal «92누3120-1» = unlawful := by decide
theorem «92누4987-1_literal» : literal «92누4987-1» = unlawful := by decide
theorem «92누6747-1_literal» : literal «92누6747-1» = unlawful := by decide
theorem «92누6747-2_literal_fails» : literal «92누6747-2» ≠ undetermined := by decide
theorem «92누7771-1_literal» : literal «92누7771-1» = lawful := by decide
theorem «93누1176-1_literal» : literal «93누1176-1» = unlawful := by decide
theorem «93누7211-1_literal» : literal «93누7211-1» = lawful := by decide
theorem «94누149-1_literal» : literal «94누149-1» = lawful := by decide
theorem «95누9365-1_literal» : literal «95누9365-1» = lawful := by decide
theorem «97누4456-2_literal» : literal «97누4456-2» = lawful := by decide
theorem «96누14227-1_literal_fails» : literal «96누14227-1» ≠ unlawful := by decide
theorem «97누19151-1_literal» : literal «97누19151-1» = lawful := by decide
theorem «97누9666-1_literal_fails» : literal «97누9666-1» ≠ undetermined := by decide
theorem «97누9666-2_literal_fails» : literal «97누9666-2» ≠ unlawful := by decide
theorem «98두16347-1_literal» : literal «98두16347-1» = lawful := by decide
theorem «98두16347-2_literal_fails» : literal «98두16347-2» ≠ unlawful := by decide
theorem «98두7350-1_literal» : literal «98두7350-1» = lawful := by decide
theorem «98두7350-2_literal_fails» : literal «98두7350-2» ≠ unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("79누322-1", «79누322-1», unlawful),
  ("81누6-2", «81누6-2», lawful),
  ("82누339-1", «82누339-1», lawful),
  ("82누229-1", «82누229-1», lawful),
  ("82누239-1", «82누239-1», unlawful),
  ("84누81-1", «84누81-1», unlawful),
  ("85누556-1", «85누556-1», lawful),
  ("86누897-1", «86누897-1», lawful),
  ("86누732-1", «86누732-1», undetermined),
  ("87누1238-1", «87누1238-1», unlawful),
  ("89누152-2", «89누152-2», lawful),
  ("89누8231-1", «89누8231-1», lawful),
  ("89누2233-1", «89누2233-1», lawful),
  ("90누1472-1", «90누1472-1», lawful),
  ("90누3751-2", «90누3751-2», lawful),
  ("90누7289-2", «90누7289-2», unlawful),
  ("90누6163-1", «90누6163-1», unlawful),
  ("91누4133-1", «91누4133-1», undetermined),
  ("91누5303-1", «91누5303-1», lawful),
  ("92누3120-1", «92누3120-1», unlawful),
  ("92누4987-1", «92누4987-1», unlawful),
  ("92누6747-1", «92누6747-1», unlawful),
  ("92누6747-2", «92누6747-2», undetermined),
  ("92누7771-1", «92누7771-1», lawful),
  ("93누1176-1", «93누1176-1», unlawful),
  ("93누7211-1", «93누7211-1», lawful),
  ("94누149-1", «94누149-1», lawful),
  ("95누9365-1", «95누9365-1», lawful),
  ("97누4456-2", «97누4456-2», lawful),
  ("96누14227-1", «96누14227-1», unlawful),
  ("97누19151-1", «97누19151-1», lawful),
  ("97누9666-1", «97누9666-1», undetermined),
  ("97누9666-2", «97누9666-2», unlawful),
  ("98두16347-1", «98두16347-1», lawful),
  ("98두16347-2", «98두16347-2», unlawful),
  ("98두7350-1", «98두7350-1», lawful),
  ("98두7350-2", «98두7350-2», unlawful)
]

end VJK.CIT.Disposition.Holdout
