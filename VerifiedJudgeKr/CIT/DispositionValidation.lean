import VerifiedJudgeKr.CIT.Disposition

/-!
# 소득처분 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/cit67/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.Disposition.Validation

open Verdict

/-- 2014두45246-2 (선고 20160714). 원심은 공사원가 과다계상 사외유출액 중 원고에게 실제 귀속된 것은 일부에 불과하고, 업무무관 대여금은 원고가 횡령하여 개인적으로 사용하였으므로 그 인정이자가 원고에게 귀속되었다고 볼 수 없어 2007~2010년 귀속분 전부가 원고에게 귀속되었음을 전제로 한 처분 부분은 위법하다고 판단하였다. 대법원은 이를 사실인정 문제로 보아 피고 상고를 배척하였다. 귀속 -/
def «2014두45246-2» : Facts := { date := 20160714, disposition := .bonus, outflow := some true }

/-- 2016두57298-1 (선고 20170907). 피고는 소외인이 2008·2009 사업연도 사실상 대표자임을 전제로 귀속불분명분을 포함해 소득금액변동통지를 하였다. 원심은 소외인이 실질적으로 경영을 담당했다는 이유만으로 대표자로 보았으나, 대법원은 등기부상 대표자가 아닌 이상 괄호 안 주주등인 임원 요건(특수관계자 포함 30% 이상 소유 및 사실상 지배)을 먼저 심리했어야 한다며 파기하였다. -/
def «2016두57298-1» : Facts := { date := 20170907, disposition := .bonus, recipient := some .unclear, outflow := some true, realRep := some true }

/-- 2016두57298-2 (선고 20170907). 소액주주가 70% 이상인 코스닥 상장법인으로서 소외인의 의사를 회사 의사와 동일시하거나 경제적 이해관계가 일치한다고 보기 어렵고, 회사가 횡령을 묵인·추인한 사정이 없으며 관리인이 곧바로 형사고소한 점에 비추어 회사는 손해배상채권을 보유하므로 유용 당시 곧바로 사외유출되었다고 보기 어렵다. 유용 자체로 사외유출이라 본 원심을 파기하였다. -/
def «2016두57298-2» : Facts := { date := 20170907, disposition := .bonus, recipient := some .representative, outflow := some false, realRep := some true }

/-- 2017두51310-2 (선고 20171026). 2009~2013 사업연도 말 기준 수령금과 지급금 차액을 장부에 기재하지 않았고, 대표이사 동생 명의 계좌 금원의 용도 입증이 없으며, 적발 후에야 잔액을 송금한 점 등에서 사외유출이 아니라고 보기 어렵다며 소득금액변동통지를 적법하다고 본 원심을 지지하였다. 귀속이 분명하다는 증명책임은 납세의무자에게 있다. -/
def «2017두51310-2» : Facts := { date := 20171026, disposition := .bonus, recipient := some .unclear, outflow := some true }

/-- 2024두37008-1 (선고 20260312). 피고는 원고가 토지를 시가보다 높게 현물출자한 차액 950,308,000원을 원고에 대한 상여로 처분하고 2015년 귀속 종합소득세를 부과하였다. 대가로 받은 지분도 고평가되어 교환차익이 증명되지 않으므로 사외유출로 볼 수 없다고 본 원심을 지지하였다. 원고는 출자자로 기재되었을 뿐 임원 여부는 기재되지 않았다. -/
def «2024두37008-1» : Facts := { date := 20151231, disposition := .bonus, recipient := some .shareholder, outflow := some false }

theorem «2014두45246-2_fail» : calibrated «2014두45246-2» ≠ unlawful := by decide
theorem «2016두57298-1_fail» : calibrated «2016두57298-1» ≠ undetermined := by decide
theorem «2016두57298-2_ok» : calibrated «2016두57298-2» = unlawful := by decide
theorem «2017두51310-2_ok» : calibrated «2017두51310-2» = lawful := by decide
theorem «2024두37008-1_ok» : calibrated «2024두37008-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014두45246-2_literal_fails» : literal «2014두45246-2» ≠ unlawful := by decide
theorem «2016두57298-1_literal_fails» : literal «2016두57298-1» ≠ undetermined := by decide
theorem «2016두57298-2_literal» : literal «2016두57298-2» = unlawful := by decide
theorem «2017두51310-2_literal» : literal «2017두51310-2» = lawful := by decide
theorem «2024두37008-1_literal» : literal «2024두37008-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014두45246-2", «2014두45246-2», unlawful),
  ("2016두57298-1", «2016두57298-1», undetermined),
  ("2016두57298-2", «2016두57298-2», unlawful),
  ("2017두51310-2", «2017두51310-2», lawful),
  ("2024두37008-1", «2024두37008-1», unlawful)
]

end VJK.CIT.Disposition.Validation
