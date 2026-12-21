import VerifiedJudgeKr.Gift.Scope

/-!
# 증여세 과세대상 보정용 판례 (2000~2014년 선고)

`scripts/gift2/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.Scope.Calibration

open Verdict

/-- 2000두1294-1 (선고 20011109). 원고 명의 제1·2부동산은 부모가 매수하여 미성년자인 원고 명의로 등기만 해 둔 명의신탁재산이고 대출도 부친이 주도했으므로, 그 처분대금 등으로 변제된 대출금으로 납부한 경락잔대금 중 427,240,000원은 부모로부터 증여받은 것이라고 본 원심의 사실인정을 수긍하였다. -/
def «2000두1294-1» : Facts := { date := 19950223, gratuitous := some true, civilGift := some true, excluded := some false }

/-- 2000두9731-1 (선고 20011127). 피고는 소외 3이 시가 848,191,269원의 대지·주택을 5억 원에 원고에게 이전한 것을 구 상속세법 제34조의2의 저가양수로 보아 차액에 증여세를 부과하였다. 원심은 조정이 상속인 전원이 참여하지 않아 분할협의 효력이 없다고 보았으나, 대법원은 분할협의는 순차적으로도 이루어질 수 있으므로 상속인들 간 분쟁 경위와 종국적 합의 내용을 심리하여 분할협의  -/
def «2000두9731-1» : Facts := { date := 19960327, civilGift := some false, specificRule := some true }

/-- 2001두10295-1 (선고 20020326). 원고 3이 1992. 12. 31. 증여받은 임야를 1년 이상 지난 1996. 7. 8. 증여자 소외 1에게 반환한 것은 구 상속세법 제29조의2 제1항, 제4항, 제5항에 따라 증여세 부과대상이므로 소외 1에 대한 증여세 부과가 정당하다고 본 원심을 지지하였다. -/
def «2001두10295-1» : Facts := { date := 19960708, gratuitous := some true, civilGift := some true, specificRule := some true, specificMet := some true, excluded := some false }

/-- 2000두4408-2 (선고 20020531). 원고의 형들이 1993. 9.경 차용금 변제에 갈음하여 토지를 이전한 대물변제로 인정하고, 대물변제 예약에 따른 차액 정산의무가 있다는 원고 주장을 배척한 원심을 지지하여 저가양수를 이유로 한 증여세처분을 유지하였다. 무상양도(민법상 증여)는 아니라는 점은 종전 확정판결에서 인정되었다. -/
def «2000두4408-2» : Facts := { date := 19930901, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some true, excluded := some false }

/-- 2002두950-1 (선고 20031023). 소외 1 명의 가등기는 모친 소외 2의 차용금채무 담보가등기로서 1994. 5.경 원고의 대위변제로 피담보채무가 소멸하였는데, 모친이 가등기 본등기를 경료한 후 원고 등에게 이전등기하는 방법으로 증여한 것이고 원고가 소외 1로부터 매수한 것이 아니라고 본 원심을 수긍하였다. -/
def «2002두950-1» : Facts := { date := 20031023, gratuitous := some true, civilGift := some true, excluded := some false }

/-- 2002두950-3 (선고 20031023). 소외 1로의 이전에 대한 모친의 양도소득세와 원고의 증여세는 납세의무자를 달리하는 별개 처분이므로 이중과세가 아니라는 원심을 지지하였다. 다른 세목이 증여세 과세를 배제하지 않는다. -/
def «2002두950-3» : Facts := { date := 20031023, gratuitous := some true, civilGift := some true, excluded := some false }

/-- 2002두11288-2 (선고 20040708). 원심은 제1처분 확정으로 원고의 납부의무가 확정되었고 소외 5가 증여의사로 대납하였다고 보아 처분을 적법하다고 하였다. 대법원은 소외 5가 원고 명의를 도용해 실권주를 인수한 것이어서 실권주 인수대금 증여 자체가 없었고, 회사가 원고에게 별도 의사표시 없이 대납·기장한 경위상 증여의 의사로 증여세 상당액을 증여하였다고 보기 어려우며 오히려 명의도용자로서의  -/
def «2002두11288-2» : Facts := { date := 19960930, civilGift := some false }

/-- 2006두6604-1 (선고 20070222). 소외 1이 자기 명의 또는 명의신탁 주식을 원고들에게 증여한 것으로 인정한 원심을 수긍하고, 주권 미발행 주식은 의사표시만으로 양도되므로 명의개서가 없어도 증여세 과세요건이 충족된다고 하였다. -/
def «2006두6604-1» : Facts := { date := 20070222, gratuitous := some true, civilGift := some true, excluded := some false }

/-- 2006두6604-2 (선고 20070222). 주식 이전으로 일단 증여세 과세요건이 충족된 이상 신고기한 경과 후 소외 1이 주주권확인의 소로 주식을 반환받았더라도 과세요건이 소급하여 소멸하지 않는다고 하였다(반환 특례의 기한 요건 불충족). -/
def «2006두6604-2» : Facts := { date := 20070222, gratuitous := some true, civilGift := some true, specificRule := some true, specificMet := some false, excluded := some false }

/-- 2008두17882-1 (선고 20110428). 우선매수청구권은 재산적 가치 있는 권리로 대주주들에게 보유비율대로 부여된 것인데, 다른 대주주들이 이를 포기하는 등으로 원고 혼자 행사하게 한 것은 원고 보유비율 초과 범위에서 시가와 행사가격 차액을 무상으로 이전한 것이라는 원심을 지지하였다. 상증세법 제2조 제3항의 완전포괄주의 증여개념 도입으로 과세범위가 확대된 점을 근거로 들었다. -/
def «2008두17882-1» : Facts := { date := 20050110, gratuitous := some true, excluded := some false }

/-- 2010두14459-1 (선고 20120614). 제2조의 무상이전 요건과 실질과세원칙에 비추어 제34조 제1항 전단의 보험금수취인은 보험금이 실질적으로 귀속되는 자를 의미하므로, 명목상 수취인인 원고는 납세의무자가 아니라는 원심을 지지하였다. 개정 전 증여의제 규정이 적용되더라도 결론은 같다고 하였다. -/
def «2010두14459-1» : Facts := { date := 20120614, gratuitous := some false, specificRule := some true, specificMet := some false }

/-- 2010두27189-1 (선고 20130124). 원심은 원고 지분이 소외 3을 거쳐 모에게 이전된 것을 제2조 제4항의 하나의 거래로 보아 무상이전(제44조 증여추정)이라 하였다. 대법원은 소외 3 명의 등기는 명의신탁약정에 의한 무효등기이고, 모가 원고의 진정명의회복청구권을 행사하면서 자기 명의로 이전한 것은 특별대리인 없이 한 이해상반행위로 무효이므로, 증여행위가 무효인 이상 증여세 과세대상이 될 수 -/
def «2010두27189-1» : Facts := { date := 20041224, gratuitous := some false, civilGift := some false, specificRule := some true, specificMet := some false }

/-- 2012두14897-1 (선고 20140424). 개정된 법 제4조 제7항은 국세기본법 제13조 제4항에 따라 법인으로 보는 단체만 비영리법인으로 보아 법을 적용하므로, 이에 해당하지 않는 원고 문중은 증여세 납세의무자가 될 수 없어 처분이 위법하다는 원심을 지지하였다. 2014. 1. 1. 개정법(제7항 제2호)은 부칙상 시행 후 증여분부터 적용되어 이 사건에 적용되지 않는다. -/
def «2012두14897-1» : Facts := { date := 20140424, excluded := some true }

theorem «2000두1294-1_ok» : calibrated «2000두1294-1» = lawful := by decide
theorem «2000두9731-1_fail» : calibrated «2000두9731-1» ≠ undetermined := by decide
theorem «2001두10295-1_ok» : calibrated «2001두10295-1» = lawful := by decide
theorem «2000두4408-2_ok» : calibrated «2000두4408-2» = lawful := by decide
theorem «2002두950-1_ok» : calibrated «2002두950-1» = lawful := by decide
theorem «2002두950-3_ok» : calibrated «2002두950-3» = lawful := by decide
theorem «2002두11288-2_ok» : calibrated «2002두11288-2» = unlawful := by decide
theorem «2006두6604-1_ok» : calibrated «2006두6604-1» = lawful := by decide
theorem «2006두6604-2_ok» : calibrated «2006두6604-2» = lawful := by decide
theorem «2008두17882-1_ok» : calibrated «2008두17882-1» = lawful := by decide
theorem «2010두14459-1_ok» : calibrated «2010두14459-1» = unlawful := by decide
theorem «2010두27189-1_ok» : calibrated «2010두27189-1» = unlawful := by decide
theorem «2012두14897-1_ok» : calibrated «2012두14897-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2000두1294-1_literal» : literal «2000두1294-1» = lawful := by decide
theorem «2000두9731-1_literal_fails» : literal «2000두9731-1» ≠ undetermined := by decide
theorem «2001두10295-1_literal» : literal «2001두10295-1» = lawful := by decide
theorem «2000두4408-2_literal» : literal «2000두4408-2» = lawful := by decide
theorem «2002두950-1_literal» : literal «2002두950-1» = lawful := by decide
theorem «2002두950-3_literal» : literal «2002두950-3» = lawful := by decide
theorem «2002두11288-2_literal» : literal «2002두11288-2» = unlawful := by decide
theorem «2006두6604-1_literal» : literal «2006두6604-1» = lawful := by decide
theorem «2006두6604-2_literal» : literal «2006두6604-2» = lawful := by decide
theorem «2008두17882-1_literal» : literal «2008두17882-1» = lawful := by decide
theorem «2010두14459-1_literal» : literal «2010두14459-1» = unlawful := by decide
theorem «2010두27189-1_literal» : literal «2010두27189-1» = unlawful := by decide
theorem «2012두14897-1_literal» : literal «2012두14897-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2000두1294-1", «2000두1294-1», lawful),
  ("2000두9731-1", «2000두9731-1», undetermined),
  ("2001두10295-1", «2001두10295-1», lawful),
  ("2000두4408-2", «2000두4408-2», lawful),
  ("2002두950-1", «2002두950-1», lawful),
  ("2002두950-3", «2002두950-3», lawful),
  ("2002두11288-2", «2002두11288-2», unlawful),
  ("2006두6604-1", «2006두6604-1», lawful),
  ("2006두6604-2", «2006두6604-2», lawful),
  ("2008두17882-1", «2008두17882-1», lawful),
  ("2010두14459-1", «2010두14459-1», unlawful),
  ("2010두27189-1", «2010두27189-1», unlawful),
  ("2012두14897-1", «2012두14897-1», unlawful)
]

end VJK.Gift.Scope.Calibration
