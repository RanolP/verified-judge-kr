import VerifiedJudgeKr.CIT.Donation

/-!
# 접대비·기부금 손금불산입 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/cit25/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.Donation.Holdout

open Verdict

/-- 79누403-2 (선고 19810210). 상고기각(과세관청 패소). 원고의 1975 사업연도 법 제18조의2 제1항 접대비 등 용인 한도액은 277,051,718원, 실제 지출한 접대비 등 총액은 197,767,869원으로 한도에 미달하는데 피고는 그중 71,792,726원이 시행령 제44조의2의 기밀비 한도 초과액이라 하여 손금부인하였다. 대법원(전원합의체)은 위임규정 없이 신설된 시행령 제44 -/
def «79누403-2» : Facts := { date := 19751231, fyStart := some 19750101, claim := some .entertainment, spent := some 197767869, disallowed := some 71792726 }

/-- 80누289-1 (선고 19810310). 상고기각(납세자 패소). 원고는 1977. 9. 30. 사단법인 강이식 장군 승모회에 봉산사 건축비로 59,000,000원을 기증하였고, 위 사단법인은 자금부족으로 공사를 중단하다가 1978. 7. 25. 시설 일체를 국가에 기증하겠다는 의사표시를 하여 1979. 8. 20. 수증 의사표시가 있었다. 대법원은 위 금원은 원고가 사단법인에 기증한 기부금에 불 -/
def «80누289-1» : Facts := { date := 19770930, fyStart := some 19770101, claim := some .notDonation, gratuitous := some true, recipient := some .outsider, mode := some .gift }

/-- 82누361-1 (선고 19821123). 파기환송. 피고는 1977. 10. 1.~1980. 9. 30. 3개 사업연도 기밀비 합계 369,375,410원 중 시행령 제44조의2 한도 초과액 합계 157,804,705원(78사업연도 69,647,647원, 79사업연도 34,373,941원, 80사업연도 53,783,090원)을 손금부인하고 대표자 상여처분하였다(사건명은 갑종근로소득세 등 부과처분) -/
def «82누361-1» : Facts := { date := 19780930, fyStart := some 19771001, claim := some .entertainment, disallowed := some 157804705 }

/-- 80누527-2 (선고 19830426). 피고 상고 기각(과세관청 패소). 피고는 원고 은행이 6개월을 사업연도로 한다는 이유로 자본금액 최고한도 50억 원의 2분의 1인 25억 원을 기준으로 접대비 용인한도액을 계산하고 초과부분을 익금가산하였다. 대법원은 접대비는 기업체의 영업규모와 비례관계에 있는 필요경비로서 위 규정을 엄격하게 해석하여야 한다며 이를 위법하다고 본 원심을 수긍하였다. 구체적  -/
def «80누527-2» : Facts := { date := 19830426, claim := some .entertainment, months := some 6 }

/-- 80누527-3 (선고 19830426). 피고 상고 기각(과세관청 패소). 원심은 위 금원이 외국영업소에서 고객의 확보 및 유치와 영업활동 확대를 위한 목적으로 지출된 고객의 접대비 또는 필요경비로서 계정과목에 불구하고 해외시장 개척비에 해당하므로, 해외시장 개척비임을 부인하고 일반 기밀비로 취급하여 한도 초과부분을 익금가산한 처분은 위법하다고 하였고 대법원은 이를 수긍하였다. purpose_go -/
def «80누527-3» : Facts := { date := 19830426, claim := some .entertainment, business := some true, recipient := some .businessParty, goodwill := some true }

/-- 84누365-1 (선고 19841211). 원고 패소 부분 파기환송. 원심은 양도약정 당시(1979. 5. 1.) 시가를 629,643,000원으로 보아 2억 원은 현저히 저렴하고 정당한 사유도 없다고 하였다. 대법원은 위 감정가액은 나대지의 경우이고, 국세청 과세시가표준액에 따른 가액 226,750,000원, 지상 건물 일부가 타인 소유인 경우의 감정가액 251,857,200원과 견주면 2억 원이 -/
def «84누365-1» : Facts := { date := 19811231, claim := some .nonDeductible, recipient := some .businessParty, mode := some .lowSale, outside := some false, justified := some true, price := some 200000000 }

/-- 85누379-1 (선고 19860909). 상고기각(과세관청 패소). 원고는 체육진흥성금을 경기도에 무상 기증하였고 경기도는 이를 세입세출예산에 준하여 관리하며 소년체전·전국체전 경비보조금으로 경기도 체육회에 지출하였다. 피고는 실질적 수증자가 경기도 체육회라며 지정기부금으로 보아 과세하였다. 대법원은 기증의 상대방이 지방자치단체인 이상 그 사후의 금품처리방법에 따라 성질이 달라지지 않으므로 전액  -/
def «85누379-1» : Facts := { date := 19860909, claim := some .overLimit, gratuitous := some true, recipient := some .outsider, donee := some .statutory, mode := some .gift }

/-- 86누378-4 (선고 19870414). 피고는 특정인만 제한적으로 초청한 것이라며 접대비로 보아 한도초과액을 익금가산하였다. 원심은 초청대상에 제한을 두지 않고 불특정 다수의 예상고객에게 현지시찰초청장을 보내 응한 사람들의 여비·숙식비를 판매촉진 목적으로 지출한 사실을 인정하여 광고선전비라고 보았고, 대법원은 이를 정당하다고 하여 이 부분 논지를 배척하였다(다른 쟁점 때문에 피고 패소부분 전부가 -/
def «86누378-4» : Facts := { date := 19870414, claim := some .entertainment, business := some true, recipient := some .publicAtLarge, goodwill := some false }

/-- 87누108-1 (선고 19870721). 원심은 매립면허 조건에 따라 기부채납 형식으로 국가에 귀속된 토지·시설의 공사비는 공장부지 취득을 위한 자본적 지출(취득원가)로서 사업과 직접 관련된 비용이므로 법 제18조의 기부금이 아니라고 보아, 이를 손금부인하고 익금가산한 처분이 적법하다고 하였고 대법원은 이를 정당하다고 하였다. 안벽 등 일부가 원고 사업과 관계없이 울산항 이용에만 쓰이더라도 그 부 -/
def «87누108-1» : Facts := { date := 19870721, claim := some .notDonation, business := some true, recipient := some .outsider, bizDirect := some true, mode := some .gift }

/-- 87누245-1 (선고 19870721). 피고는 지정대행업체를 통했다면 부담하지 않았을 대행수수료를 비지정기부금으로 보아 손금부인·익금가산하였다. 대법원은 한국방송광고공사법 시행 전부터 거래해 온 전문 광고대행사에 광고 대행의 대가로 지급한 수수료이고 총 광고비용이 지정대행사를 이용한 다른 광고주보다 현저히 고가도 아니므로, 기업이윤 제고를 위한 상당한 비용이지 시행령 제40조 제1항 제1호(사업 -/
def «87누245-1» : Facts := { date := 19870721, claim := some .nonDeductible, gratuitous := some false, business := some true, recipient := some .businessParty, bizDirect := some true }

/-- 91누9473-1 (선고 19920508). 피고는 위 지출금 중 접대비 한도액을 초과한 금액을 손금부인하였다. 원심은 상대방이 원고 회사(및 계열회사) 영업부 직원 등이고 목적이 상가분양 촉진이며 지급 방법·수액이 사전에 약정된 점에 비추어 능률급 형식의 수수료 또는 분양알선의 대가인 상가분양의 부대비용이지 접대비가 아니라고 하여 처분을 취소하였고, 대법원은 이를 수긍하였다. 지급 기간은 1988. -/
def «91누9473-1» : Facts := { date := 19920508, claim := some .entertainment, gratuitous := some false, business := some true, recipient := some .ownEmployee, goodwill := some false, salesDirect := some true }

/-- 91누11285-1 (선고 19920714). 피고는 신주인수권의 가액(신주 평가액과 주금납입액의 차액)을 시행령 제40조 제1항 제1호의 지정기부금으로 보아 원고가 신고한 1987 사업연도 지정기부금 한도초과액에 합산하여 손금산입을 부인하였고, 원심은 이를 적법하다고 하였다. 대법원은 지정기부금은 법 제18조 제1항의 한도 내에서만 손금산입되고, 무상양도 여부는 양도인이 대가를 수령하는지로 판단하므로 -/
def «91누11285-1» : Facts := { date := 19870907, fyStart := some 19870101, claim := some .overLimit, gratuitous := some true, recipient := some .outsider, donee := some .designated, mode := some .gift }

/-- 92누18320-1 (선고 19930525). 원심은 신공장으로 빨리 이전할 사정만으로는 염가로 급히 매각해야 할 상황이라 볼 수 없고 매수인이 바로 이웃 공장 소유자인 점 등에 비추어 저가양도에 정당한 사유가 없다고 하였고, 대법원은 이를 수긍하였다. 또 저가양도 차액을 기부금으로 규정한 시행령 제40조 제1항 제2호는 무효가 아니고, 손비로 계상하지 않았더라도 차액 상당 수익의 실현과 동시에 그 제 -/
def «92누18320-1» : Facts := { date := 19930525, claim := some .nonDeductible, mode := some .lowSale, justified := some false }

/-- 92누16249-3 (선고 19930914). 원심은 원고가 1981.3.9.경 예식장을 개설하면서 이용 고객이면 누구에게나 특정 기간 개당 20,000원 상당의 벽시계를 개업기념 사은품으로 증정하였고 신문광고에도 그 내용을 넣어 이용고객 확보를 꾀한 사실을 인정하여 시계 구입대금은 접대비라기보다 광고선전비라고 하였고, 대법원은 이를 수긍하여 피고의 상고를 기각하였다. 처분 내용(접대비로 본 것)은 상 -/
def «92누16249-3» : Facts := { date := 19811231, fyStart := some 19810101, claim := some .entertainment, business := some true, recipient := some .publicAtLarge, goodwill := some false }

/-- 96누9164-1 (선고 19970411). 원심은 통신개발연구원 출연금이 법 제18조 제3항 제1호의 국가 또는 지방자치단체에 무상으로 기증하는 금품의 가액이 아니라 제1항의 지정기부금으로서 한도 내에서만 손금산입된다고 보았고, 대법원은 이를 타당하다고 하여 원고의 상고를 기각하였다. 출연이 국가의 권고에 따른 것이라도 국가를 상대방이나 실질적 수혜자로 보아 국가에 대한 기부금처럼 취급할 수 없다고 -/
def «96누9164-1» : Facts := { date := 19970411, claim := some .overLimit, recipient := some .outsider, donee := some .designated, mode := some .gift }

/-- 96누10119-1 (선고 19970725). 원고는 공익사업출연기금으로 계상한 39,100,000,000원의 운용수익금 1990 사업연도분 5,509,000,000원과 1991 사업연도분 5,176,000,000원을 사회복지법인 삼성생명재단에 공익사업재원으로 지급하였다. 원심은 이를 지정기부금으로 보아 한도초과액을 손금불산입한 처분이 적법하다고 하였고, 대법원은 위 출연이 배당이나 그 이자, 신탁자산 -/
def «96누10119-1» : Facts := { date := 19901231, fyStart := some 19900101, claim := some .overLimit, gratuitous := some true, business := some false, recipient := some .outsider, bizDirect := some false, donee := some .designated, mode := some .gift }

/-- 97누14194-2 (선고 19990625). 원심은 원고 은행과 경비원 등 사이에 고용관계가 없고, 지급 방법·수액을 사전 약정 없이 은행이 일방적으로 책정하였으며, 사기 진작과 은행 직원과의 일체감 조성이 의도였고, 용역계약상 추가 용역을 요청할 일도 없었던 점 등에 비추어 지출 목적이 경비원 등과 친목을 두텁게 하여 용역계약에 따른 근무관계를 원활하게 하는 데 있다고 보아 접대비라고 판단하였다.  -/
def «97누14194-2» : Facts := { date := 19891231, fyStart := some 19890101, claim := some .entertainment, gratuitous := some true, business := some true, recipient := some .businessParty, goodwill := some true }

theorem «79누403-2_fail» : calibrated «79누403-2» ≠ unlawful := by decide
theorem «80누289-1_fail» : calibrated «80누289-1» ≠ lawful := by decide
theorem «82누361-1_fail» : calibrated «82누361-1» ≠ undetermined := by decide
theorem «80누527-2_fail» : calibrated «80누527-2» ≠ unlawful := by decide
theorem «80누527-3_fail» : calibrated «80누527-3» ≠ unlawful := by decide
theorem «84누365-1_ok» : calibrated «84누365-1» = unlawful := by decide
theorem «85누379-1_fail» : calibrated «85누379-1» ≠ unlawful := by decide
theorem «86누378-4_ok» : calibrated «86누378-4» = unlawful := by decide
theorem «87누108-1_ok» : calibrated «87누108-1» = lawful := by decide
theorem «87누245-1_ok» : calibrated «87누245-1» = unlawful := by decide
theorem «91누9473-1_ok» : calibrated «91누9473-1» = unlawful := by decide
theorem «91누11285-1_ok» : calibrated «91누11285-1» = lawful := by decide
theorem «92누18320-1_ok» : calibrated «92누18320-1» = lawful := by decide
theorem «92누16249-3_ok» : calibrated «92누16249-3» = unlawful := by decide
theorem «96누9164-1_ok» : calibrated «96누9164-1» = lawful := by decide
theorem «96누10119-1_ok» : calibrated «96누10119-1» = lawful := by decide
theorem «97누14194-2_ok» : calibrated «97누14194-2» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «79누403-2_literal_fails» : literal «79누403-2» ≠ unlawful := by decide
theorem «80누289-1_literal_fails» : literal «80누289-1» ≠ lawful := by decide
theorem «82누361-1_literal_fails» : literal «82누361-1» ≠ undetermined := by decide
theorem «80누527-2_literal_fails» : literal «80누527-2» ≠ unlawful := by decide
theorem «80누527-3_literal_fails» : literal «80누527-3» ≠ unlawful := by decide
theorem «84누365-1_literal» : literal «84누365-1» = unlawful := by decide
theorem «85누379-1_literal_fails» : literal «85누379-1» ≠ unlawful := by decide
theorem «86누378-4_literal_fails» : literal «86누378-4» ≠ unlawful := by decide
theorem «87누108-1_literal» : literal «87누108-1» = lawful := by decide
theorem «87누245-1_literal» : literal «87누245-1» = unlawful := by decide
theorem «91누9473-1_literal» : literal «91누9473-1» = unlawful := by decide
theorem «91누11285-1_literal» : literal «91누11285-1» = lawful := by decide
theorem «92누18320-1_literal» : literal «92누18320-1» = lawful := by decide
theorem «92누16249-3_literal_fails» : literal «92누16249-3» ≠ unlawful := by decide
theorem «96누9164-1_literal» : literal «96누9164-1» = lawful := by decide
theorem «96누10119-1_literal» : literal «96누10119-1» = lawful := by decide
theorem «97누14194-2_literal» : literal «97누14194-2» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("79누403-2", «79누403-2», unlawful),
  ("80누289-1", «80누289-1», lawful),
  ("82누361-1", «82누361-1», undetermined),
  ("80누527-2", «80누527-2», unlawful),
  ("80누527-3", «80누527-3», unlawful),
  ("84누365-1", «84누365-1», unlawful),
  ("85누379-1", «85누379-1», unlawful),
  ("86누378-4", «86누378-4», unlawful),
  ("87누108-1", «87누108-1», lawful),
  ("87누245-1", «87누245-1», unlawful),
  ("91누9473-1", «91누9473-1», unlawful),
  ("91누11285-1", «91누11285-1», lawful),
  ("92누18320-1", «92누18320-1», lawful),
  ("92누16249-3", «92누16249-3», unlawful),
  ("96누9164-1", «96누9164-1», lawful),
  ("96누10119-1", «96누10119-1», lawful),
  ("97누14194-2", «97누14194-2», lawful)
]

end VJK.CIT.Donation.Holdout
