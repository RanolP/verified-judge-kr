import VerifiedJudgeKr.CIT.Timing

/-!
# 손익 귀속시기 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/cit40/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.Timing.Validation

open Verdict

/-- 2012두16299-1 (선고 20151223). 원심은 유동화증권 원리금 상환 후 배당하도록 한 자산유동화계획·정관과 이후 청산·파산 등을 들어 미수배당금 채권이 성숙·확정되지 않았다며 처분을 위법하다고 보았으나, 대법원은 이를 배척했다. 정관 등의 지급 유보는 세법에 우선하는 법률상 제한이 아니므로 배당소득 수입시기는 잉여금처분결의일이고 2002 사업연도 익금 산입이 맞으며, 이후 회수불능은 대손 사유 -/
def «2012두16299-1» : Facts := { date := 20020331, claimedYear := false, item := some .other, fixed := some true, statutory := some true, laterEvent := some true }

/-- 2016두51511-1 (선고 20170322). 과세관청은 만기가 해당 사업연도에 도래하지 않는 ELW의 매도손실을 손금불산입했다. 원심은 매도로 인수가격과 매도가격의 차액만큼 손실이 실현·확정되어 매도 시점 사업연도의 손금이라고 보았고, 대법원은 권리의무확정주의 법리에 따른 정당한 판단이라며 이를 지지했다. -/
def «2016두51511-1» : Facts := { date := 20170322, claimedYear := true, item := some .loss, fixed := some true, statutory := some true, laterEvent := some false }

/-- 2017두38119-1 (선고 20170912). 과세관청은 해제 손실이 해제일이 속하는 2013·2014 사업연도에 귀속된다며 작업진행률로 익금 산입한 당초 사업연도의 경정청구를 거부했다. 대법원은 개정 시행령 제69조 제3항이 해제일과 관계없이 2012. 1. 1. 이후 개시 사업연도에만 적용되어 2009·2010 사업연도에는 적용되지 않는다고 보았다. 또 아파트 분양계약 해제를 해제 연도에 차감하는  -/
def «2017두38119-1» : Facts := { date := 20170912, claimedYear := false, item := some .service, statutory := some false, accounting := some false, laterEvent := some true }

/-- 2016두60201-1 (선고 20170921). 원심은 해제가 2012. 1. 1. 이후 이루어졌으므로 개정 시행령 제69조 제3항에 따라 해제일 사업연도에 차감해야 하고, 원고가 관행상 해제 연도에 차감 신고해 온 특별한 사정도 있다며 거부처분을 적법하다고 보았다. 대법원은 위 조항이 2012. 1. 1. 이후 개시하는 사업연도 분의 과세에만 적용되어 2009 사업연도에는 적용되지 않는다고 보았다. 또 -/
def «2016두60201-1» : Facts := { date := 20170921, claimedYear := false, item := some .service, statutory := some false, accounting := some false, laterEvent := some true }

/-- 2017두169-2 (선고 20171012). 원고는 2002~2006년 기업회계상 비용으로 인식한 주식보상비용을 손금불산입(유보)했고, 2007년 사업양도로 남은 부채가 소멸했다. 원심은 그 부분을 손금불산입(기타)으로 처리해 손금산입을 부인했으나, 대법원은 세무회계상 부채가 아닌 이상 소멸 효과를 부인하고 해당 사업연도에 손금산입하며 부(-)의 유보로 조정해야 한다고 보았다. 그러지 않으면 양도차익 -/
def «2017두169-2» : Facts := { date := 20171012, claimedYear := true, item := some .expense, accounting := some false, laterEvent := some false }

/-- 2014두44847-3 (선고 20171222). 원고들은 신계약비가 지출연도에 전액 손금이라고 주장했다. 대법원은 보험업회계처리준칙의 신계약비 조항이 과세실무상 확고한 관행이고, 보험료 수입시기에 대응하는 수익비용대응 원칙에 맞으며 자의적 조작 가능성도 거의 없다고 보았다. 따라서 이 조항이 구 법인세법 제43조의 '기업회계의 기준이나 관행'에 해당해 납입기간 안분이 타당하다고 한 원심을 지지했다. -/
def «2014두44847-3» : Facts := { date := 20171222, claimedYear := false, item := some .expense, accounting := some true, laterEvent := some false }

/-- 2017두68585-1 (선고 20180228). 과세관청은 이자를 확정적으로 계산할 수 있는 사후정산대상채권 정산일이 속한 사업연도에 지급이자가 귀속된다며 그 이전 사업연도의 경과이자를 손금불산입했다. 원심은 원고가 결산 확정 시 이미 경과한 기간에 대응하는 이자를 합리적으로 계산해 손금으로 계상했으므로 시행령 제70조 제1항 제2호 단서에 따라 해당 사업연도 손금이라고 보았다. 대법원은 이 판단에 권리 -/
def «2017두68585-1» : Facts := { date := 20180228, claimedYear := true, item := some .interest, statutory := some true, accounting := some true, laterEvent := some false }

/-- 2016두51696-1 (선고 20180830). 과세관청은 만기가 해당 사업연도에 도래하지 않는 ELW의 매도손실을 손금불산입했다. 원심은 ELW 매도로 손실이 실현·확정되어 매도 시점 사업연도의 손금이라고 보았고, 대법원은 2016두51511 판결의 법리에 따라 이를 정당하다고 했다. -/
def «2016두51696-1» : Facts := { date := 20180830, claimedYear := true, item := some .loss, fixed := some true, statutory := some true, laterEvent := some false }

/-- 2017두47564-2 (선고 20190909). 대법원은 판매대행 용역이 2009. 8. 24. 매매계약 체결로 완료되어 중개수수료 채권이 확정적으로 발생했으므로 2009 사업연도 익금이라고 본 원심을 지지했다. 2012년의 수수료 감액, 채권양도, 실제 수령액이 일부에 불과하다는 사정은 귀속시기에 영향을 주지 않는다고 했다. -/
def «2017두47564-2» : Facts := { date := 20190909, claimedYear := false, item := some .service, fixed := some true, statutory := some true, laterEvent := some true }

/-- 2018두57490-4 (선고 20200409). 원심은 지체상금 면제액 9,727,000,000원 전부를 2006 사업연도 익금 등으로 본 처분이 적법하다고 했다. 대법원은 지체상금이 약정준공일 다음 날부터 발생하므로 2007. 1. 1. 이후 발생한 지체상금의 면제·포기로 인한 익금 등은 2007 사업연도에 귀속된다고 보았다. 과세관청이 귀속 사업연도를 증명해야 하므로 공사별 약정준공일과 지체상금 발생 -/
def «2018두57490-4» : Facts := { date := 20061231, claimedYear := false, item := some .other, fixed := some false, laterEvent := some false }

/-- 2017두51983-1 (선고 20220127). 과세관청은 만료 시 건축물 시가 감정액을 전체 토지사용기간으로 안분해 2005~2007 사업연도 익금에 가산했다. 원심은 현재가치로 할인한 금액을 안분해야 한다며 처분 일부를 위법하다고 보았다. 대법원은 임대료 지급기간이 1년을 초과하므로 만료 시 시가 자체를 기간 비율로 안분해야 하고, 현재가치 평가는 근거 규정이 없다며 원심을 파기했다. -/
def «2017두51983-1» : Facts := { date := 20220127, claimedYear := false, item := some .rent, statutory := some true, accounting := some false, laterEvent := some false }

/-- 2017두51983-7 (선고 20220127). 원심은 원상회복 가능성 등을 들어 골프장 조성비를 선수임대료로 볼 수 없다며 처분을 위법하다고 했다. 대법원은 조성비가 원고 토지에 대한 자본적 지출로 토지 가치를 현실적으로 증가시켰고, 그 증가는 공사 완료 시 이미 이루어졌다고 보았다. 예외적 원상회복 가능성만으로 미실현이라 볼 수 없으므로 공사 완료 무렵 임대료를 미리 받은 것이라며 원심을 파기했다. -/
def «2017두51983-7» : Facts := { date := 20220127, claimedYear := false, item := some .rent, fixed := some true, laterEvent := some false }

/-- 2017두52719-1 (선고 20220127). 과세관청은 만료 시 건물 시가 감정액을 전체 임대차기간으로 안분해 2008·2009 사업연도 익금에 추가했다. 원심은 현재가치로 할인한 금액을 기준으로 해야 한다며 처분을 위법하다고 보았다. 대법원은 시행령 제71조 제1항 단서에 따라 만료 시 시가 자체를 안분해야 하고, 현재가치 평가 근거 규정이 없다며 원심을 파기했다. -/
def «2017두52719-1» : Facts := { date := 20220127, claimedYear := false, item := some .rent, statutory := some true, accounting := some false, laterEvent := some false }

/-- 2018두39027-1 (선고 20220127). 과세관청은 만료 시 건축물 시가를 기간안분한 금액에 금전 토지사용료를 더해 각 사업연도 임대료를 계산하고 나머지 경정청구를 거부했다. 원심은 현재가치 할인 기준으로 거부처분 일부를 위법하다고 보았다. 대법원은 명목 시가 자체를 기간 비율로 안분해야 한다며 법인세 경정거부 부분을 파기했다. -/
def «2018두39027-1» : Facts := { date := 20220127, claimedYear := false, item := some .rent, statutory := some true, accounting := some false, laterEvent := some false }

/-- 2022두47629-1 (선고 20241120). 과세관청은 선행 대법원판결(2014. 4. 24.)로 수용보상금이 확정되었다며 2014 사업연도 익금에 산입했고, 원심은 이를 적법하다고 했다. 대법원은 원고가 2010. 7. 19. 가집행선고부 판결에 따라 공탁금을 실제로 수령한 이상 그때 소득의 실현가능성이 상당히 높은 정도로 성숙·확정되었다고 보았다. 따라서 2010 사업연도 익금이라며 원심을 파기했 -/
def «2022두47629-1» : Facts := { date := 20241120, claimedYear := false, item := some .realEstate, fixed := some false, laterEvent := some true }

/-- 2022두42020-2 (선고 20260812). 대법원은 약정 이자지급일이 속하는 2015 사업연도에 이자수익의 실현가능성이 상당히 높은 정도로 성숙·확정되었다고 본 원심을 지지했다. 선주사의 경영악화는 회수불능 확정 시 대손 사유일 뿐 귀속시기를 바꾸지 못한다고 했다. -/
def «2022두42020-2» : Facts := { date := 20260812, claimedYear := false, item := some .interest, fixed := some true, statutory := some true, laterEvent := some false }

/-- 2026두30077-6 (선고 20260902). 원고는 연부이자가 기타소득이므로 지급받은 날이 귀속시기라고 주장했다. 대법원은 연부이자가 구 소득세법 제16조 제1항 제12호의 이자소득이고, 귀속시기는 시행령 제70조 제1항 제1호 등에 따라 약정 상환일이라는 원심 판단 부분은 정당하다고 보았다. -/
def «2026두30077-6» : Facts := { date := 20260902, claimedYear := false, item := some .interest, fixed := some true, statutory := some true, laterEvent := some false }

/-- 2026두30077-7 (선고 20260902). 원심은 계약 해제로 연부이자 소득이 실현되지 않는 것으로 확정되었다는 주장을 배척하고 처분을 적법하다고 했다. 대법원은 연부이자 약정이 매매계약 존속을 전제로 한 부수적 합의일 여지가 있다고 보았다. 해제로 약정이 소급 실효되면 특별한 사정이 없는 한 소득이 실현되지 않은 것으로 확정되어 과세할 수 없다는 것이다. 해제의 적법성과 그 영향을 심리하지 않은  -/
def «2026두30077-7» : Facts := { date := 20260902, claimedYear := false, item := some .interest, fixed := some true, statutory := some true, laterEvent := some true }

theorem «2012두16299-1_ok» : calibrated «2012두16299-1» = lawful := by decide
theorem «2016두51511-1_ok» : calibrated «2016두51511-1» = unlawful := by decide
theorem «2017두38119-1_ok» : calibrated «2017두38119-1» = unlawful := by decide
theorem «2016두60201-1_ok» : calibrated «2016두60201-1» = unlawful := by decide
theorem «2017두169-2_fail» : calibrated «2017두169-2» ≠ unlawful := by decide
theorem «2014두44847-3_fail» : calibrated «2014두44847-3» ≠ lawful := by decide
theorem «2017두68585-1_ok» : calibrated «2017두68585-1» = unlawful := by decide
theorem «2016두51696-1_ok» : calibrated «2016두51696-1» = unlawful := by decide
theorem «2017두47564-2_ok» : calibrated «2017두47564-2» = lawful := by decide
theorem «2018두57490-4_ok» : calibrated «2018두57490-4» = unlawful := by decide
theorem «2017두51983-1_ok» : calibrated «2017두51983-1» = lawful := by decide
theorem «2017두51983-7_ok» : calibrated «2017두51983-7» = lawful := by decide
theorem «2017두52719-1_ok» : calibrated «2017두52719-1» = lawful := by decide
theorem «2018두39027-1_ok» : calibrated «2018두39027-1» = lawful := by decide
theorem «2022두47629-1_ok» : calibrated «2022두47629-1» = unlawful := by decide
theorem «2022두42020-2_ok» : calibrated «2022두42020-2» = lawful := by decide
theorem «2026두30077-6_ok» : calibrated «2026두30077-6» = lawful := by decide
theorem «2026두30077-7_fail» : calibrated «2026두30077-7» ≠ undetermined := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2012두16299-1_literal» : literal «2012두16299-1» = lawful := by decide
theorem «2016두51511-1_literal» : literal «2016두51511-1» = unlawful := by decide
theorem «2017두38119-1_literal» : literal «2017두38119-1» = unlawful := by decide
theorem «2016두60201-1_literal» : literal «2016두60201-1» = unlawful := by decide
theorem «2017두169-2_literal» : literal «2017두169-2» = unlawful := by decide
theorem «2014두44847-3_literal» : literal «2014두44847-3» = lawful := by decide
theorem «2017두68585-1_literal» : literal «2017두68585-1» = unlawful := by decide
theorem «2016두51696-1_literal» : literal «2016두51696-1» = unlawful := by decide
theorem «2017두47564-2_literal» : literal «2017두47564-2» = lawful := by decide
theorem «2018두57490-4_literal» : literal «2018두57490-4» = unlawful := by decide
theorem «2017두51983-1_literal» : literal «2017두51983-1» = lawful := by decide
theorem «2017두51983-7_literal» : literal «2017두51983-7» = lawful := by decide
theorem «2017두52719-1_literal» : literal «2017두52719-1» = lawful := by decide
theorem «2018두39027-1_literal» : literal «2018두39027-1» = lawful := by decide
theorem «2022두47629-1_literal» : literal «2022두47629-1» = unlawful := by decide
theorem «2022두42020-2_literal» : literal «2022두42020-2» = lawful := by decide
theorem «2026두30077-6_literal» : literal «2026두30077-6» = lawful := by decide
theorem «2026두30077-7_literal_fails» : literal «2026두30077-7» ≠ undetermined := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2012두16299-1", «2012두16299-1», lawful),
  ("2016두51511-1", «2016두51511-1», unlawful),
  ("2017두38119-1", «2017두38119-1», unlawful),
  ("2016두60201-1", «2016두60201-1», unlawful),
  ("2017두169-2", «2017두169-2», unlawful),
  ("2014두44847-3", «2014두44847-3», lawful),
  ("2017두68585-1", «2017두68585-1», unlawful),
  ("2016두51696-1", «2016두51696-1», unlawful),
  ("2017두47564-2", «2017두47564-2», lawful),
  ("2018두57490-4", «2018두57490-4», unlawful),
  ("2017두51983-1", «2017두51983-1», lawful),
  ("2017두51983-7", «2017두51983-7», lawful),
  ("2017두52719-1", «2017두52719-1», lawful),
  ("2018두39027-1", «2018두39027-1», lawful),
  ("2022두47629-1", «2022두47629-1», unlawful),
  ("2022두42020-2", «2022두42020-2», lawful),
  ("2026두30077-6", «2026두30077-6», lawful),
  ("2026두30077-7", «2026두30077-7», undetermined)
]

end VJK.CIT.Timing.Validation
