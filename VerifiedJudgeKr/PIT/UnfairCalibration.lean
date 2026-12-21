import VerifiedJudgeKr.PIT.Unfair

/-!
# 소득세법 부당행위계산 부인 보정용 판례 (2000~2014년 선고)

`scripts/pit101/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Unfair.Calibration

open Verdict

/-- 99두1731-1 (선고 20010615). 매매계약일 당시 원고들이 명의수탁자 명의 포함 발행주식의 56.38%를 보유하여 구 시행령 제111조 제1항 제5호의 특수관계자에 해당하고, 실제 양도가액이 소송 중 감정가액(시가)의 51%에 불과하여 합리적인 경제인이 취할 정상적인 거래가액이 아니므로 저가양도라고 본 원심을 지지하였다. 부인 후 양도가액은 기준시가가 아닌 시가(감정가격)로, 양도시기(등기 -/
def «99두1731-1» : Facts := { date := 19890422, lawBefore := some 19891230, income := some .transfer, deal := some .lowTransfer, relation := some .corpShare, market := some .proven, ownHolds := some true, relatedFound := some true, unfavorable := some true, rational := some false, groupShareBp := some 5638 }

/-- 99두11936-1 (선고 20010629). 구 소득세법 제55조 제1항은 부동산소득·사업소득·기타소득·양도소득·산림소득이 있는 거주자만 열거하므로 이자소득이 있는 거주자의 행위·계산은 부인 대상이 아니다. 준소비대차의 변제기 내 약정이율에 의한 돈은 지연손해금(기타소득)이 아니라 이자이므로 면제한 이자에 부당행위계산 부인을 적용할 수 없다고 본 원심을 지지하였다. -/
def «99두11936-1» : Facts := { date := 19941231, lawBefore := some 19941222, income := some .interest, deal := some .lowProvision, relation := some .corpShare, ownHolds := some true, free := some true, groupShareBp := some 10000 }

/-- 2000두1799-2 (선고 20020111). 보증금 시가가 평당 300만 원인 건물 77평을 동생에게 보증금 2,000만 원·월 차임 30만 원에 임대한 것은 저가임대로서 부당행위계산에 해당한다고 본 원심을 지지하였다. 조세회피 목적이나 경제적 손실은 요건이 아니고, 월 차임을 월 2%로 역환산해 공제한 금액을 정상 보증금으로 본 계산도 적법하다고 하였다. -/
def «2000두1799-2» : Facts := { date := 19951231, lawBefore := some 19941222, income := some .rental, deal := some .lowProvision, relation := some .relative, market := some .proven, unfavorable := some true, free := some false }

/-- 2001두4146-1 (선고 20030110). 차남에게 증여할 상당한 이유가 있고 차남도 처분하여 다른 주택을 매입할 사정이 있었으며 양도대금이 원고에게 귀속되었다고 볼 수 없으므로 증여 후 2년 이내 양도는 정상적인 경제행위이고, 구 소득세법 제101조 제2항을 적용해 원고가 직접 양도한 것으로 본 처분은 위법하다는 원심을 지지하였다. -/
def «2001두4146-1» : Facts := { date := 20030110, lawBefore := some 19961230, income := some .transfer, deal := some .giftResale, relation := some .relative, rational := some true, withinPeriod := some true, proceedsToDonee := some true }

/-- 2002두12458-2 (선고 20030513). 부외채무의 존재는 납세의무자가 증명해야 하고 공제되는 부채는 회사가 종국적으로 부담하여 이행할 것이 확실한 채무에 한한다. 지급보증채무·할인어음채무가 그런 채무인지 심리하지 않은 채 전액을 공제하여 주식 가액을 음수로 보고 처분이 위법하다고 한 원심을 심리미진으로 파기환송하였다. 시가는 환송 후 정해진다. -/
def «2002두12458-2» : Facts := { date := 19960719, lawBefore := some 19961231, income := some .transfer, deal := some .lowTransfer, relation := some .other, market := some .remanded, listed := some false, assessedValue := some 28163, unitOnly := true }

/-- 2001두8452-2 (선고 20040227). 증여 후 1달여 만에 협의취득되었고, 원고가 직접 양도하면 증여세를 훨씬 웃도는 양도소득세를 내야 하며, 수용될 것을 알고 있었고, 양도대금이 수증자에게 모두 귀속되었다고 보기 어려우므로 양도소득세를 부당하게 감소시키기 위한 증여라고 본 원심의 결론을 지지하였다. 다만 원심이 양도소득의 실질귀속 여부와 관계없이 부당행위가 성립한다고 전제한 것은 잘못이라고  -/
def «2001두8452-2» : Facts := { date := 20040227, lawBefore := some 19961230, income := some .transfer, deal := some .giftResale, relation := some .relative, relatedFound := some true, withinPeriod := some true, taxReduced := some true, proceedsToDonee := some false }

/-- 2003두10824-1 (선고 20040311). 원고가 1994~1998년 특수관계 법인에 토지를 무상사용하게 한 데 대하여 부당행위계산 부인으로 소득세를 부과하면서, 임대사례가 없어 개별공시지가에 국유재산 사용요율 등 범위 내 연 5% 기대수익률을 곱해 임대소득을 추계한 처분이 적법하다는 원심을 지지하였다. 상증세법상 비율이나 기타소득(지상권) 규정을 적용할 것은 아니라고 하였다. -/
def «2003두10824-1» : Facts := { date := 19981231, lawBefore := some 19941222, income := some .rental, deal := some .lowProvision, relation := some .other, market := some .proven, relatedFound := some true, unfavorable := some true, free := some true, assessedExceeds := some false, price := some 0 }

/-- 2004두1261-1 (선고 20050311). 공동사업장은 1거주자로 보아 사업장별로 소득금액을 계산한 뒤 손익분배비율에 따라 공동사업자별로 나누면 되므로, 원고가 토지 일부를 공동사업자인 동생에게 무상임대한 것으로 보아 소득세법 제41조 제1항을 적용한 처분은 위법하다는 원심을 지지하였다. -/
def «2004두1261-1» : Facts := { date := 20050311, income := some .rental, deal := some .lowProvision, relation := some .relative, relatedFound := some true, free := some true, jointBusiness := some true }

/-- 2003두15287-1 (선고 20050512). 임차인 회사가 자기 비용으로 골프장을 조성한 토지의 적정 임대료는 개발 전 상태 기준 시가로 산정해야 하고, 개발이익을 회사에 귀속시키는 약정은 경제적 합리성을 결한 비정상적 행위가 아니다. 과세관청은 개발 후 상태 기준 기준시가만 주장하고 개발 전 상태의 시가·적정 임대료를 증명하지 않았으므로 처분이 위법하다는 원심을 지지하였다. -/
def «2003두15287-1» : Facts := { date := 20050512, lawBefore := some 19951229, income := some .rental, deal := some .lowProvision, relation := some .other, market := some .notProven, free := some false, rational := some true }

/-- 2003두15287-2 (선고 20050512). 저가양도에 해당하려면 양도가격이 시가보다 낮아야 하고 시가의 증명책임은 과세관청에 있는데, 피고는 양도가액이 (개발 후 상태 기준) 기준시가보다 낮다는 이유만으로 부인하였을 뿐 개발 전 상태 기준 시가를 증명하지 않았고, 개발 전 상태 기준으로 매매대금을 정한 것이 경제적 합리성을 결한 것도 아니므로 처분이 위법하다는 원심을 지지하였다. -/
def «2003두15287-2» : Facts := { date := 20050512, lawBefore := some 19951229, income := some .transfer, deal := some .lowTransfer, relation := some .other, market := some .notProven, rational := some true }

/-- 2009두7462-1 (선고 20090910). 약 6년간 일체의 사용대가를 받지 않았고 회사 경영이 정상화된 뒤에도 받지 않았으며 임료를 받기 위한 노력도 없었으므로, 채권단이 채권 절반을 면제한 사정이 있더라도 1999년 귀속 임대료를 받지 않은 것은 합리적인 경제인의 정상적인 거래가 아니어서 조세부담을 부당하게 감소시킨 것이라고 하여 원심의 결론을 지지하였다(원심의 일부 사실오인은 결과에 영향 없음 -/
def «2009두7462-1» : Facts := { date := 19991231, lawBefore := some 19991231, income := some .rental, deal := some .lowProvision, relation := some .other, unfavorable := some true, free := some true, rational := some false, price := some 0 }

/-- 2007두7505-1 (선고 20090924). 1999~2003년 연 5,000만 원의 지료는 공시지가 대비 수익률 0.57~0.81%로 같은 기간 정기예금이자율(7.5%, 4.2%)보다 현저히 낮아 종합소득세 부담을 부당하게 감소시킨 것으로 인정된다는 원심을 지지하였다. 조세회피 목적이나 경제적 손실은 요건이 아니다. 다만 그 지료는 부동산임대소득이 아니라 기타소득이어서 소득구분 문제로 종합소득세 부 -/
def «2007두7505-1» : Facts := { date := 20031231, lawBefore := some 20021230, income := some .otherIncome, deal := some .lowProvision, relation := some .other, market := some .proven, relatedFound := some true, unfavorable := some true, free := some false, rational := some false, price := some 50000000 }

/-- 2009두4746-1 (선고 20101125). 제4호의 '당해 거주자 및 그와 제1호 내지 제3호에 규정하는 자'는 거주자가 단독으로 또는 친족 등과 함께 주식을 소유한 경우를 뜻하므로, 거주자가 주식을 소유하지 않고 자녀들만 99%를 소유한 법인은 (명의신탁 등 특별한 사정이 없는 한) 특수관계자가 아니다. 특수관계자라고 보아 부인 대상이라고 한 원심을 파기환송하였다. -/
def «2009두4746-1» : Facts := { date := 20101125, lawBefore := some 20021230, income := some .transfer, deal := some .lowTransfer, relation := some .corpShare, ownHolds := some false, relatedFound := some false, groupShareBp := some 9900 }

/-- 2008두4770-1 (선고 20110113). 상장주식의 시가는 양도일 전후 각 2월간 최종시세가액 평균액이고 최대주주 보유 주식은 여기에 할증률을 가산한다. 1주당 시가 4,760원(평균 3,892원+20% 할증)보다 낮은 3,450원에 508,000주를 양도한 것은 경제적 합리성을 무시한 비정상적 거래이므로 처분이 적법하다는 원심을 지지하였다. -/
def «2008두4770-1» : Facts := { date := 20020513, lawBefore := some 20031230, income := some .transfer, deal := some .lowTransfer, relation := some .relative, market := some .proven, relatedFound := some true, unfavorable := some true, listed := some true, assessedExceeds := some false, rational := some false, price := some 1752600000, marketValue := some 2418080000, assessedValue := some 2418080000 }

/-- 2008두9140-1 (선고 20110113). 협회등록법인 주식의 시가는 양도일 전후 각 2개월 기준가격 평균액이고 최대주주 주식은 할증률을 가산한다. 1주당 시가는 11,938원(평균 9,949원+20%)이므로 9,900원에 양도한 것을 저가양도로 본 처분은 적법하다. 보충적 평가방법과 할증은 시가 산정이 어려운 때에만 적용된다고 보아 양도가격을 시가로 본 원심을 파기환송하였다(법리 방향 lawful -/
def «2008두9140-1» : Facts := { date := 20010731, lawBefore := some 20031230, income := some .transfer, deal := some .lowTransfer, relation := some .other, market := some .proven, relatedFound := some true, unfavorable := some true, listed := some true, assessedExceeds := some false, price := some 9900, marketValue := some 11938, assessedValue := some 11938, unitOnly := true }

/-- 2010두4421-1 (선고 20110127). 상장주식의 시가는 전후 2월 평균액에 최대주주 할증을 가산한 금액(대성산업 1주 34,803원, 대구도시가스 22,570원)인데 원고는 당일 종가(27,600원, 17,300원)로 양도하였다. 경영권·지배권 가치가 포함된 주식을 시가보다 현저히 낮게 양도한 것은 합리적인 경제인의 정상적인 거래가 아니어서 구 소득세법 제101조가 적용된다고 보아 원심의 결론 -/
def «2010두4421-1» : Facts := { date := 20010612, lawBefore := some 20031230, income := some .transfer, deal := some .lowTransfer, relation := some .relative, market := some .proven, relatedFound := some true, unfavorable := some true, listed := some true, assessedExceeds := some false, rational := some false, price := some 13515996000, marketValue := some 17043377130 }

/-- 2008두1849-1 (선고 20110513). 비상장주식의 감정가액은 상증세법 시행령 제49조 제1항 제2호가 명시적으로 제외하므로 시가가 아니고, 유찰된 입찰의 액면가액·특수관계자 간 거래가액·유사 상장주식 주가도 시가가 아니어서, 보충적 평가방법으로 평가한 가액을 기준으로 저가양도로 본 처분이 적법하다는 원심을 지지하였다. 거래 후 세무조사로 밝혀진 발행회사의 소득 탈루를 평가에 반영한 것은 거래  -/
def «2008두1849-1» : Facts := { date := 20110513, lawBefore := some 20031230, income := some .transfer, deal := some .lowTransfer, relation := some .relative, market := some .proven, relatedFound := some true, unfavorable := some true, listed := some false, assessedExceeds := some false }

/-- 2010두28328-1 (선고 20120614). 저가양도의 기준인 시가에는 공신력 있는 감정기관의 감정가격이 포함되고 소급감정이라도 같다. 양도 후 건축물 층수·면적 변경 등 사정은 양도 당시 지가 형성에 영향을 미쳤음이 객관적으로 인정되어야 평가에 반영되는데, 이를 심리하지 않고 소급감정 평균액을 시가로 볼 수 없다고 하여 처분을 위법하다고 한 원심을 파기환송하였다. -/
def «2010두28328-1» : Facts := { date := 20060908, lawBefore := some 20070228, income := some .transfer, deal := some .lowTransfer, relation := some .corpRep, market := some .remanded, listed := some false, price := some 5150000000, assessedValue := some 7570827000 }

/-- 2013두13723-1 (선고 20131212). 과세관청은 보충적 평가방법으로 주당 186,244원(소외 3 회사)·384,846원(소외 4 회사)을 시가로 보았으나, 거래가액이 수년간 일정했던 직전 매매사례가액(20,000원·15,000원)이 객관적 교환가치를 반영한 시가이므로 처분 중 이를 기초로 한 정당한 세액을 초과하는 부분은 위법하다는 원심을 지지하였다(피고 상고 기각). 금액은 소외 3 회사  -/
def «2013두13723-1» : Facts := { date := 20090519, lawBefore := some 20091231, income := some .transfer, deal := some .lowTransfer, relation := some .other, market := some .proven, relatedFound := some true, unfavorable := some true, listed := some false, assessedExceeds := some true, price := some 135000000, marketValue := some 360000000, assessedValue := some 3352392000 }

/-- 2013두18438-1 (선고 20140116). 수증자의 증여세(810만 원)와 양도소득세(비과세로 무신고)의 합계가 증여자가 직접 양도할 때의 양도소득세(46,890,663원)보다 적고, 매도대금 2억 5천만 원 중 2억 4,400만 원이 원고 부부 계좌로 이체되었으며 원고가 증여 후에도 주택을 관리·처분하였으므로, 양도소득세를 부당하게 감소시키기 위한 증여로서 양도소득이 실질적으로 원고에게 귀속되어  -/
def «2013두18438-1» : Facts := { date := 20100820, lawBefore := some 20081226, income := some .transfer, deal := some .giftResale, relation := some .relative, relatedFound := some true, withinPeriod := some true, taxReduced := some true, proceedsToDonee := some false, doneeTax := some 8100000, donorTax := some 46890663, giftDate := some 20051207, resale := some 20100820 }

theorem «99두1731-1_ok» : calibrated «99두1731-1» = lawful := by decide
theorem «99두11936-1_ok» : calibrated «99두11936-1» = unlawful := by decide
theorem «2000두1799-2_ok» : calibrated «2000두1799-2» = lawful := by decide
theorem «2001두4146-1_ok» : calibrated «2001두4146-1» = unlawful := by decide
theorem «2002두12458-2_ok» : calibrated «2002두12458-2» = undetermined := by decide
theorem «2001두8452-2_ok» : calibrated «2001두8452-2» = lawful := by decide
theorem «2003두10824-1_ok» : calibrated «2003두10824-1» = lawful := by decide
theorem «2004두1261-1_ok» : calibrated «2004두1261-1» = unlawful := by decide
theorem «2003두15287-1_ok» : calibrated «2003두15287-1» = unlawful := by decide
theorem «2003두15287-2_ok» : calibrated «2003두15287-2» = unlawful := by decide
theorem «2009두7462-1_ok» : calibrated «2009두7462-1» = lawful := by decide
theorem «2007두7505-1_ok» : calibrated «2007두7505-1» = lawful := by decide
theorem «2009두4746-1_ok» : calibrated «2009두4746-1» = unlawful := by decide
theorem «2008두4770-1_ok» : calibrated «2008두4770-1» = lawful := by decide
theorem «2008두9140-1_ok» : calibrated «2008두9140-1» = lawful := by decide
theorem «2010두4421-1_ok» : calibrated «2010두4421-1» = lawful := by decide
theorem «2008두1849-1_ok» : calibrated «2008두1849-1» = lawful := by decide
theorem «2010두28328-1_ok» : calibrated «2010두28328-1» = undetermined := by decide
theorem «2013두13723-1_ok» : calibrated «2013두13723-1» = unlawful := by decide
theorem «2013두18438-1_ok» : calibrated «2013두18438-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «99두1731-1_literal» : literal «99두1731-1» = lawful := by decide
theorem «99두11936-1_literal» : literal «99두11936-1» = unlawful := by decide
theorem «2000두1799-2_literal» : literal «2000두1799-2» = lawful := by decide
theorem «2001두4146-1_literal_fails» : literal «2001두4146-1» ≠ unlawful := by decide
theorem «2002두12458-2_literal» : literal «2002두12458-2» = undetermined := by decide
theorem «2001두8452-2_literal» : literal «2001두8452-2» = lawful := by decide
theorem «2003두10824-1_literal» : literal «2003두10824-1» = lawful := by decide
theorem «2004두1261-1_literal_fails» : literal «2004두1261-1» ≠ unlawful := by decide
theorem «2003두15287-1_literal» : literal «2003두15287-1» = unlawful := by decide
theorem «2003두15287-2_literal» : literal «2003두15287-2» = unlawful := by decide
theorem «2009두7462-1_literal» : literal «2009두7462-1» = lawful := by decide
theorem «2007두7505-1_literal» : literal «2007두7505-1» = lawful := by decide
theorem «2009두4746-1_literal_fails» : literal «2009두4746-1» ≠ unlawful := by decide
theorem «2008두4770-1_literal» : literal «2008두4770-1» = lawful := by decide
theorem «2008두9140-1_literal» : literal «2008두9140-1» = lawful := by decide
theorem «2010두4421-1_literal» : literal «2010두4421-1» = lawful := by decide
theorem «2008두1849-1_literal» : literal «2008두1849-1» = lawful := by decide
theorem «2010두28328-1_literal» : literal «2010두28328-1» = undetermined := by decide
theorem «2013두13723-1_literal» : literal «2013두13723-1» = unlawful := by decide
theorem «2013두18438-1_literal» : literal «2013두18438-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("99두1731-1", «99두1731-1», lawful),
  ("99두11936-1", «99두11936-1», unlawful),
  ("2000두1799-2", «2000두1799-2», lawful),
  ("2001두4146-1", «2001두4146-1», unlawful),
  ("2002두12458-2", «2002두12458-2», undetermined),
  ("2001두8452-2", «2001두8452-2», lawful),
  ("2003두10824-1", «2003두10824-1», lawful),
  ("2004두1261-1", «2004두1261-1», unlawful),
  ("2003두15287-1", «2003두15287-1», unlawful),
  ("2003두15287-2", «2003두15287-2», unlawful),
  ("2009두7462-1", «2009두7462-1», lawful),
  ("2007두7505-1", «2007두7505-1», lawful),
  ("2009두4746-1", «2009두4746-1», unlawful),
  ("2008두4770-1", «2008두4770-1», lawful),
  ("2008두9140-1", «2008두9140-1», lawful),
  ("2010두4421-1", «2010두4421-1», lawful),
  ("2008두1849-1", «2008두1849-1», lawful),
  ("2010두28328-1", «2010두28328-1», undetermined),
  ("2013두13723-1", «2013두13723-1», unlawful),
  ("2013두18438-1", «2013두18438-1», lawful)
]

end VJK.PIT.Unfair.Calibration
