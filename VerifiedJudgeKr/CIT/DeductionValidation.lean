import VerifiedJudgeKr.CIT.Deduction

/-!
# 손금 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/cit19/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.Deduction.Validation

open Verdict

/-- 2012두7608-1 (선고 20150115). 원심은 2008. 12. 14. 전에는 약사법령상 금전 제공이 금지되지 않았다는 등의 이유로 판매부대비용으로 손금 산입을 인정했으나, 대법원은 관계 법령이 명시적으로 금지하지 않더라도 약국 등에 대한 리베이트는 사회질서에 위반하여 지출된 비용이고 통상적 비용으로 보기도 어렵다며 원심을 파기환송하였다. 부외비용이 실제 지출되었다는 원심 사실인정은 유지되었다. -/
def «2012두7608-1» : Facts := { date := 20150115, expense := some .illegal, business := some true, ordinary := some false, spent := some true, disallowed := some false, antiSocial := some true }

/-- 2012두7608-2 (선고 20150115). 원심은 제약회사와 도매상 또는 도매상 상호 간 사례금 수수는 법령상 금지되지 않았고 종합병원 납품에 협력을 받기 위한 판매부대비용으로서 통상적 비용이며 사회질서 위반이 아니라고 보았고, 대법원은 이 부분 판단을 정당하다고 수긍하였다. -/
def «2012두7608-2» : Facts := { date := 20150115, expense := some .other, business := some true, ordinary := some true, spent := some true, antiSocial := some false }

/-- 2015두60884-1 (선고 20170921). 원심은 보수가 주주총회 이익잉여금 처분으로 지급되지 않았고 이익처분 상여 금액을 인정할 증거가 없다며 전부 손금 산입을 인정했으나, 대법원은 영업이익 대비 비중, 타 임원·동종업계와의 현격한 격차, 무배당, 조세회피 의도 등에 비추어 실질적 이익처분으로서 법인세법 시행령 제43조에 따라 보수 전체가 손금불산입 대상이라며 파기환송하였다. 사업연도는 4. 1. -/
def «2015두60884-1» : Facts := { date := 20090331, expense := some .salary, disallowed := some true }

/-- 2017두51310-1 (선고 20171026). 원고가 2009~2013 사업연도에 동종 업체들에게 지급한 담합사례금 1,312,600,000원은 공정거래법을 위반하여 입찰 경쟁을 제한하기 위한 담합금으로서 지출 자체가 사회질서에 반하므로 통상적 비용이나 수익과 직접 관련된 비용이 아니라고 보았다. 원심 이유 설시에 일부 부적절한 부분이 있으나 손금불산입 결론은 정당하다며 상고를 기각하였다. -/
def «2017두51310-1» : Facts := { date := 20171026, expense := some .illegal, business := some true, ordinary := some false, spent := some true, antiSocial := some true }

/-- 2017두68813-3 (선고 20210916). 원심은 용역비가 사업 관련 통상적 비용이 아니라며 처분을 적법하다고 보았으나, 대법원은 국내 금융시장 파악을 위해 전문가 도움이 필요했고 퇴직자들이 실제 업무를 수행했으며 특수관계 없는 당사자 간 자유로운 협상으로 정해진 금액이어서 과도하다고 단정하기 어렵다며 손금에 해당한다고 보아 파기환송하였다. -/
def «2017두68813-3» : Facts := { date := 20210916, expense := some .other, business := some true, ordinary := some true, spent := some true }

/-- 2019두53235-1 (선고 20220728). 원심은 재공제이익수수료가 전체 공제사업 이익 발생 시에만 출자자인 회원조합에 지급되고, 이용고배당과 실질이 같으며, 재보험이익수수료와 성격이 다르고 재공제사업 수익과 직접 관련된 것으로 볼 수 없다는 등의 이유로 실질이 잉여금의 처분이어서 구 법인세법 제20조 제1호에 따라 손금불산입된다고 보았고, 대법원은 이를 수긍하여 상고를 기각하였다(2009~2011 -/
def «2019두53235-1» : Facts := { date := 20220728, expense := some .other, ordinary := some false, spent := some true, disallowed := some true }

/-- 2021두35308-1 (선고 20240912). 원심은 사회질서 위반 행위에 대한 손해배상금이어서 사업관련성·통상성·수익관련성이 없다고 보았으나, 대법원은 확정판결에 따라 실제 손해를 배상한 것으로 지출 자체가 사회질서 위반이 아니고 액수도 과도하다고 단정하기 어려우며 동종 법인도 지출하였을 것이고, 손해배상금은 손금불산입 항목으로 열거되어 있지 않다며 파기환송하였다. 담합사례금 판결(2017두51310 -/
def «2021두35308-1» : Facts := { date := 20240912, expense := some .other, business := some true, ordinary := some true, spent := some true, disallowed := some false, antiSocial := some false }

/-- 2025두36013-1 (선고 20260430). 원심은 원고가 2015~2019년 타사 소속 보험설계사 등에게 지급한 2,658,021,870원이 보험 모집 비용으로 지출되었더라도 보험업법상 모집질서를 위반한 사회질서 위반 지출이어서 손금이 아니라고 보았고, 대법원은 이를 수긍하여 상고를 기각하였다. -/
def «2025두36013-1» : Facts := { date := 20260430, expense := some .illegal, business := some true, ordinary := some false, spent := some true, antiSocial := some true }

/-- 2026두30158-1 (선고 20260514). 원심은 대부중개업자에게 지급한 재고금융수수료 중 일정 비율 초과분이 대부중개수수료 상한을 초과한 중개수수료로서 사회질서 위반 비용이므로 손금에 산입할 수 없다고 보았고, 대법원은 이를 수긍하여 상고를 기각하였다. -/
def «2026두30158-1» : Facts := { date := 20260514, expense := some .illegal, ordinary := some false, spent := some true, antiSocial := some true }

/-- 2022두42020-1 (선고 20260812). 원심은 MOU상 당기순이익 달성 시에만 지급되는 성과급을 2012~2014 사업연도 당기순손실에도 분식회계로 가장하여 지급하였고 대표이사 등이 배임죄로 처벌받았으므로 사회질서 위반 지출이며 동종 조선업 법인이라면 지급하지 않았을 것이어서 통상성도 없다고 보았고, 대법원은 이를 정당하다고 하여 원고 상고를 기각하였다. -/
def «2022두42020-1» : Facts := { date := 20260812, expense := some .salary, ordinary := some false, spent := some true, antiSocial := some true }

/-- 2022두42020-4 (선고 20260812). 근거 규정 없이 대표이사 임의로 고문을 위촉하고 구체적 보수기준 없이 거액의 고문료를 정기 지급했으나 고문들의 업무 활동 내용이 확인되지 않아, 사업상 필요에 따라 통상적 범위 내에서 지출된 돈으로 볼 합리적 근거가 없다는 원심 판단을 수긍하였다. -/
def «2022두42020-4» : Facts := { date := 20260812, expense := some .other, ordinary := some false }

theorem «2012두7608-1_ok» : calibrated «2012두7608-1» = notDeductible := by decide
theorem «2012두7608-2_ok» : calibrated «2012두7608-2» = deductible := by decide
theorem «2015두60884-1_ok» : calibrated «2015두60884-1» = notDeductible := by decide
theorem «2017두51310-1_ok» : calibrated «2017두51310-1» = notDeductible := by decide
theorem «2017두68813-3_ok» : calibrated «2017두68813-3» = deductible := by decide
theorem «2019두53235-1_ok» : calibrated «2019두53235-1» = notDeductible := by decide
theorem «2021두35308-1_ok» : calibrated «2021두35308-1» = deductible := by decide
theorem «2025두36013-1_ok» : calibrated «2025두36013-1» = notDeductible := by decide
theorem «2026두30158-1_ok» : calibrated «2026두30158-1» = notDeductible := by decide
theorem «2022두42020-1_ok» : calibrated «2022두42020-1» = notDeductible := by decide
theorem «2022두42020-4_ok» : calibrated «2022두42020-4» = notDeductible := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2012두7608-1_literal» : literal «2012두7608-1» = notDeductible := by decide
theorem «2012두7608-2_literal» : literal «2012두7608-2» = deductible := by decide
theorem «2015두60884-1_literal» : literal «2015두60884-1» = notDeductible := by decide
theorem «2017두51310-1_literal» : literal «2017두51310-1» = notDeductible := by decide
theorem «2017두68813-3_literal» : literal «2017두68813-3» = deductible := by decide
theorem «2019두53235-1_literal» : literal «2019두53235-1» = notDeductible := by decide
theorem «2021두35308-1_literal» : literal «2021두35308-1» = deductible := by decide
theorem «2025두36013-1_literal» : literal «2025두36013-1» = notDeductible := by decide
theorem «2026두30158-1_literal» : literal «2026두30158-1» = notDeductible := by decide
theorem «2022두42020-1_literal» : literal «2022두42020-1» = notDeductible := by decide
theorem «2022두42020-4_literal» : literal «2022두42020-4» = notDeductible := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2012두7608-1", «2012두7608-1», notDeductible),
  ("2012두7608-2", «2012두7608-2», deductible),
  ("2015두60884-1", «2015두60884-1», notDeductible),
  ("2017두51310-1", «2017두51310-1», notDeductible),
  ("2017두68813-3", «2017두68813-3», deductible),
  ("2019두53235-1", «2019두53235-1», notDeductible),
  ("2021두35308-1", «2021두35308-1», deductible),
  ("2025두36013-1", «2025두36013-1», notDeductible),
  ("2026두30158-1", «2026두30158-1», notDeductible),
  ("2022두42020-1", «2022두42020-1», notDeductible),
  ("2022두42020-4", «2022두42020-4», notDeductible)
]

end VJK.CIT.Deduction.Validation
