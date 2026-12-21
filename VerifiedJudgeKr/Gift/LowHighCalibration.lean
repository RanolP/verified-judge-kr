import VerifiedJudgeKr.Gift.LowHigh

/-!
# 저가양수·고가양도 증여 보정용 판례 (2000~2014년 선고)

`scripts/gift35/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.LowHigh.Calibration

open Verdict

/-- 99두967-2 (선고 20000208). 구 상속세법 제34조의2 제1항은 양도 경위를 참작하도록 규정하지 않으므로, 원래 원고가 출연한 토지를 순교성지 보존을 위해 되돌려받는 것이라는 사정으로 증여의제 적용을 배제할 수 없다. 같은 취지의 원심을 지지하고 상고를 기각했다. 시가·대가 금액은 판결문에 나오지 않는다. -/
def «99두967-2» : Facts := { date := 19920226, direction := some .lowPurchase, related := some true, justifiable := some false, valueEstablished := some true, excluded := some false }

/-- 2000두4408-2 (선고 20020531). 원고의 형들이 1억 2천만 원 차용금 변제에 갈음하여 1993. 9.경 토지 소유권을 이전(대물변제)한 사실을 인정하고, 대물변제 예약에 따른 차액 정산의무가 있다는 원고 주장을 배척한 원심을 지지했다. 정확한 양도일과 시가는 판결문에 없고, price는 대물변제된 차용금 채무액이다. -/
def «2000두4408-2» : Facts := { date := 20020531, direction := some .lowPurchase, price := some 120000000, related := some true }

/-- 2001두6906-1 (선고 20030211). 원고 2가 특수관계인 원고 1에게 부동산을 감정가액의 68%로 양도한 사안에서, 거래가는 정상 교환가격이 아니라 시가로 볼 수 없고 공신력 있는 감정기관의 감정가액을 시가로 하여 현저히 저렴한지 판단해야 한다는 원심을 지지했다. 시행령 제41조 제1항(보충적 평가액의 70%)은 시가를 산정할 수 없을 때만 적용된다. 구체적 금액은 판결문에 없다. -/
def «2001두6906-1» : Facts := { date := 20030211, direction := some .lowPurchase, related := some true, valueEstablished := some true, excluded := some false }

/-- 2001두6906-2 (선고 20030211). 원고 2의 자력·부채상태, 부동산 시가와 담보가치 등에 비추어 부득이 원고 1에게 매도해야 할 사정이 인정되지 않아 경제적 합리성이 없다는 원심 판단을 지지했다. 부당행위계산 부인이나 증여의제 법리오해가 없다고 보았다. -/
def «2001두6906-2» : Facts := { date := 20030211, direction := some .lowPurchase, related := some true, justifiable := some false }

/-- 2003두4447-1 (선고 20041126). 거래 실례가 있는 비상장주식은 그 거래가격을 시가로 보아야 하고 보충적 평가방법에 의할 수 없다. 1995. 3. 20. 비특수관계인 간 주당 7,500원 거래 등에 비추어 양도 당시 시가는 적어도 9,000원의 100/130(약 6,923원) 이상이므로 '현저히 높은 가액'이 아니다. 원심이 10개월 전 특수관계자 간 거래가(7,000원)를 시가로 본 것 -/
def «2003두4447-1» : Facts := { date := 19941206, direction := some .highSale, price := some 9000, excluded := some false, marketValue := some 7500 }

/-- 2004두9494-3 (선고 20051028). 이복형제남매 사이 교환계약으로 원고들이 비상장주식 32.4%와 민·형사 소송 취하를 넘기고 토지를 받은 사안이다. 대가에 금전 환산이 어려운 경영권·소송취하가 포함되어 경위 등 제반 사정을 참작해야 하고, 쌍방 급부가 현저히 균형을 잃었다고 할 수 없어 현저히 저렴한 가액의 양도가 아니라는 원심을 지지하고 피고 상고를 기각했다. 시가·대가 금액은 판결문에  -/
def «2004두9494-3» : Facts := { date := 19920930, direction := some .lowPurchase, related := some true, excluded := some false }

/-- 2009두1617-1 (선고 20110127). 시행령 제19조 제2항 제6호 법인은 양도자 등이 단독으로 또는 친족 등과 함께 30% 이상 출자한 법인을 뜻하고, 양도자 등이 출자하지 않고 친족만 출자한 법인은 해당하지 않는다. 원고가 소외 2 회사 주주가 아니므로 그 감사 소외 1은 특수관계자가 아니라는 원심 결론을 지지했다(이유 설시는 부적절하다고 지적). -/
def «2009두1617-1» : Facts := { date := 20110127, direction := some .lowPurchase, related := some false }

/-- 2009두1617-2 (선고 20110127). 명의수탁자 대신 명의신탁자를 증여자로 보는 것은 동일한 과세원인사실 범위 내이므로, 주식의 실질 보유자가 원고의 부(父) 소외 3이라는 예비적 처분사유 추가는 허용된다. 처분 동일성이 없다며 이를 배척한 원심을 파기환송하여, 부로부터의 저가양수 여부는 환송심에서 심리된다. -/
def «2009두1617-2» : Facts := { date := 20110127, direction := some .lowPurchase, related := some true }

/-- 2011두22075-1 (선고 20111222). 원고가 지엠기획 주식 160,000주를 엠넷미디어(코스닥상장)에 이전하고 신주 451,758주를 받은 사안이다. 증권거래법령에 따른 평가와 외부평가기관 적정의견, 공정한 절차, 이익분여 사정 부재, 엠넷미디어 주가 급등 등을 종합하면 정당한 사유 없는 현저한 고가양도로 볼 수 없다며 처분을 위법하다고 본 원심을 지지했다. 정당한 사유 부존재와 보충적 평가방 -/
def «2011두22075-1» : Facts := { date := 20111222, direction := some .highSale, related := some false, justifiable := some true, valueEstablished := some false, excluded := some false }

/-- 2012두3200-1 (선고 20120614). 원고들이 비특수관계인 폴리비전에 비상장주식을 주당 750,000원에 양도했고 피고는 보충적 평가액 주당 14,676원을 기준으로 고가양도라 보았다(금액은 주당 가액). 원심은 보충적 평가액은 과세가액 산정 규정일 뿐 고가양도 판단 기준이 될 수 없다고 했으나, 대법원은 제60조 제3항에 따른 평가액도 고가양도 판단 기준 시가에 해당한다며 파기환송했다. 거래 -/
def «2012두3200-1» : Facts := { date := 20120614, direction := some .highSale, marketValue := some 14676, price := some 750000, related := some false, valueEstablished := some true, excluded := some false }

/-- 2013두5081-1 (선고 20130823). 원고가 비상장주식 300,000주를 주당 5,000원에 매수해 같은 날 비특수관계인 소외 2에게 주당 10,000원에 양도했다(금액은 주당 가액, 원심이 5,000원을 시가로 인정). 원심은 정당한 사유가 없다고 과세를 적법하다고 했으나, 대법원은 소외 2의 경영 참여와 같은 가격 재매수 약속 가능성, 원고의 대표이사 권한 등에 비추어 양수가 합리적 경제인 -/
def «2013두5081-1» : Facts := { date := 20070302, direction := some .highSale, marketValue := some 5000, price := some 10000, related := some false, valueEstablished := some true, excluded := some false }

/-- 2011두11990-1 (선고 20130912). 원고가 소외 1 등으로부터 호텔 회사 발행주식 전부 80,000주를 10억 원에 양수했다. 시행령상 '사용인'·'출자에 의하여 지배하는 법인의 임원'은 납세의무자(저가양수의 양수자)를 기준으로 판단하므로, 원고가 상대방 지배 법인의 임원이었더라도 상대방이 특수관계자가 되지 않아 처분이 위법하다. 원고가 임원이 아니었다는 원심 판단을 다투는 피고 상고를 더  -/
def «2011두11990-1» : Facts := { date := 20001206, direction := some .lowPurchase, price := some 1000000000, related := some false }

/-- 2011두17226-1 (선고 20130913). 원고가 소외 1 회사 최대주주·대표이사 소외 2로부터 주식 5만 주를 2,500만 원에 양수했고, 피고는 원고가 임원 고용계약을 체결해 소외 2의 사용인이라며 과세했다. 특수관계자인 '사용인'은 납세의무자(양수자)를 기준으로 그의 사용인을 의미하므로 소외 2가 원고의 사용인이 아닌 이상 특수관계자가 아니어서 처분은 위법하다. 원심 이유에 부적절한 점은 있으 -/
def «2011두17226-1» : Facts := { date := 20031110, direction := some .lowPurchase, price := some 25000000, related := some false }

/-- 2012두20915-1 (선고 20140612). 원고들이 경영권과 함께 코스닥상장 주식을 비특수관계인 소외 4에게 주당 6,962원에 장외 양도했고 과세관청은 코스닥 종가 3,783원을 시가로 보아 과세했다(금액은 주당 가액). 경험 있는 대리인을 통한 자유로운 협상, 다른 투자자들이 140억~160억 원을 제시한 사정 등에 비추어 정당한 사유가 없다고 볼 수 없다는 원심을 지지하고 피고 상고를 기각했다 -/
def «2012두20915-1» : Facts := { date := 20070927, direction := some .highSale, marketValue := some 3783, price := some 6962, related := some false, justifiable := some true, valueEstablished := some true, excluded := some false }

/-- 2012두6797-1 (선고 20140926). 원심은 포괄적 교환에서 완전모회사에 시가보다 높게 주식을 양도했다며 제35조 제1항 제2호에 따른 처분을 적법하다고 했으나, 대법원은 포괄적 교환 이익에는 고가양도 규정을 적용할 수 없고 제42조 제1항 제3호(교환차익)를 적용해야 한다며 파기환송했다(2011두23047 참조). 제35조 적용이 배제되는 거래 유형이라는 판단이고 법령상 명시적 적용 제외(공 -/
def «2012두6797-1» : Facts := { date := 20140926, direction := some .highSale, excluded := some false }

theorem «99두967-2_ok» : calibrated «99두967-2» = taxable := by decide
theorem «2000두4408-2_ok» : calibrated «2000두4408-2» = taxable := by decide
theorem «2001두6906-1_ok» : calibrated «2001두6906-1» = taxable := by decide
theorem «2001두6906-2_ok» : calibrated «2001두6906-2» = taxable := by decide
theorem «2003두4447-1_ok» : calibrated «2003두4447-1» = notTaxable := by decide
theorem «2004두9494-3_fail» : calibrated «2004두9494-3» ≠ notTaxable := by decide
theorem «2009두1617-1_fail» : calibrated «2009두1617-1» ≠ notTaxable := by decide
theorem «2009두1617-2_fail» : calibrated «2009두1617-2» ≠ undetermined := by decide
theorem «2011두22075-1_ok» : calibrated «2011두22075-1» = notTaxable := by decide
theorem «2012두3200-1_fail» : calibrated «2012두3200-1» ≠ taxable := by decide
theorem «2013두5081-1_ok» : calibrated «2013두5081-1» = undetermined := by decide
theorem «2011두11990-1_ok» : calibrated «2011두11990-1» = notTaxable := by decide
theorem «2011두17226-1_ok» : calibrated «2011두17226-1» = notTaxable := by decide
theorem «2012두20915-1_ok» : calibrated «2012두20915-1» = notTaxable := by decide
theorem «2012두6797-1_fail» : calibrated «2012두6797-1» ≠ notTaxable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «99두967-2_literal» : literal «99두967-2» = taxable := by decide
theorem «2000두4408-2_literal» : literal «2000두4408-2» = taxable := by decide
theorem «2001두6906-1_literal» : literal «2001두6906-1» = taxable := by decide
theorem «2001두6906-2_literal» : literal «2001두6906-2» = taxable := by decide
theorem «2003두4447-1_literal» : literal «2003두4447-1» = notTaxable := by decide
theorem «2004두9494-3_literal_fails» : literal «2004두9494-3» ≠ notTaxable := by decide
theorem «2009두1617-1_literal_fails» : literal «2009두1617-1» ≠ notTaxable := by decide
theorem «2009두1617-2_literal_fails» : literal «2009두1617-2» ≠ undetermined := by decide
theorem «2011두22075-1_literal» : literal «2011두22075-1» = notTaxable := by decide
theorem «2012두3200-1_literal» : literal «2012두3200-1» = taxable := by decide
theorem «2013두5081-1_literal_fails» : literal «2013두5081-1» ≠ undetermined := by decide
theorem «2011두11990-1_literal» : literal «2011두11990-1» = notTaxable := by decide
theorem «2011두17226-1_literal» : literal «2011두17226-1» = notTaxable := by decide
theorem «2012두20915-1_literal» : literal «2012두20915-1» = notTaxable := by decide
theorem «2012두6797-1_literal_fails» : literal «2012두6797-1» ≠ notTaxable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("99두967-2", «99두967-2», taxable),
  ("2000두4408-2", «2000두4408-2», taxable),
  ("2001두6906-1", «2001두6906-1», taxable),
  ("2001두6906-2", «2001두6906-2», taxable),
  ("2003두4447-1", «2003두4447-1», notTaxable),
  ("2004두9494-3", «2004두9494-3», notTaxable),
  ("2009두1617-1", «2009두1617-1», notTaxable),
  ("2009두1617-2", «2009두1617-2», undetermined),
  ("2011두22075-1", «2011두22075-1», notTaxable),
  ("2012두3200-1", «2012두3200-1», taxable),
  ("2013두5081-1", «2013두5081-1», undetermined),
  ("2011두11990-1", «2011두11990-1», notTaxable),
  ("2011두17226-1", «2011두17226-1», notTaxable),
  ("2012두20915-1", «2012두20915-1», notTaxable),
  ("2012두6797-1", «2012두6797-1», notTaxable)
]

end VJK.Gift.LowHigh.Calibration
