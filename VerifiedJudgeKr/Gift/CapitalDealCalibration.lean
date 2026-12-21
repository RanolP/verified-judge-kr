import VerifiedJudgeKr.Gift.CapitalDeal

/-!
# 자본거래 등에 따른 이익의 증여 보정용 판례 (2000~2014년 선고)

`scripts/gift38/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.CapitalDeal.Calibration

open Verdict

/-- 2003두4249-1 (선고 20031128). 파기환송. 원심은 채무면제액을 총발행주식으로 나누어 소유주식수를 곱한 과세관청의 산정을 정당하다고 보고, 면제 전후 1주당 가액이 모두 부수라는 원고 주장을 배척하였다. 대법원은 '증가된 1주당 가액'은 거래 전후 주식가액을 비교해 산정해야 하고 전후 모두 부수이면 증가분이 없으며, 거래가액만을 주식수로 나누는 것은 허용되지 않는다고 하여 원심을 파기하였다 -/
def «2003두4249-1» : Facts := { date := 19981231, kind := .specificCorp, method := some .transactionShare, corp := some .loss, relation := some true }

/-- 2003두11872-1 (선고 20041111). 상고기각(피고 패소). 2차 유상증자로 회사 순자산가액이 (-)22,849,077,801원에서 (+)27,150,922,199원으로 증가하였으나, 증자주식 1,000만 주 중 4,569,815주에 해당하는 부분은 증자 후에도 순자산가액이 0원에 미달하여 실권주주가 경제적 이익을 얻었다고 할 수 없으므로 과세대상에서 제외되어야 한다는 원심을 지지하였다. 증자 -/
def «2003두11872-1» : Facts := { date := 19981231, kind := .capIncrease, sub := some .highReallot, before := some .neg, after := some .pos, method := some .statutory, relation := some true, negPartTaxed := some true }

/-- 2004두4727-1 (선고 20060922). 원고 상고기각. 주주와 특수관계에 있는 자가 법인 채무를 면제하여 주주가 이익을 얻은 이상 증여의사·증여세 회피목적에 관계없이 구 법 제41조의 과세대상이라는 원심을 지지하였다. 면제 전 1주당 가액을 0원으로 보아 증가한 1주당 가액을 1,924원으로 계산한 것이 정당하다고 하였다. 채무면제일은 판결문에 없다. -/
def «2004두4727-1» : Facts := { date := 19991231, kind := .specificCorp, before := some .neg, after := some .pos, method := some .statutory, relation := some true, negPartTaxed := some false }

/-- 2004두4727-3 (선고 20060922). 피고 상고기각. 면제 전 1주당 가액이 부수이므로 0원으로 보아 증가한 1주당 가액을 1,924원으로만 계산한 원심이 정당하고, 부수의 절대치가 감소한 부분까지 이익으로 보아야 한다는 피고 주장은 받아들이지 않았다. -/
def «2004두4727-3» : Facts := { date := 19991231, kind := .specificCorp, before := some .neg, after := some .pos, method := some .statutory, relation := some true, negPartTaxed := some true }

/-- 2004두4734-1 (선고 20060922). 원고 상고기각. 주주와 특수관계에 있는 자가 법인 채무를 면제하여 주주가 이익을 얻은 이상 증여의사·증여세 회피목적에 관계없이 구 법 제41조의 과세대상이라는 원심을 지지하였다. 면제 전 1주당 가액을 0원으로 보아 증가한 1주당 가액을 674원으로 계산한 것이 정당하다고 하였다. 채무면제일은 판결문에 없다. -/
def «2004두4734-1» : Facts := { date := 19991231, kind := .specificCorp, before := some .neg, after := some .pos, method := some .statutory, relation := some true, negPartTaxed := some false }

/-- 2004두4734-3 (선고 20060922). 피고 상고기각. 면제 전 1주당 가액이 부수이므로 0원으로 보아 증가한 1주당 가액을 674원으로만 계산한 원심이 정당하고, 부수의 절대치가 감소한 부분까지 이익으로 보아야 한다는 피고 주장은 받아들이지 않았다. -/
def «2004두4734-3» : Facts := { date := 19991231, kind := .specificCorp, before := some .neg, after := some .pos, method := some .statutory, relation := some true, negPartTaxed := some true }

/-- 2006두10672-1 (선고 20061207). 파기환송. 원심은 증자가 처음부터 부존재하여 처분이 위법하다고 보았으나, 대법원은 증자가 외관상 정상적으로 이루어졌고 결의부존재확인소송은 증자가 유효함에도 처분 직후 조세부담을 회피하고자 담합하여 제기한 것으로 보기에 충분하다고 하여 원심을 파기하였다. 원고들은 균등한 조건으로 배정받을 수 있는 수를 초과하여 신주를 인수하였다. -/
def «2006두10672-1» : Facts := { date := 20011227, kind := .capIncrease, sub := some .lowDirect, txExists := some true, dispDate := some 20031110 }

/-- 2006두19693-1 (선고 20090319). 전원합의체, 상고기각(피고 패소). 개정 시행령 제31조 제6항은 법인이 얻은 이익을 곧 주주의 이익으로 간주하여 모법 제41조의 취지와 위임범위를 벗어나 무효이고, 이를 소급 적용하게 한 부칙 제6조도 효력이 없어 개정 전 시행령이 적용된다고 하였다. 채무면제 전후 1주당 가액이 모두 부수이므로 증여의제이익이 없다는 원심 결론을 지지하였다. -/
def «2006두19693-1» : Facts := { date := 20020404, kind := .specificCorp, before := some .neg, after := some .neg, method := some .transactionShare, corp := some .loss, relation := some true, lossTwoYears := some true, dispDate := some 20041101 }

/-- 2008두747-1 (선고 20090409). 상고기각(피고 패소). 아버지가 2001. 8. 13.부터 원고들이 최대주주인 특정법인에 금전을 무상대부하였고 피고는 2005. 12. 9. 개정 시행령 제31조 제6항에 따라 증여재산가액을 산정하였다. 본칙이 무효인 이상 부칙 제6조도 효력이 없어 시행 전 완성분에 위 조항을 적용할 수 없다고 하여 처분이 위법하다는 원심 결론을 지지하였다(원심 이유인 소 -/
def «2008두747-1» : Facts := { date := 20031231, kind := .specificCorp, method := some .transactionShare, relation := some true, dispDate := some 20051209 }

/-- 2008두747-2 (선고 20090409). 상고기각(피고 패소). 시행일인 2004. 1. 1. 이후 과세요건 사실이 완성된 분에 대하여도 무효인 시행령 제31조 제6항에 기초한 부과처분은 위법하다는 원심을 지지하였다. 무상대부 기간은 2004. 12. 31.까지이다. -/
def «2008두747-2» : Facts := { date := 20041231, kind := .specificCorp, method := some .transactionShare, relation := some true, dispDate := some 20051209 }

/-- 2007두5110-1 (선고 20090625). 파기환송. 원고가 1999. 6. 14. 제1차 증자와 1999. 7. 30. 제3차 증자에서 실권주를 1주당 10,000원에 인수하였는데, 피고는 각 증자 후의 매매거래가액(1999. 6. 17.~26.)과 제4차 증자 인수가액(1999. 8. 2.)을 증자 전 1주당 평가가액으로 보았다. 대법원은 '증자 전의 1주당 평가가액'은 증자 전 시점 기준 평가 -/
def «2007두5110-1» : Facts := { date := 19990614, kind := .capIncrease, sub := some .lowReallot, method := some .statutory, preBasis := some .afterEvent }

/-- 2007두7949-1 (선고 20090820). 상고기각(원고 패소). 신주인수인이 인수한 주식의 가액은 주금납입 시점을 기준으로 산정해야 하므로 '증자 전의 1주당 평가가액'은 원칙적으로 주금납입일의 전날을 기준으로 그 이전 기간을 대상으로 평가한다고 하여, 이사회결의일 전 기간만을 대상으로 해야 한다는 원고들 주장을 배척한 원심을 지지하였다. 증자일은 판결문에 없다. -/
def «2007두7949-1» : Facts := { date := 20031231, kind := .capIncrease, sub := some .lowDirect, method := some .statutory, preBasis := some .beforeEvent }

/-- 2007두5363-2 (선고 20091126). 파기환송. 원심은 위 시행령 조항이 모법의 위임범위를 넘어 무효여서 증여세 부과처분이 전부 위법하다고 보았으나, 대법원은 산식의 '신주 1주당 인수가액 - 증자 후 1주당 평가가액'은 실권주주가 고가 인수 주주로부터 무상 이전받는 이익과 일치하므로 무효가 아니라고 하여 피고 패소부분을 파기하였다. 다만 신주를 배정받지 못한 자기주식은 증자 전 평가가액·발행 -/
def «2007두5363-2» : Facts := { date := 19971202, kind := .capIncrease, sub := some .highReallot, after := some .pos, method := some .statutory, relation := some true }

/-- 2008두6813-1 (선고 20110414). 파기환송. 아버지가 2003. 12. 29. 원고들이 주주인 법인에 부동산(시가 2,933,829,400원)을 증여하였고, 법인은 이월결손금이 없었으나 2003 사업연도에 1,886,316,736원의 결손금이 발생하였다. 원고들이 증여세를 신고·납부한 뒤 한 경정청구를 피고가 2005. 5. 25. 거부하였다. 원심은 이월결손금만 '결손금'이라고 보아 거부 -/
def «2008두6813-1» : Facts := { date := 20031229, kind := .specificCorp, corp := some .loss, relation := some true, lossTwoYears := some false, carryover := some false, currentLoss := some true, dispDate := some 20050525 }

/-- 2011두18427-1 (선고 20131031). 파기환송. 원심은 합병 평가차익을 모두 합산하여 3억 원 요건을 판단해야 한다고 보았으나, 대법원은 다자간 합병에서도 주가가 과대평가된 합병당사법인별로 대주주 합병차익이 3억 원 이상인지 판단해야 하므로 3억 원에 미달하는 합병당사법인분에는 과세할 수 없다고 하였다. 그 부분의 '합병 후 1주당 평가가액'을 존속법인(소외 1 회사)의 평가가액으로 본 것은  -/
def «2011두18427-1» : Facts := { date := 20031230, kind := .merger, method := some .statutory, gain := some 226417737 }

/-- 2011두18427-2 (선고 20131031). 이 부분 상고이유(분할사업부문 순자산가액을 분할 전 법인 전체 평가액에 장부상 순자산 비율을 곱해 산정해야 한다는 주장)는 배척되었다. 분할사업부문의 순자산가액을 법 제60조 내지 제66조에 따라 평가해 합병 전 1주당 평가가액을 산정한 것이 정당하다는 원심을 지지하였다. 판결 전체는 쟁점 1 때문에 파기환송되었다. -/
def «2011두18427-2» : Facts := { date := 20031230, kind := .merger, method := some .statutory, gain := some 1121652766 }

/-- 2011두18458-1 (선고 20131114). 상고기각(피고 패소). 정기예금 담보제공은 신용을 무상 공여한 용역 제공으로 인한 이익의 증여에 해당하나, 증여재산가액은 구 법 제42조 제1항 제2호, 시행령 제31조의9 제2항 제1호에 따라 유사 상황에서 불특정 다수인 사이에 통상 지급되는 대가인 시가로 산정해야 하고, 제41조의4 제1항 제2호를 유추하여 '대출금액×적정이자율-실제 지급이자'로 산정한 -/
def «2011두18458-1» : Facts := { date := 20091231, kind := .useService, sub := some .free, method := some .otherProvision, relation := some true }

/-- 2011두198-1 (선고 20140227). 파기환송. 주권상장법인이 2005. 4. 16.과 2005. 10. 31. 제3자 배정 방식으로 유상증자하였다. 원심은 괄호규정의 '유가증권의 모집방법'에 간주모집은 포함되지 않는다고 보아 원고들 주장을 배척하였으나, 대법원은 간주모집도 포함된다고 하고 원고들이 간주모집의 방법으로 신주를 배정받았는지를 심리하지 않았다는 이유로 파기하였다. -/
def «2011두198-1» : Facts := { date := 20050416, kind := .capIncrease, sub := some .lowDirect, deemed := some .unresolved, issuerListed := some true }

/-- 2012두25712-1 (선고 20140227). 파기환송. 원고를 포함한 49명이 2007. 5. 4. 코스닥상장법인의 제3자 배정 유상증자에서 1주당 11,500원에 신주를 인수하였다. 원심은 간주모집은 괄호규정에 포함되지 않고 청약 권유가 없으면 간주모집도 아니라고 보았으나, 대법원은 간주모집도 포함되고 간주모집은 청약 권유가 아니라 전매 가능성 기준으로 판단한다고 하여, 간주모집 해당 여부를 심리하 -/
def «2012두25712-1» : Facts := { date := 20070504, kind := .capIncrease, sub := some .lowDirect, deemed := some .unresolved, issuerListed := some true }

/-- 2013두21670-1 (선고 20140313). 상고기각(원고 패소). 원고 등은 주식 양도, 유상증자, 합병이라는 각각의 법률관계를 형성할 의사로 그 형식을 택한 것이어서 유상증자가 합병절차의 일부나 주식의 교환이라고 볼 수 없고 실질과세 원칙에 위배되지 않는다고 하였다. 유가증권발행공시규정에 따라 할인율을 적용해 정한 발행가액(1주당 2,070원)은 '시가'가 아니고, 보호예수 후 발행가액보다 낮게  -/
def «2013두21670-1» : Facts := { date := 20060210, kind := .capIncrease, sub := some .lowDirect, method := some .statutory, shareExchange := some false, issuerListed := some true }

/-- 2011두23047-1 (선고 20140424). 파기환송. 원심은 포괄적 교환으로 완전모회사 신주를 저가 인수한 이익에 제39조 제1항 제1호 (다)목을 적용해 신주 평가액과 인수가액의 차액을 증여이익으로 본 처분이 적법하다고 하였으나, 대법원은 포괄적 교환에는 제35조나 제39조가 아니라 제42조 제1항 제3호를 적용해 교환차익으로 과세해야 한다고 하여 파기하였다. 교환일은 판결문에 없다. -/
def «2011두23047-1» : Facts := { date := 20071231, kind := .capIncrease, sub := some .lowDirect, method := some .statutory, shareExchange := some true }

/-- 2012두6797-1 (선고 20140926). 파기환송. 원심은 포괄적 교환에도 제35조 제1항 제2호를 적용해 양도가액과 시가의 차액을 증여이익으로 과세할 수 있고 제42조 제1항 제3호는 적용할 수 없다고 보았으나, 대법원은 2011두23047 판결을 따라 제42조 제1항 제3호를 적용해야 한다고 하여 파기하였다. 교환일은 판결문에 없다. -/
def «2012두6797-1» : Facts := { date := 20071231, kind := .transfer35, method := some .statutory, shareExchange := some true }

theorem «2003두4249-1_ok» : calibrated «2003두4249-1» = unlawful := by decide
theorem «2003두11872-1_ok» : calibrated «2003두11872-1» = unlawful := by decide
theorem «2004두4727-1_ok» : calibrated «2004두4727-1» = lawful := by decide
theorem «2004두4727-3_ok» : calibrated «2004두4727-3» = unlawful := by decide
theorem «2004두4734-1_ok» : calibrated «2004두4734-1» = lawful := by decide
theorem «2004두4734-3_ok» : calibrated «2004두4734-3» = unlawful := by decide
theorem «2006두10672-1_ok» : calibrated «2006두10672-1» = lawful := by decide
theorem «2006두19693-1_ok» : calibrated «2006두19693-1» = unlawful := by decide
theorem «2008두747-1_ok» : calibrated «2008두747-1» = unlawful := by decide
theorem «2008두747-2_ok» : calibrated «2008두747-2» = unlawful := by decide
theorem «2007두5110-1_ok» : calibrated «2007두5110-1» = unlawful := by decide
theorem «2007두7949-1_ok» : calibrated «2007두7949-1» = lawful := by decide
theorem «2007두5363-2_ok» : calibrated «2007두5363-2» = lawful := by decide
theorem «2008두6813-1_ok» : calibrated «2008두6813-1» = lawful := by decide
theorem «2011두18427-1_ok» : calibrated «2011두18427-1» = unlawful := by decide
theorem «2011두18427-2_ok» : calibrated «2011두18427-2» = lawful := by decide
theorem «2011두18458-1_ok» : calibrated «2011두18458-1» = unlawful := by decide
theorem «2011두198-1_ok» : calibrated «2011두198-1» = undetermined := by decide
theorem «2012두25712-1_ok» : calibrated «2012두25712-1» = undetermined := by decide
theorem «2013두21670-1_ok» : calibrated «2013두21670-1» = lawful := by decide
theorem «2011두23047-1_ok» : calibrated «2011두23047-1» = unlawful := by decide
theorem «2012두6797-1_ok» : calibrated «2012두6797-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2003두4249-1_literal_fails» : literal «2003두4249-1» ≠ unlawful := by decide
theorem «2003두11872-1_literal_fails» : literal «2003두11872-1» ≠ unlawful := by decide
theorem «2004두4727-1_literal» : literal «2004두4727-1» = lawful := by decide
theorem «2004두4727-3_literal_fails» : literal «2004두4727-3» ≠ unlawful := by decide
theorem «2004두4734-1_literal» : literal «2004두4734-1» = lawful := by decide
theorem «2004두4734-3_literal_fails» : literal «2004두4734-3» ≠ unlawful := by decide
theorem «2006두10672-1_literal» : literal «2006두10672-1» = lawful := by decide
theorem «2006두19693-1_literal_fails» : literal «2006두19693-1» ≠ unlawful := by decide
theorem «2008두747-1_literal_fails» : literal «2008두747-1» ≠ unlawful := by decide
theorem «2008두747-2_literal_fails» : literal «2008두747-2» ≠ unlawful := by decide
theorem «2007두5110-1_literal_fails» : literal «2007두5110-1» ≠ unlawful := by decide
theorem «2007두7949-1_literal» : literal «2007두7949-1» = lawful := by decide
theorem «2007두5363-2_literal» : literal «2007두5363-2» = lawful := by decide
theorem «2008두6813-1_literal» : literal «2008두6813-1» = lawful := by decide
theorem «2011두18427-1_literal» : literal «2011두18427-1» = unlawful := by decide
theorem «2011두18427-2_literal» : literal «2011두18427-2» = lawful := by decide
theorem «2011두18458-1_literal» : literal «2011두18458-1» = unlawful := by decide
theorem «2011두198-1_literal_fails» : literal «2011두198-1» ≠ undetermined := by decide
theorem «2012두25712-1_literal_fails» : literal «2012두25712-1» ≠ undetermined := by decide
theorem «2013두21670-1_literal» : literal «2013두21670-1» = lawful := by decide
theorem «2011두23047-1_literal_fails» : literal «2011두23047-1» ≠ unlawful := by decide
theorem «2012두6797-1_literal_fails» : literal «2012두6797-1» ≠ unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2003두4249-1", «2003두4249-1», unlawful),
  ("2003두11872-1", «2003두11872-1», unlawful),
  ("2004두4727-1", «2004두4727-1», lawful),
  ("2004두4727-3", «2004두4727-3», unlawful),
  ("2004두4734-1", «2004두4734-1», lawful),
  ("2004두4734-3", «2004두4734-3», unlawful),
  ("2006두10672-1", «2006두10672-1», lawful),
  ("2006두19693-1", «2006두19693-1», unlawful),
  ("2008두747-1", «2008두747-1», unlawful),
  ("2008두747-2", «2008두747-2», unlawful),
  ("2007두5110-1", «2007두5110-1», unlawful),
  ("2007두7949-1", «2007두7949-1», lawful),
  ("2007두5363-2", «2007두5363-2», lawful),
  ("2008두6813-1", «2008두6813-1», lawful),
  ("2011두18427-1", «2011두18427-1», unlawful),
  ("2011두18427-2", «2011두18427-2», lawful),
  ("2011두18458-1", «2011두18458-1», unlawful),
  ("2011두198-1", «2011두198-1», undetermined),
  ("2012두25712-1", «2012두25712-1», undetermined),
  ("2013두21670-1", «2013두21670-1», lawful),
  ("2011두23047-1", «2011두23047-1», unlawful),
  ("2012두6797-1", «2012두6797-1», unlawful)
]

end VJK.Gift.CapitalDeal.Calibration
