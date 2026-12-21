import VerifiedJudgeKr.CIT.Donation

/-!
# 접대비·기부금 손금불산입 보정용 판례 (2000~2014년 선고)

`scripts/cit25/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.Donation.Calibration

open Verdict

/-- 2000두8127-1 (선고 20010529). 원고가 주식을 1주당 1,000원에 양도하였는데 정상가액은 2,473.8원이었다. 주식취득금지 규정 신설 후 8년이 지난 점, 발행회사의 경영 호전, 종전 양도가액(3,650원, 4,200원) 등에 비추어 정상가액보다 낮게 매도할 정당한 사유가 없다고 본 원심을 지지하였다. -/
def «2000두8127-1» : Facts := { date := 19921221, claim := some .nonDeductible, related := some false, mode := some .lowSale, justified := some false, price := some 1000, normal := some 2474 }

/-- 2000두2990-1 (선고 20020412). 원고 백화점은 거래실적이 우수한 회원에게 선물을 증정한다고 입회안내문 등으로 사전에 홍보하고 일정 금액 이상 구매한 회원에게 명절마다 사은품을 지급하였다. 불특정 고객을 상대로 구매의욕을 자극하여 판매를 촉진하기 위한 것이므로 광고선전비라고 본 원심을 지지하여 피고 상고를 기각하였다. -/
def «2000두2990-1» : Facts := { date := 19920217, claim := some .entertainment, gratuitous := some true, recipient := some .publicAtLarge, goodwill := some false }

/-- 2001두1918-1 (선고 20021113). 원고는 사업계획 승인조건에 따라 도로를 개설하여 구청장에게 기부채납하고 그 가액을 법정기부금으로 보아 전액 손금산입하였다. 승인조건 이행이자 분양자 이용편의 제공을 위한 것으로 사업과 직접 관계없이 무상으로 기증한 것이 아니므로 법정기부금이 아니고 수익에 대응하는 필요경비라는 원심을 지지하였다. 사업 무관련성을 정한 시행령 제40조 제1항 제1호도 모법에  -/
def «2001두1918-1» : Facts := { date := 19951215, fyStart := some 19950101, claim := some .notDonation, gratuitous := some true, recipient := some .outsider, bizDirect := some true, donee := some .statutory, mode := some .gift }

/-- 2003두6559-1 (선고 20031212). 원고는 판매촉진비 예산을 편성하고 경쟁이 치열한 지역 대리점의 매출·판매목표 등을 분석하여 판매촉진 목적으로 할인·리베이트와 함께 정품을 지원하였다. 그 경위에 비추어 접대비가 아니라 판매에 직접 관련하여 소요된 판매부대비용이라고 보아 처분이 위법하다는 원심 결론을 지지하였다. 사전약정을 요구한 시행규칙 제4조 제1항은 예시 규정이어서 무효는 아니라고 하였 -/
def «2003두6559-1» : Facts := { date := 19931231, fyStart := some 19930101, claim := some .entertainment, gratuitous := some true, business := some true, recipient := some .businessParty, goodwill := some false, salesDirect := some true }

/-- 2003두247-1 (선고 20040129). 기부금의 귀속시기는 현금주의이므로 타인의 원금·이자채무를 인수한 경우 기부금 해당 여부는 원금과 이자가 각 지급되는 때를 기준으로 판단한다. 비지정기부금에 해당하는 원금채무를 인수하였다고 그 뒤 이자 지급이 자기 채무의 이행이 되어 기부금에서 벗어나는 것은 아니라는 원심을 지지하였다. -/
def «2003두247-1» : Facts := { date := 20040129, claim := some .nonDeductible, gratuitous := some true, donee := some .other, mode := some .gift }

/-- 2003두7804-1 (선고 20040409). 원고는 철강 공급업체로부터 직접 공급을 받기로 하면서 부도난 회사를 인수하고 그 회사의 공급업체에 대한 채무를 대위변제하였다. 사업목적이 다르고 인수가액보다 변제액이 훨씬 크며 인수의 주목적이 공급업체의 채권 회수에 있었으므로 영업권의 대가가 아니고, 공급업체로부터 직접 공급받는 거래관계를 창설하기 위한 것으로서 접대비라는 원심을 지지하였다. -/
def «2003두7804-1» : Facts := { date := 19981221, claim := some .entertainment, business := some true, recipient := some .businessParty, goodwill := some true }

/-- 2005두937-1 (선고 20060112). 취득 전후의 매매실례(1주당 18,000원)와 회계법인 평가(18,794원) 등에 비추어 원고들의 취득가격 1주당 18,000원이 정상적인 거래로 형성된 객관적 교환가치로서 시가라고 본 원심을 지지하여 피고 상고를 기각하였다. 시가로 매입하였으므로 정당한 사유는 판단하지 않았다. -/
def «2005두937-1» : Facts := { date := 19981231, claim := some .nonDeductible, mode := some .highPurchase, outside := some false, price := some 18000, fmv := some 18000 }

/-- 2004두3724-2 (선고 20060908). 제공 상대방이 불특정다수인이 아니라 사업에 관련 있는 자들이고 목적이 사업관계자들과 친목을 두텁게 하여 거래관계의 원활한 진행을 도모하는 데 있다고 보아 접대비 시부인과 부가가치세 과세가 적법하다는 원심을 지지하였다. 시가(대리점 공급가·소비자 판매가) 적용도 적법하다고 하였다. -/
def «2004두3724-2» : Facts := { date := 20060908, claim := some .entertainment, gratuitous := some true, recipient := some .businessParty, goodwill := some true }

/-- 2004두3724-3 (선고 20060908). 접대비로 시부인한 부분은 프로그램 제작 작업일지 등에 기재하지 않고 한식당·일식당·호텔 등 음식점과 주점에서 지출된 금액이고, 연간 건수와 건당 지출액 규모에 비추어 접대비로 과세한 것이 적법하다는 원심을 지지하였다. -/
def «2004두3724-3» : Facts := { date := 20060908, claim := some .entertainment, business := some true, recipient := some .businessParty, ordinary := some .no }

/-- 2005두8924-1 (선고 20071025). 유가증권지수는 유가증권의 개념에 해당하지 않고 선물거래는 정산차액만 수수하므로, 증권거래법이 선물거래를 유가증권 매매거래로 본다고 해도 접대비 한도 계산 기준인 유가증권매각대금에 주가지수선물 매각대금은 포함되지 않는다는 원심을 지지하여 원고 상고를 기각하였다. -/
def «2005두8924-1» : Facts := { date := 20071025, claim := some .entertainment }

/-- 2005두8924-3 (선고 20071025). 유가증권매각대금은 매매수익을 목적으로 하는 거래의 대금만을 뜻하지 않으므로 당일 동일 가격으로 매각한 채권 매각대금도 자기매매 거래로서 유가증권매각대금에 해당한다는 원심을 지지하여 피고 상고를 기각하였다. 이를 수입금액에서 제외하고 한도를 계산한 처분 부분은 위법하다. -/
def «2005두8924-3» : Facts := { date := 20071025, claim := some .entertainment }

/-- 2005두8924-4 (선고 20071025). 투자자문 수수료 명목 금액은 실질적인 투자자문의 대가와, 투자자문회사들이 고객 자금을 동원증권 계좌로 운용하여 거래수수료 수입을 올려 준 데 대한 대가(판매부대비용)로 이루어져 있어 접대비에 포함시킬 수 없다는 원심을 지지하여 피고 상고를 기각하였다. -/
def «2005두8924-4» : Facts := { date := 20071025, claim := some .entertainment, gratuitous := some false, recipient := some .businessParty, salesDirect := some true }

/-- 2006두1098-1 (선고 20080710). 지급 상대방이 사업자가 아닌 지국의 직원들이고, 거래수량이나 거래금액과 관계없이 거래가 있는 모든 지국과 그 직원들에게 이루어졌으며, 지출 의도가 지국 직원들의 노고를 치하하고 사기를 진작하여 친목을 두텁게 함으로써 거래관계를 원활하게 하려는 데 있으므로 접대비라는 원심을 지지하였다. -/
def «2006두1098-1» : Facts := { date := 20080710, claim := some .entertainment, gratuitous := some true, recipient := some .businessParty, goodwill := some true, salesDirect := some false }

/-- 2007두26650-1 (선고 20080710). 원고와 협력업체는 용역대가에서 1인당 일정액을 업무수행경비 명목으로 차감하고 원고가 그 금액을 지출하기로 사전약정하였고, 지출은 휴일·야간근무 시 식대·간식비로 실비를 보전하는 수준이며, 목적은 업무 효율을 높이는 데 있을 뿐 친목 도모에 있지 않다. 사업과 관련하여 지출된 통상적인 비용이고 접대비가 아니라고 하여, 접대비로 보아 처분이 적법하다고 한 원심 -/
def «2007두26650-1» : Facts := { date := 20080710, claim := some .entertainment, gratuitous := some false, business := some true, recipient := some .businessParty, goodwill := some false, ordinary := some .yes }

/-- 2008두7779-2 (선고 20090623). 보전금은 접대·향응·오락·답례 등의 방식으로 지출된 것이 아니고, 거래상대방과 친목을 두텁게 하여 거래관계의 원활한 진행을 도모하기 위한 것이라기보다 외환위기 상황에서 수탁고 격감과 대규모 해지·인출 사태를 막기 위한 불가피한 방편이었으므로 접대비가 아니라고 하여 피고 주장을 배척하였다(원심의 판단누락은 결과에 영향 없음). -/
def «2008두7779-2» : Facts := { date := 20090623, fyStart := some 19980101, claim := some .entertainment, business := some true, recipient := some .businessParty, goodwill := some false }

/-- 2007두10389-3 (선고 20090709). 판촉물제작비 196,691,918원은 원고 발행 월간지 등의 판매와 관련하여 지급하는 사은품·답례품 증정에 따른 지출로서 판매부대비용이라는 원심을 지지하여 피고 상고를 기각하였다. -/
def «2007두10389-3» : Facts := { date := 20090709, fyStart := some 19970101, claim := some .entertainment, salesDirect := some true }

/-- 2007두10389-4 (선고 20090709). 판촉물제작비와 경조화환비를 뺀 나머지는 지출대상이 거래처 등 특정인에게 한정되고 지출내용도 주로 식비·숙박비이므로 접대비라는 원심을 지지하여 원고 상고를 기각하였다. -/
def «2007두10389-4» : Facts := { date := 20090709, fyStart := some 19970101, claim := some .entertainment, recipient := some .businessParty }

/-- 2007두12422-1 (선고 20091112). 기존 대리점이 영업을 중지한 지역의 영업을 추가로 맡기면서 신규시장 개척과 판매촉진을 위하여 사전약정에 따라 인건비·차량비를 현금으로 지원하였고 매출액 대비 비중도 크지 않다. 일반적으로 용인되는 통상적인 것으로서 판매 장려를 목적으로 상대방 사업자에게 지급된 판매부대비용이므로, 접대비로 보아 전부를 한도초과액으로 손금불산입한 부분은 위법하다는 원심을 지지 -/
def «2007두12422-1» : Facts := { date := 20091112, fyStart := some 19990101, claim := some .entertainment, business := some true, recipient := some .businessParty, goodwill := some false, salesDirect := some true, ordinary := some .yes }

/-- 2007두9839-1 (선고 20100225). 설령 정상가액보다 높은 가액으로 매입하였더라도 비상장법인을 인수할 목적으로 실제로는 현금 투자 없이 상호 주식을 교환하는 방법을 택한 사정 등에 비추어 그 취득가액으로 매입한 데 정당한 사유가 있다는 원심을 지지하여 피고 상고를 기각하였다. -/
def «2007두9839-1» : Facts := { date := 20000331, claim := some .nonDeductible, mode := some .highPurchase, justified := some true }

/-- 2007두18000-1 (선고 20100624). 취재비 지급기준상 일일취재비·실비취재비의 최고 한도액인 1건당 30,000원 이하 부분은 취재활동에 통상 소요되는 비용으로서 접대비가 아니라는 원심을 지지하여 피고 상고를 배척하였다. -/
def «2007두18000-1» : Facts := { date := 20100624, fyStart := some 19960101, claim := some .entertainment, business := some true, ordinary := some .yes }

/-- 2007두18000-2 (선고 20100624). 취재활동에 통상 소요되는 비용은 취재의 필요성, 취재원의 수와 성격, 시간, 장소 등에 따라 달라지므로 접대비 해당 여부는 개별적·구체적으로 판단하여야 한다. 취재원이 다수이거나 외국에 있어 30,000원을 넘는 경우가 다수 있었으므로 초과분을 모두 접대비로 단정할 수 없다고 하여 원심을 파기환송하였다. -/
def «2007두18000-2» : Facts := { date := 20100624, fyStart := some 19960101, claim := some .entertainment, business := some true, ordinary := some .unresolved }

/-- 2007두18000-3 (선고 20100624). 모두 사업과 관련 있는 자들과 친목을 두텁게 하여 거래관계의 원활한 진행을 도모하기 위하여 지출된 비용으로서 접대비라는 원심을 지지하였다. -/
def «2007두18000-3» : Facts := { date := 20100624, fyStart := some 19960101, claim := some .entertainment, recipient := some .businessParty, goodwill := some true }

/-- 2007두18000-4 (선고 20100624). 사회통념상 용인할 수 있는 통상의 비용으로서 접대비가 아니라는 원심을 지지하였다. -/
def «2007두18000-4» : Facts := { date := 20100624, fyStart := some 19960101, claim := some .entertainment, recipient := some .businessParty, ordinary := some .yes }

/-- 2007두18000-5 (선고 20100624). 내방객 등이 누구인지 특정할 자료가 없어 거래관계를 맺고 있는 특정인들이라고 보기 어렵고, 선물 지급은 거래관계를 원활하게 하기 위한 것이라기보다 대외적으로 원고를 홍보하여 이미지를 개선하기 위한 것이므로 광고선전비라고 하여, 접대비로 본 원심을 파기하였다. -/
def «2007두18000-5» : Facts := { date := 20100624, fyStart := some 19960101, claim := some .entertainment, gratuitous := some true, recipient := some .publicAtLarge, goodwill := some false }

/-- 2007두18000-6 (선고 20100624). 상패 제작비는 그 성질상 특정인을 위해 지출된 것으로서 접대비로 보아야 한다고 하였다. -/
def «2007두18000-6» : Facts := { date := 20100624, fyStart := some 19960101, claim := some .entertainment, recipient := some .businessParty }

/-- 2007두18000-7 (선고 20100624). 거래처 임직원에게 지급한 경조비는 그들과의 친목을 두텁게 하여 거래관계의 원활한 진행을 도모하기 위하여 무상으로 지출한 비용으로서 접대비라는 원심을 지지하였다. -/
def «2007두18000-7» : Facts := { date := 20100624, fyStart := some 19960101, claim := some .entertainment, gratuitous := some true, recipient := some .businessParty, goodwill := some true }

/-- 2008두15541-4 (선고 20101028). 두 재단은 정부 허가를 받아 설립된 재단으로 정관상 목적에 비추어 시행령 제36조 제1항 제1호 (다)목의 학술연구단체이고, 구체적 학술연구활동 실적이나 수증 단체의 실제 사용처는 요건이 아니므로 지정기부금이라는 원심을 지지하여 피고 상고를 기각하였다. 지정기부금이 아니라고 본 처분 부분은 위법하다. -/
def «2008두15541-4» : Facts := { date := 20101028, claim := some .nonDeductible, gratuitous := some true, recipient := some .outsider, donee := some .designated, mode := some .gift }

/-- 2008두12320-1 (선고 20110127). 쟁점 판매수수료는 후원수당을 공급가액 합계의 35% 범위로 제한한 방문판매법령을 위반하거나 원고의 방판마케팅 플랜상 약정(매출이익의 60%)을 초과하여 임의로 지급한 것으로, 지급경위나 액수에 비추어 판매에 직접 관련하여 정상적으로 소요되는 비용이라 할 수 없어 전액 고정거래처인 판매원들에 대한 접대비라는 원심을 지지하였다. -/
def «2008두12320-1» : Facts := { date := 20110127, claim := some .entertainment, gratuitous := some true, recipient := some .businessParty, salesDirect := some false }

/-- 2010두14329-3 (선고 20120927). 원고는 공사를 수주하기 위하여 원수급인의 요구로 재해 발생 시 자기 비용으로 배상한다는 약정을 하도급계약에 두었고, 그에 따른 사고보상비 지급은 하도급 공사대금과 일정한 대가관계에 있다. 수익과 직접 관련된 비용이고 친목을 두텁게 하여 거래관계의 원활한 진행을 도모하기 위한 접대비가 아니라고 하여, 전부를 접대비 한도초과액으로 손금불산입한 처분이 적법하다고 -/
def «2010두14329-3» : Facts := { date := 20120927, fyStart := some 20050101, claim := some .entertainment, gratuitous := some false, business := some true, recipient := some .businessParty, goodwill := some false }

theorem «2000두8127-1_ok» : calibrated «2000두8127-1» = lawful := by decide
theorem «2000두2990-1_ok» : calibrated «2000두2990-1» = unlawful := by decide
theorem «2001두1918-1_ok» : calibrated «2001두1918-1» = lawful := by decide
theorem «2003두6559-1_ok» : calibrated «2003두6559-1» = unlawful := by decide
theorem «2003두247-1_ok» : calibrated «2003두247-1» = lawful := by decide
theorem «2003두7804-1_ok» : calibrated «2003두7804-1» = lawful := by decide
theorem «2005두937-1_ok» : calibrated «2005두937-1» = unlawful := by decide
theorem «2004두3724-2_ok» : calibrated «2004두3724-2» = lawful := by decide
theorem «2004두3724-3_ok» : calibrated «2004두3724-3» = lawful := by decide
theorem «2005두8924-1_ok» : calibrated «2005두8924-1» = lawful := by decide
theorem «2005두8924-3_fail» : calibrated «2005두8924-3» ≠ unlawful := by decide
theorem «2005두8924-4_ok» : calibrated «2005두8924-4» = unlawful := by decide
theorem «2006두1098-1_ok» : calibrated «2006두1098-1» = lawful := by decide
theorem «2007두26650-1_ok» : calibrated «2007두26650-1» = unlawful := by decide
theorem «2008두7779-2_ok» : calibrated «2008두7779-2» = unlawful := by decide
theorem «2007두10389-3_ok» : calibrated «2007두10389-3» = unlawful := by decide
theorem «2007두10389-4_ok» : calibrated «2007두10389-4» = lawful := by decide
theorem «2007두12422-1_ok» : calibrated «2007두12422-1» = unlawful := by decide
theorem «2007두9839-1_ok» : calibrated «2007두9839-1» = unlawful := by decide
theorem «2007두18000-1_ok» : calibrated «2007두18000-1» = unlawful := by decide
theorem «2007두18000-2_ok» : calibrated «2007두18000-2» = undetermined := by decide
theorem «2007두18000-3_ok» : calibrated «2007두18000-3» = lawful := by decide
theorem «2007두18000-4_ok» : calibrated «2007두18000-4» = unlawful := by decide
theorem «2007두18000-5_ok» : calibrated «2007두18000-5» = unlawful := by decide
theorem «2007두18000-6_ok» : calibrated «2007두18000-6» = lawful := by decide
theorem «2007두18000-7_ok» : calibrated «2007두18000-7» = lawful := by decide
theorem «2008두15541-4_ok» : calibrated «2008두15541-4» = unlawful := by decide
theorem «2008두12320-1_ok» : calibrated «2008두12320-1» = lawful := by decide
theorem «2010두14329-3_ok» : calibrated «2010두14329-3» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2000두8127-1_literal» : literal «2000두8127-1» = lawful := by decide
theorem «2000두2990-1_literal_fails» : literal «2000두2990-1» ≠ unlawful := by decide
theorem «2001두1918-1_literal» : literal «2001두1918-1» = lawful := by decide
theorem «2003두6559-1_literal_fails» : literal «2003두6559-1» ≠ unlawful := by decide
theorem «2003두247-1_literal» : literal «2003두247-1» = lawful := by decide
theorem «2003두7804-1_literal» : literal «2003두7804-1» = lawful := by decide
theorem «2005두937-1_literal» : literal «2005두937-1» = unlawful := by decide
theorem «2004두3724-2_literal» : literal «2004두3724-2» = lawful := by decide
theorem «2004두3724-3_literal» : literal «2004두3724-3» = lawful := by decide
theorem «2005두8924-1_literal» : literal «2005두8924-1» = lawful := by decide
theorem «2005두8924-3_literal_fails» : literal «2005두8924-3» ≠ unlawful := by decide
theorem «2005두8924-4_literal» : literal «2005두8924-4» = unlawful := by decide
theorem «2006두1098-1_literal» : literal «2006두1098-1» = lawful := by decide
theorem «2007두26650-1_literal» : literal «2007두26650-1» = unlawful := by decide
theorem «2008두7779-2_literal_fails» : literal «2008두7779-2» ≠ unlawful := by decide
theorem «2007두10389-3_literal_fails» : literal «2007두10389-3» ≠ unlawful := by decide
theorem «2007두10389-4_literal» : literal «2007두10389-4» = lawful := by decide
theorem «2007두12422-1_literal_fails» : literal «2007두12422-1» ≠ unlawful := by decide
theorem «2007두9839-1_literal» : literal «2007두9839-1» = unlawful := by decide
theorem «2007두18000-1_literal_fails» : literal «2007두18000-1» ≠ unlawful := by decide
theorem «2007두18000-2_literal_fails» : literal «2007두18000-2» ≠ undetermined := by decide
theorem «2007두18000-3_literal» : literal «2007두18000-3» = lawful := by decide
theorem «2007두18000-4_literal_fails» : literal «2007두18000-4» ≠ unlawful := by decide
theorem «2007두18000-5_literal_fails» : literal «2007두18000-5» ≠ unlawful := by decide
theorem «2007두18000-6_literal» : literal «2007두18000-6» = lawful := by decide
theorem «2007두18000-7_literal» : literal «2007두18000-7» = lawful := by decide
theorem «2008두15541-4_literal» : literal «2008두15541-4» = unlawful := by decide
theorem «2008두12320-1_literal» : literal «2008두12320-1» = lawful := by decide
theorem «2010두14329-3_literal» : literal «2010두14329-3» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2000두8127-1", «2000두8127-1», lawful),
  ("2000두2990-1", «2000두2990-1», unlawful),
  ("2001두1918-1", «2001두1918-1», lawful),
  ("2003두6559-1", «2003두6559-1», unlawful),
  ("2003두247-1", «2003두247-1», lawful),
  ("2003두7804-1", «2003두7804-1», lawful),
  ("2005두937-1", «2005두937-1», unlawful),
  ("2004두3724-2", «2004두3724-2», lawful),
  ("2004두3724-3", «2004두3724-3», lawful),
  ("2005두8924-1", «2005두8924-1», lawful),
  ("2005두8924-3", «2005두8924-3», unlawful),
  ("2005두8924-4", «2005두8924-4», unlawful),
  ("2006두1098-1", «2006두1098-1», lawful),
  ("2007두26650-1", «2007두26650-1», unlawful),
  ("2008두7779-2", «2008두7779-2», unlawful),
  ("2007두10389-3", «2007두10389-3», unlawful),
  ("2007두10389-4", «2007두10389-4», lawful),
  ("2007두12422-1", «2007두12422-1», unlawful),
  ("2007두9839-1", «2007두9839-1», unlawful),
  ("2007두18000-1", «2007두18000-1», unlawful),
  ("2007두18000-2", «2007두18000-2», undetermined),
  ("2007두18000-3", «2007두18000-3», lawful),
  ("2007두18000-4", «2007두18000-4», unlawful),
  ("2007두18000-5", «2007두18000-5», unlawful),
  ("2007두18000-6", «2007두18000-6», lawful),
  ("2007두18000-7", «2007두18000-7», lawful),
  ("2008두15541-4", «2008두15541-4», unlawful),
  ("2008두12320-1", «2008두12320-1», lawful),
  ("2010두14329-3", «2010두14329-3», unlawful)
]

end VJK.CIT.Donation.Calibration
