import VerifiedJudgeKr.CIT.AssetCost

/-!
# 법인의 자산 취득가액 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/cit41/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.AssetCost.Validation

open Verdict

/-- 2012두4111-1 (선고 20150115). 피고는 피합병법인(국민카드)이 설정했어야 할 대손충당금 1,266,405,343,264원을 설정하지 않게 한 뒤 합병법인(원고)이 채권을 장부가액으로 승계해 대손충당금을 손금 계상한 것을 실질과세 원칙상 소득신고의 오류·탈루로 보아 2003·2004 사업연도 법인세를 증액하였다. 대법원은 대손충당금은 결산조정사항이어서 피합병법인이 설정하지 않은 이상 합병법 -/
def «2012두4111-1» : Facts := { date := some 20030930, method := some .inKindAsset, basis := some .other, role := some .deduction, acqDate := some 20030930, surtax := some false }

/-- 2012두16084-1 (선고 20150827). 피고는 각 출자전환 당일의 한국증권거래소 종가를 출자전환으로 취득한 주식의 시가로 보아 법인세를 산정하였다. 원심은 거래량이 비정상적으로 적지 않고 출자전환 당시 매매거래가 정지되지 않았으며 꾸준히 시세가 형성된 점 등을 들어 처분이 적법하다고 하였고, 대법원은 채권단 약정에 따른 처분 제한을 참작하더라도 원심 판단이 정당하다고 하였다. 출자전환일의 구체적 -/
def «2012두16084-1» : Facts := { date := some 20060208, method := some .debtSwap, basis := some .fmvAcquired, surtax := some false, fmvShown := some true }

/-- 2016두64722-1 (선고 20170711). 원고는 토지 양도 시 손비로 인정되는 장부가액은 1992. 12. 9. 취득 당시 매입가액이 아니라 2006. 1. 9. 비영리사업회계에서 수익사업회계로 전입될 당시의 시가라고 주장하였다. 원심은 시행규칙 제76조는 구분경리에 관한 것일 뿐이어서 과거 평가차익을 양도 시 손금으로 공제할 수 없다고 하여 이를 배척하였고, 대법원은 이를 정당하다고 하였다(취득 -/
def «2016두64722-1» : Facts := { date := some 19921209, method := some .purchase, basis := some .price, role := some .deduction, acqDate := some 19921209, surtax := some false }

/-- 2017두51983-1 (선고 20220127). 피고는 토지사용기간 만료 시점의 각 건축물의 시가를 감정평가한 금액을 전체 토지사용기간으로 안분한 금액을 법인세 익금에 가산하였다. 원심은 만료 시 시가를 중간이자 공제로 현재가치 할인해 안분해야 한다며 2005~2007 사업연도 법인세 부과처분의 일부를 위법하다고 하였으나, 대법원은 시행령 제72조 제1항 제5호(취득 당시의 시가)에 따라 만료 시 건축물 -/
def «2017두51983-1» : Facts := { date := some 20090203, method := some .other, basis := some .fmvAcquired, role := some .income, surtax := some false, fmvShown := some true }

/-- 2017두51983-3 (선고 20220127). 피고는 원고가 지출한 공항송수관로(1단계) 공사 등 사업비 중 인천광역시 상수도사업본부가 2002. 6. 21. 사업비분담협약에 따라 원고에게 정산하기로 한 부분은 수도시설이용권의 취득가액에 포함되지 않는다고 보아 그 부분 감가상각비를 손금불산입하였다. 원심은 이를 적법하다고 하였고 대법원은 무형고정자산 취득가액 산정에 관한 법리오해가 없다고 하여 지지하였 -/
def «2017두51983-3» : Facts := { date := some 20090203, item := some .cost, role := some .deduction, surtax := some false, taxIncluded := some false, assetExists := some true }

/-- 2017두51983-4 (선고 20220127). 원고가 1995년경부터 1999년경까지 신축한 138동의 가설건축물은 1단계 공항시설의 건설을 위한 것으로서 그 신축비용은 공항시설의 공사를 위하여 지출된 비용이어서 공항시설의 취득가액에 포함될 뿐 독립된 감가상각 대상 자산이 아니라는 원심 판단을 지지하였다(원고 상고기각). 과세관청의 구체적 처분 내용은 판결문에 직접 적혀 있지 않으나 원고 주장을 배척한 -/
def «2017두51983-4» : Facts := { date := some 20090203, method := some .selfMade, item := some .cost, role := some .deduction, surtax := some false, taxIncluded := some true, assetExists := some true }

/-- 2017두51983-8 (선고 20220127). 피고는 원고가 2005·2006 사업연도에 영업외비용으로 손금산입한 명예퇴직금 중 해당 직원의 전체 복무기간 대비 공항 건설 당시 건설본부 근무기간 비율 해당액을 '건설 중인 자산'의 취득가액으로 보아 손금불산입하였다. 원심은 일시적·우발적 위로금이라며 위법하다고 하였으나, 대법원은 건설본부 소속 직원들의 근로의 대가로서 건설공사에 소요된 노무비 또는 기타 -/
def «2017두51983-8» : Facts := { date := some 20090203, method := some .selfMade, item := some .cost, role := some .deduction, surtax := some false, taxIncluded := some true, assetExists := some true }

/-- 2017두51983-9 (선고 20220127). 피고는 2000년경 준공된 남북측 방조제도로·북측 진입도로가 장래 인천광역시에 기부채납될 도시계획시설이므로 그 개설비용은 구축물이 아니라 원고 공항부지에 대한 자본적 지출이라고 보아 감가상각비를 손금불산입하였다. 원심은 기부채납이 사실상 불가능해졌다며 구축물로 보았으나, 대법원은 공유수면 매립을 통한 토지 취득과정에서 공항부지 이용을 위해 개설되어 부지 가 -/
def «2017두51983-9» : Facts := { date := some 20090203, method := some .selfMade, item := some .capex, role := some .deduction, surtax := some false, taxIncluded := some true, assetExists := some true }

/-- 2017두52719-1 (선고 20220127). 피고는 당초 건물 신축가액을 임대차기간(20년)으로 안분해 익금에 산입하였다가 조세심판원 결정에 따라 임대차기간 만료 시점의 건물 시가를 감정평가한 금액을 전체 임대차기간으로 안분한 금액으로 2008·2009 사업연도 법인세를 재산정하였다. 원심은 만료 시 시가를 현재가치로 할인해야 한다며 처분이 위법하다고 하였으나, 대법원은 시행령 제72조 제1항 제6호 -/
def «2017두52719-1» : Facts := { date := some 20100217, method := some .other, basis := some .fmvAcquired, role := some .income, surtax := some false, fmvShown := some true }

/-- 2018두39027-1 (선고 20220127). 원고는 건축물 신축가액을 기간 안분해 신고하였다가 감정평가한 토지사용기간 만료 시 가액을 안분한 금액을 기초로 경정청구를 하였고, 피고는 2013. 9. 6. 그 방식을 받아들이되 금전 토지사용료를 합산해 2008~2012 사업연도 법인세를 다시 산정하고 초과분만 감액하였다(나머지 거부). 원심은 만료 시 시가를 현재가치로 할인해야 한다며 법인세 경정거부처 -/
def «2018두39027-1» : Facts := { date := some 20140220, method := some .other, basis := some .fmvAcquired, role := some .income, surtax := some false, fmvShown := some true }

/-- 2018두54323-2 (선고 20220630). 원고는 2014. 8. 6. 주식을 양도하고 양도금액을 익금에, 양도 당시 장부가액을 손금에 산입해 신고한 뒤 경정청구를 하였고 피고는 이를 거부하였다(당초 신고 유지). 원심은 합병 당시 피합병법인이 적격합병으로 보아 양도손익이 없는 것으로 신고하고 원고도 주식을 피합병법인의 기존 장부가액으로 승계하였으므로, 익금에 산입될 부분은 과세이연된 부분을 포함해 -/
def «2018두54323-2» : Facts := { date := some 20121130, method := some .inKindAsset, basis := some .transferorBook, role := some .deduction, acqDate := some 20121130, surtax := some false, qualified := some true }

/-- 2017두41313-1 (선고 20220825). 원고는 합병 당시 부동산을 339억 447만 3,200원으로 평가해 승계하고 양도금액 390억 원에서 이를 손금에 산입하였다. 피고는 분할과 합병으로 손금에 산입할 장부가액을 높여 법인세를 부당하게 회피하였다고 보아 구 국세기본법 제14조 제3항으로 거래를 재구성해 부동산의 장부가액을 분할 전 용명기업의 장부가액 43억 7,125만 9,150원으로 보고 경 -/
def «2017두41313-1» : Facts := { date := some 20081008, method := some .inKindAsset, basis := some .transferorBook, role := some .deduction, acqDate := some 20081008, surtax := some false, taxValue := some 4371259150, properValue := some 4371259150 }

/-- 2022두60745-2 (선고 20240725). 원고는 사업시행계획인가일(2006. 6. 28.) 기준 감정가액 46,440,094,077원을 취득가액으로 신고했다가 관리처분계획인가일(2007. 12. 27.) 기준 감정가액 57,743,357,440원으로 경정청구하였고, 피고는 신고 시 감정가액이 적정하다며 거부하였다. 조세심판원은 두 감정가액 모두 취득 당시 시가로 볼 수 없다며 관리처분계획인가일 기 -/
def «2022두60745-2» : Facts := { date := some 20140220, method := some .inKindAsset, basis := some .fmvAcquired, role := some .deduction, valuedAt := some 20060628, surtax := some false, fmvShown := some false, taxValue := some 46440094077 }

/-- 2024두56436-2 (선고 20250220). 원고는 2016. 11. 24. 현물출자계약으로 자회사 주식을 출자하고 다른 자회사 주식을 교부받으면서, 취득주식을 상증세법상 보충적 평가액 약 558억 원으로 보아 장부가액 약 756억 원과의 차액 약 198억 원을 처분손실로 손금산입하였다. 피고는 예비적으로 출자주식의 양도금액은 피출자법인의 자본 증가액이자 계약서에서 정한 출자주식 가액(원고 장부가액과 -/
def «2024두56436-2» : Facts := { date := some 20170202, method := some .inKindShare, basis := some .other, role := some .income, surtax := some false, fmvShown := some false, taxValue := some 75600000000 }

theorem «2012두4111-1_ok» : calibrated «2012두4111-1» = unlawful := by decide
theorem «2012두16084-1_ok» : calibrated «2012두16084-1» = lawful := by decide
theorem «2016두64722-1_ok» : calibrated «2016두64722-1» = lawful := by decide
theorem «2017두51983-1_ok» : calibrated «2017두51983-1» = lawful := by decide
theorem «2017두51983-3_fail» : calibrated «2017두51983-3» ≠ lawful := by decide
theorem «2017두51983-4_ok» : calibrated «2017두51983-4» = lawful := by decide
theorem «2017두51983-8_ok» : calibrated «2017두51983-8» = lawful := by decide
theorem «2017두51983-9_ok» : calibrated «2017두51983-9» = lawful := by decide
theorem «2017두52719-1_ok» : calibrated «2017두52719-1» = lawful := by decide
theorem «2018두39027-1_ok» : calibrated «2018두39027-1» = lawful := by decide
theorem «2018두54323-2_ok» : calibrated «2018두54323-2» = lawful := by decide
theorem «2017두41313-1_ok» : calibrated «2017두41313-1» = lawful := by decide
theorem «2022두60745-2_fail» : calibrated «2022두60745-2» ≠ undetermined := by decide
theorem «2024두56436-2_ok» : calibrated «2024두56436-2» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2012두4111-1_literal» : literal «2012두4111-1» = unlawful := by decide
theorem «2012두16084-1_literal» : literal «2012두16084-1» = lawful := by decide
theorem «2016두64722-1_literal» : literal «2016두64722-1» = lawful := by decide
theorem «2017두51983-1_literal» : literal «2017두51983-1» = lawful := by decide
theorem «2017두51983-3_literal_fails» : literal «2017두51983-3» ≠ lawful := by decide
theorem «2017두51983-4_literal» : literal «2017두51983-4» = lawful := by decide
theorem «2017두51983-8_literal» : literal «2017두51983-8» = lawful := by decide
theorem «2017두51983-9_literal» : literal «2017두51983-9» = lawful := by decide
theorem «2017두52719-1_literal» : literal «2017두52719-1» = lawful := by decide
theorem «2018두39027-1_literal» : literal «2018두39027-1» = lawful := by decide
theorem «2018두54323-2_literal» : literal «2018두54323-2» = lawful := by decide
theorem «2017두41313-1_literal_fails» : literal «2017두41313-1» ≠ lawful := by decide
theorem «2022두60745-2_literal_fails» : literal «2022두60745-2» ≠ undetermined := by decide
theorem «2024두56436-2_literal» : literal «2024두56436-2» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2012두4111-1", «2012두4111-1», unlawful),
  ("2012두16084-1", «2012두16084-1», lawful),
  ("2016두64722-1", «2016두64722-1», lawful),
  ("2017두51983-1", «2017두51983-1», lawful),
  ("2017두51983-3", «2017두51983-3», lawful),
  ("2017두51983-4", «2017두51983-4», lawful),
  ("2017두51983-8", «2017두51983-8», lawful),
  ("2017두51983-9", «2017두51983-9», lawful),
  ("2017두52719-1", «2017두52719-1», lawful),
  ("2018두39027-1", «2018두39027-1», lawful),
  ("2018두54323-2", «2018두54323-2», lawful),
  ("2017두41313-1", «2017두41313-1», lawful),
  ("2022두60745-2", «2022두60745-2», undetermined),
  ("2024두56436-2", «2024두56436-2», unlawful)
]

end VJK.CIT.AssetCost.Validation
