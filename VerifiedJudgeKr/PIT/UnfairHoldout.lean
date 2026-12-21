import VerifiedJudgeKr.PIT.Unfair

/-!
# 소득세법 부당행위계산 부인 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/pit101/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Unfair.Holdout

open Verdict

/-- 84누143-1 (선고 19850820). 원심은 무상사용을 부당행위계산으로 부인한 것 자체는 정당하다고 하면서도, 1979. 8. 10. 이후 실제 사용 면적은 21,634㎡뿐이라고 인정하고, 감정 결과에 따른 1977~1980년 임료 합계 4,383,065원을 기초로 한 세액을 초과하는 부분은 위법하다고 하였다. 대법원은 제주시 소유 임야 임대 실례로 추산한 피고의 임대소득금액을 배척한 원심의  -/
def «84누143-1» : Facts := { date := 19801231, income := some .rental, deal := some .lowProvision, relation := some .other, market := some .proven, relatedFound := some true, unfavorable := some true, free := some true, listed := some false, assessedExceeds := some true, price := some 0, marketValue := some 4383065 }

/-- 85누134-1 (선고 19851224). 대법원은 1979. 2. 18. 임대차계약 후 1980. 6. 30.에야 보증금을 지급받은 이상 그때까지는 결국 무상으로 임대한 셈이어서 조세의 부담을 부당하게 감소시킨 것으로 구 소득세법 제55조 제1항의 부당행위에 해당한다고 본 원심을 정당하다고 하였다. 시행령 규정이 무효라거나 과점주주에의 배당이득 환류를 고려하여 쌍방 세부담을 종합하여야 한다는 주장 -/
def «85누134-1» : Facts := { date := 19801231, lawBefore := some 19811231, income := some .rental, deal := some .lowProvision, relation := some .corpShare, ownHolds := some true, relatedFound := some true, free := some true, listed := some false, price := some 0 }

/-- 85누353-1 (선고 19860624). 대법원은 토지만의 가격이 아닌 경락가격에 지가상승지수를 곱한 금액의 70%를 임대료 없는 보증금으로 볼 근거가 없어 피고의 추계가 합리적이지 않다고 본 원심과, 감정 결과로 과세연도별 임대료 상당액을 인정한 원심을 정당하다고 하였다. 또한 원고가 지상건물 사용수익권을 유보하여 취득한 임대료 중 회사가 증축한 건물 부분 임대료는 임야 무상대여의 대가로 취득한 -/
def «85누353-1» : Facts := { date := 19801231, income := some .rental, deal := some .lowProvision, relation := some .other, market := some .proven, relatedFound := some true, free := some false, listed := some false, assessedExceeds := some true }

/-- 86누13-1 (선고 19860819). 원심은 임야 상태 그대로 시가대로 양도한 것이어서 양도차익이 없다고 보아 처분이 위법하다고 하였다. 대법원은 매매 당시 토지의 현황은 개발제한이 해제되고 일부(598.18평)가 대지화된 상태였고 그 대지 부분 시가가 평당 100,000원임은 원고도 시인하므로, 이를 평당 1,350원에 특수관계 있는 재단에 양도한 것은 조세의 부담을 부당하게 감소시킨 거래행 -/
def «86누13-1» : Facts := { date := 19820703, lawBefore := some 19821221, income := some .transfer, deal := some .lowTransfer, relation := some .corpRep, market := some .proven, relatedFound := some true, unfavorable := some true, listed := some false, assessedExceeds := some false, price := some 1350, marketValue := some 100000, assessedValue := some 100000, unitOnly := true }

/-- 86누863-1 (선고 19870512). 대법원은 토지 임대료와 지상건물 임대료가 반드시 정비례하지 않고 건물 시가표준액은 건물 자체의 요인에도 영향을 받으므로 피고의 계산방식은 합리적인 방법이 아니라고 하였다. 피고의 추계금액이 정상적인 거래에서 형성되는 가격이라고 볼 증거가 없다 하여 그 임대료수입을 전제로 한 부과처분이 위법하다고 본 원심을 정당하다고 하였다. 처분 대상 기간은 1979년도부 -/
def «86누863-1» : Facts := { date := 19841231, income := some .rental, deal := some .lowProvision, relation := some .relative, market := some .notProven, relatedFound := some true, free := some true, listed := some false, price := some 0 }

/-- 87누136-1 (선고 19870526). 원고와 그가 대표이사로 있는 보림실업 주식회사 사이의 토지임대 수입금액을 부인하고 추계하면서 정상적인 거래의 실제거래가격이나 적정거래가격에 의하지 않고 곧바로 국세청 업무지시의 산식으로 산출한 과세처분은 위법하다고 본 원심을 지지하였다. 피고의 상고 기각. 무상인지 저가인지, 금액과 과세기간은 판결문에 없다. -/
def «87누136-1» : Facts := { date := 19870526, income := some .rental, deal := some .lowProvision, relation := some .corpRep, market := some .notProven }

/-- 87누499-1 (선고 19870908). 원고가 특수관계에 있는 소외회사에 무상임대한 것을 부인하고 임료 상당 소득금액을 추계하면서 정상적인 거래의 실지거래가격이나 정상거래가격에 의하지 않고 법률적 구속력이 없고 합리성도 희박한 국세청 업무지시에 의하여, 그것도 1984년도 건물 임대료 수입을 기준으로 산출하여 부과한 처분은 위법하다고 본 원심을 지지하였다. 부가가치세 처분을 다투지 않았다는 사정 -/
def «87누499-1» : Facts := { date := 19870908, income := some .rental, deal := some .lowProvision, relation := some .other, market := some .notProven, free := some true, price := some 0 }

/-- 87누819-1 (선고 19871222). 원고와 특수관계에 있는 대왕산업 주식회사에 대한 토지임대 수입금액을 부인하고 추계하면서 정상적인 거래의 실제거래가격이나 적정거래가격에 의하지 않고 곧바로 국세청 업무지시의 산식으로 산출한 과세처분은 위법하다고 본 원심을 지지하였다. 피고의 상고 기각. 특수관계의 유형, 금액, 과세기간은 판결문에 없다. -/
def «87누819-1» : Facts := { date := 19871222, income := some .rental, deal := some .lowProvision, relation := some .other, market := some .notProven }

/-- 88누5228-1 (선고 19890509). 소외 1이 1983. 2. 22. 아들인 원고 3에게 토지를 양도하고 원고 3이 1983. 9. 13. 타인에게 양도하자 피고는 앞의 양도를 상속세법 제34조 제1항으로 증여의제하고 제55조 제2항을 적용하였다. 대법원은 부인 대상 증여는 실지로 존재하여야 하고 증여의제만으로는 그 조항의 증여가 있었다고 할 수 없다고 하여, 위 양도를 증여로 볼 수 없고  -/
def «88누5228-1» : Facts := { date := 19830913, income := some .transfer, deal := some .giftResale, relation := some .relative, resale := some 19830913 }

/-- 88누5273-1 (선고 19890613). 정상적인 거래인지는 거래 당시를 기준으로 판단하여야 하므로 대금 확정일보다 훨씬 뒤인 1984. 6. 14.자 감정을 기준으로 부당행위계산 해당 여부를 판단한 것을 적법하다고 한 원심에는 잘못이 있다고 하였다. 그러나 토지 양도대금 472,605,000원이 계약일에 가까운 1984. 1. 1. 현재 내무부 시가표준액 566,875,825원보다도 적은 점에  -/
def «88누5273-1» : Facts := { date := 19831222, lawBefore := some 19881231, income := some .transfer, deal := some .lowTransfer, relation := some .corpShare, market := some .proven, ownHolds := some true, unfavorable := some true, assessedExceeds := some false, price := some 1635571290, marketValue := some 2450612300, assessedValue := some 2450612300 }

/-- 88누7071-1 (선고 19890926). 원심은 피고의 임대료 산정방법은 부당하나 감정 결과 1985년 연간 임대료가 306,600,000원으로 피고 산정액보다 많으므로 처분이 결과적으로 적법하다고 하였다. 대법원은 그 감정이 유사토지의 정상 임대차 실례를 전혀 고려하지 않고 토지 시가 3,066,000,000원에 기대수익률 10%를 곱한 것이어서 합리적이고 타당한 방법이라고 보기 어렵다며 채증법 -/
def «88누7071-1» : Facts := { date := 19851231, income := some .rental, deal := some .lowProvision, relation := some .other, market := some .remanded, free := some false }

/-- 88누3987-1 (선고 19891114). 피고가 국세청 예규의 산식만으로 임대료 시가를 계산한 것은 잘못이나, 원심 감정 결과에 의한 귀속연도별 적정 임대가격이 피고가 적용한 임대소득 결정금액을 초과하므로 그 범위 내에서 과세된 처분은 적법하다고 본 원심을 지지하였다. 감정은 입지조건, 이용상황, 토지시가조사표, 기준지가 등을 참작하여 시가를 평가한 뒤 적정 임대료를 산정한 것이어서 경험칙 위배가 -/
def «88누3987-1» : Facts := { date := 19851231, income := some .rental, deal := some .lowProvision, relation := some .corpRep, market := some .proven, unfavorable := some true, free := some false, assessedExceeds := some false }

/-- 91누2731-1 (선고 19911126). 거래가액 81,600,000원은 과세시가표준액 80,260,000원에 가깝고 국민은행 직원 평가액 489,324,000원이나 한국감정원 소급감정가 509,544,000원의 5분의 1에도 미치지 못하여, 지상에 회사 소유 건물이 있는 사정을 고려하더라도 합리적인 경제인이 취할 정상적인 거래가액이라고 볼 수 없다고 한 원심을 지지하였다. 양도가액은 기준시가가  -/
def «91누2731-1» : Facts := { date := 19860623, income := some .transfer, deal := some .lowTransfer, relation := some .other, market := some .proven, relatedFound := some true, unfavorable := some true, assessedExceeds := some false, rational := some false, price := some 81600000, marketValue := some 489324000, assessedValue := some 489324000 }

/-- 91누7637-1 (선고 19920121). 원고가 토지를 특수관계에 있는 소외 회사에 무상으로 사용하게 한 행위는 합리적인 경제인이 취할 정상적인 거래가 될 수 없어 시행령 제111조 제2항 제2호의 부당행위계산에 해당한다고 본 원심을 지지하였다. 임대사례가 없어 가격산정요인을 조사하고 국유재산법·지방재정법상 사용요율, 금리수준 등을 고려하여 부동산 시가에 연간 기대수익률 5%를 적용해 산정한 감정 -/
def «91누7637-1» : Facts := { date := 19920121, income := some .rental, deal := some .lowProvision, relation := some .other, market := some .proven, unfavorable := some true, free := some true, assessedExceeds := some false, rational := some false, price := some 0 }

/-- 92누19675-1 (선고 19930608). 제55조 제1항이 적용되는 경우 양도가액은 시행령 제170조 제8항의 시가로 계산하여야 하고 기준시가에 의할 것이 아니며, 특단의 사정이 없는 한 양도 이전에 그 부동산에 설정된 근저당권의 채권최고액을 시가로 볼 수 없다고 하여 같은 취지의 원심을 지지하고 피고의 상고를 기각하였다. 원고가 피상고인이므로 원심이 처분을 (전부 또는 일부) 위법하다고 본 것으 -/
def «92누19675-1» : Facts := { date := 19930608, income := some .transfer, deal := some .lowTransfer, market := some .notProven }

/-- 95누13296-1 (선고 19970214). 원심은 토지를 건물과 구분 평가하여 양도하였고, 일괄양도라 하더라도 장부상 공사비 414,670,050원과 토지 개별공시지가 468,420,000원의 합계 883,090,050원이 시가이므로 저가양도라고 하였다. 대법원은 여러 자산을 포괄적으로 양도한 경우 전체 거래가격과 시가를 비교하여야 하고, 감정가액·분양금액에 비추어 장부상 공사비는 과다계상 가능성이 -/
def «95누13296-1» : Facts := { date := 19910724, lawBefore := some 19941222, deal := some .lowTransfer, relation := some .other, market := some .remanded, price := some 556630380, assessedValue := some 468420000 }

/-- 95누7406-2 (선고 19970328). 원고는 1991. 3. 30. 소외 회사에 부동산을 1,500,000,000원에 매도하고 1992. 1. 31. 미지급 중도금·잔금 1,400,000,000원을 연 15%, 변제기 1992. 6. 30.의 소비대차로 하였다가 변제기에 이르러 변제기 후의 이자를 받지 않기로 약정하였다. 대법원은 이자나 지연손해금의 추심이 가능한데도 무상대여와 같은 상태로 방 -/
def «95누7406-2» : Facts := { date := 19970328, lawBefore := some 19941222, income := some .otherIncome, deal := some .lowProvision, relation := some .corpShare, ownHolds := some true, free := some true, rational := some false, price := some 0, groupShareBp := some 10000 }

theorem «84누143-1_ok» : calibrated «84누143-1» = unlawful := by decide
theorem «85누134-1_ok» : calibrated «85누134-1» = lawful := by decide
theorem «85누353-1_ok» : calibrated «85누353-1» = unlawful := by decide
theorem «86누13-1_ok» : calibrated «86누13-1» = lawful := by decide
theorem «86누863-1_ok» : calibrated «86누863-1» = unlawful := by decide
theorem «87누136-1_ok» : calibrated «87누136-1» = unlawful := by decide
theorem «87누499-1_ok» : calibrated «87누499-1» = unlawful := by decide
theorem «87누819-1_ok» : calibrated «87누819-1» = unlawful := by decide
theorem «88누5228-1_fail» : calibrated «88누5228-1» ≠ unlawful := by decide
theorem «88누5273-1_ok» : calibrated «88누5273-1» = lawful := by decide
theorem «88누7071-1_ok» : calibrated «88누7071-1» = undetermined := by decide
theorem «88누3987-1_ok» : calibrated «88누3987-1» = lawful := by decide
theorem «91누2731-1_ok» : calibrated «91누2731-1» = lawful := by decide
theorem «91누7637-1_ok» : calibrated «91누7637-1» = lawful := by decide
theorem «92누19675-1_ok» : calibrated «92누19675-1» = unlawful := by decide
theorem «95누13296-1_ok» : calibrated «95누13296-1» = undetermined := by decide
theorem «95누7406-2_ok» : calibrated «95누7406-2» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «84누143-1_literal» : literal «84누143-1» = unlawful := by decide
theorem «85누134-1_literal» : literal «85누134-1» = lawful := by decide
theorem «85누353-1_literal» : literal «85누353-1» = unlawful := by decide
theorem «86누13-1_literal» : literal «86누13-1» = lawful := by decide
theorem «86누863-1_literal» : literal «86누863-1» = unlawful := by decide
theorem «87누136-1_literal» : literal «87누136-1» = unlawful := by decide
theorem «87누499-1_literal» : literal «87누499-1» = unlawful := by decide
theorem «87누819-1_literal» : literal «87누819-1» = unlawful := by decide
theorem «88누5228-1_literal_fails» : literal «88누5228-1» ≠ unlawful := by decide
theorem «88누5273-1_literal» : literal «88누5273-1» = lawful := by decide
theorem «88누7071-1_literal» : literal «88누7071-1» = undetermined := by decide
theorem «88누3987-1_literal» : literal «88누3987-1» = lawful := by decide
theorem «91누2731-1_literal» : literal «91누2731-1» = lawful := by decide
theorem «91누7637-1_literal» : literal «91누7637-1» = lawful := by decide
theorem «92누19675-1_literal» : literal «92누19675-1» = unlawful := by decide
theorem «95누13296-1_literal» : literal «95누13296-1» = undetermined := by decide
theorem «95누7406-2_literal» : literal «95누7406-2» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("84누143-1", «84누143-1», unlawful),
  ("85누134-1", «85누134-1», lawful),
  ("85누353-1", «85누353-1», unlawful),
  ("86누13-1", «86누13-1», lawful),
  ("86누863-1", «86누863-1», unlawful),
  ("87누136-1", «87누136-1», unlawful),
  ("87누499-1", «87누499-1», unlawful),
  ("87누819-1", «87누819-1», unlawful),
  ("88누5228-1", «88누5228-1», unlawful),
  ("88누5273-1", «88누5273-1», lawful),
  ("88누7071-1", «88누7071-1», undetermined),
  ("88누3987-1", «88누3987-1», lawful),
  ("91누2731-1", «91누2731-1», lawful),
  ("91누7637-1", «91누7637-1», lawful),
  ("92누19675-1", «92누19675-1», unlawful),
  ("95누13296-1", «95누13296-1», undetermined),
  ("95누7406-2", «95누7406-2», lawful)
]

end VJK.PIT.Unfair.Holdout
