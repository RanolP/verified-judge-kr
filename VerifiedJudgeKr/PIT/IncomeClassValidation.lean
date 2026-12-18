import VerifiedJudgeKr.PIT.IncomeClass

/-!
# 소득 구분 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/pit20/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.IncomeClass.Validation

open Verdict

/-- 2013두3818-1 (선고 20150115). [법원 구분 None] 피고는 배당분을 제외한 금액 전부를 사례금(제17호)으로 보아 필요경비 없이 과세(2006·2007년 귀속). 원심은 전부 사례금이라 보아 처분 적법 판단. 대법원은 이해관계가 대립하는 동업 청산 합의에서 거액을 사례로 지급하는 것은 이례적이고 잔여재산 분할·정산 대가나 디자인·패턴 양도·대여 대가를 포함할 여지가 크다며, 사례금이  -/
def «2013두3818-1» : Facts := { date := 20150115, assessed := .otherIncome }

/-- 2016두39726-1 (선고 20161027). [법원 구분 employment] 피고는 주식 지급을 증여로 보아 증여세 부과(소득세 과세가 아님; assessed_as는 '소득세 과세대상 아님' 취지로 not_income 기재). 원심은 웅진홀딩스가 웅진에너지 경영성과 보상으로 지급한 주식은 원고가 웅진에너지에 제공한 근로와 대가관계가 있어 근로소득이므로 증여 전제 처분은 위법하다고 판단했고, 대법원은 -/
def «2016두39726-1» : Facts := { date := 20081202, assessed := .notIncome, employmentRel := some true }

/-- 2014두205-2 (선고 20161229). [법원 구분 business] 피고는 2009년분 종합소득세 신고 누락액 116,859,305원을 사업소득으로 보아 과세. 원심은 마일리지의 실질적 제공자는 의약품 도매상이고 그 액수가 도매상이 부담한 가맹점 수수료에 비례하는 등의 사정에 비추어 도매상이 지급한 장려금 성격의 금액으로 사업소득이라고 판단. 대법원은 이유설시 일부 부적절에도 구 시행령 제51 -/
def «2014두205-2» : Facts := { date := 20091231, assessed := .business, continuous := some true, statutory := some true }

/-- 2016두55247-1 (선고 20170209). [법원 구분 other_income] 원고 회사는 제19호 (라)목 기타소득으로 보아 필요경비 80%를 공제해 원천징수했으나, 과세관청은 제17호 사례금으로 보아 필요경비를 부인하고 원천징수분 기타소득세 부과. 원심은 프로모션 지급액이 유흥업소에서 주류를 구매한 것에 대한 사례금 성격이라며 처분 적법 판단. 대법원은 이유설시 일부 부적절에도 결론 수긍, 사 -/
def «2016두55247-1» : Facts := { date := 20170209, assessed := .otherIncome, listedOther := some true }

/-- 2017두30214-1 (선고 20170426). [법원 구분 other_income] 원고는 2013년 합계 75억 원을 지급받음. 원심은 관여 경위가 장기 재직과 오랜 친분 때문이고, 역무 내용이 친분에 기초한 옥바라지·자료 전달이며, 금액이 역무의 객관적 가치에 비해 지나치게 거액인 점 등에 비추어 제17호 사례금이라며 처분 적법 판단. 대법원은 이를 정당하다고 하여 상고 기각. -/
def «2017두30214-1» : Facts := { date := 20131231, assessed := .otherIncome, listedOther := some true }

/-- 2017두36885-1 (선고 20170711). [법원 구분 business] 원고는 2002년부터 줄곧 기타소득으로 신고했으나 피고는 2009~2013년 귀속분을 사업소득으로 보아 부과. 원심은 2009~2013년 11개, 2002~2014년 총 40개 파산법인 관재 업무 수행으로 계속성·반복성이 인정되고 보수 총 925,908,900원이 전체 수입의 약 25%로 영리목적성도 부인하기 어렵다며 사업소득 -/
def «2017두36885-1» : Facts := { date := 20170711, assessed := .business, continuous := some true }

/-- 2014두7992-1 (선고 20170912). [법원 구분 employment] 원고는 퇴사 후 기타소득으로 신고했으나 피고는 근로소득으로 보아 2008년 귀속 종합소득세 부과. 원심은 매각 보조 업무가 하이마트의 업무로서 재경본부 임직원 지위에서 수행되었고, 별도 위임계약·보수 합의가 없었으며, 다른 임원 특별상여금과 다를 바 없다는 등의 사정으로 근로와 일정한 상관관계 내지 경제적 합리성에 기한 대 -/
def «2014두7992-1» : Facts := { date := 20080215, assessed := .employment, employmentRel := some true }

/-- 2017두44244-1 (선고 20171109). [법원 구분 other_income] 피고는 종합소득세 부과(판결문은 처분의 소득구분을 명시하지 않으나 쟁점은 사례금 해당 여부). 원심은 사례금으로 볼 수 없다고 판단. 대법원은 금원이 근로제공 급여로 보기 어렵고, 조합활동으로 노동조합에 기여한 것에 대한 사례의 뜻으로 지급된 것이며, 지급 기간·액수(월평균 약 743만 원)에 비추어 단순한 상호부조 성 -/
def «2017두44244-1» : Facts := { date := 20171109, assessed := .otherIncome, employmentRel := some false, listedOther := some true }

/-- 2017두56575-1 (선고 20180913). [법원 구분 employment] 원고는 쟁점금액을 2012년 귀속 근로소득으로 신고·납부했다가 귀속시기만을 다투며 경정청구했고 피고는 거부. 대법원은 원고가 이사로서 직무를 수행하고 그 직무범위 실적과 관련하여 받은 금액이므로 근로와 대가관계 있는 경제적 이익 내지 근로와 밀접히 관련된 급여로서 근로소득이라고 봄. -/
def «2017두56575-1» : Facts := { date := 20120504, assessed := .employment, employmentRel := some true }

/-- 2024두34122-1 (선고 20241224). [법원 구분 employment] 원고 회사의 근로소득세 경정청구를 피고가 거부한 사안. 원심은 근로복지기본법 제3조 제1항, 배정을 '지급'으로 볼 수 없는 점, 사용·수익·처분 제한 등을 이유로 근로소득이 아니라고 판단. 대법원은 정기 배정되어 근로와 일정한 상관관계 내지 경제적 합리성에 기한 대가관계가 있고, 용도·기간 제한에도 상당한 경제적 이익을  -/
def «2024두34122-1» : Facts := { date := 20241224, assessed := .employment, employmentRel := some true }

/-- 2024두37459-1 (선고 20241224). [법원 구분 employment] 원고 회사는 2015년 귀속 복지포인트를 근로소득으로 원천징수·납부한 후 근로소득이 아니라며 경정청구했고 피고들은 거부. 대법원은 임직원들이 근로를 제공하고 그와 관련하여 복지포인트를 배정받아 사용했으므로 근로와 대가관계 있는 경제적 이익 내지 근로와 밀접히 관련된 급여로서 근로소득이라며, 원심 이유 일부 부적절에도 처분  -/
def «2024두37459-1» : Facts := { date := 20151231, assessed := .employment, employmentRel := some true }

/-- 2024두37879-1 (선고 20241224). [법원 구분 employment] 원고 회사들은 2015년 귀속 복지포인트를 근로소득으로 원천징수·납부 후 근로소득이 아니라며 경정청구했고 피고들은 거부. 대법원은 임직원들이 근로를 제공하고 그와 관련하여 복지포인트를 배정받아 사용했으므로 근로와 대가관계 있는 경제적 이익 내지 근로와 밀접히 관련된 급여로서 근로소득이라며, 원심 이유 일부 부적절에도 처분  -/
def «2024두37879-1» : Facts := { date := 20151231, assessed := .employment, employmentRel := some true }

/-- 2024두44631-1 (선고 20241226). [법원 구분 employment] 원고 회사는 2015년 귀속 복지포인트(단체보험 보험료 등 사용 강제분 제외)를 근로소득으로 원천징수·납부 후 2021. 3. 10. 경정청구했고 피고는 2021. 5. 7. 거부. 대법원은 근로와 대가관계 있는 경제적 이익 내지 근로와 밀접히 관련된 급여로서 근로소득이라며, 원심 이유 일부 부적절에도 처분 적법 결론이 정 -/
def «2024두44631-1» : Facts := { date := 20151231, assessed := .employment, employmentRel := some true }

/-- 2023두59391-1 (선고 20250911). [법원 구분 employment] 원고(한국철도공사)의 근로소득세 경정청구를 피고가 거부한 사안. 원심은 근로복지기본법 제3조 제1항, 배정을 '지급'으로 볼 수 없는 점, 사용·수익·처분 제한 등을 이유로 근로소득이 아니라고 판단. 대법원은 2024두34122와 같은 이유(정기 배정·근로와 일정한 상관관계 내지 경제적 합리성에 기한 대가관계, 상당한 경제 -/
def «2023두59391-1» : Facts := { date := 20250911, assessed := .employment, employmentRel := some true }

theorem «2013두3818-1_fail» : calibrated «2013두3818-1» ≠ undetermined := by decide
theorem «2016두39726-1_fail» : calibrated «2016두39726-1» ≠ unlawful := by decide
theorem «2014두205-2_ok» : calibrated «2014두205-2» = lawful := by decide
theorem «2016두55247-1_ok» : calibrated «2016두55247-1» = lawful := by decide
theorem «2017두30214-1_ok» : calibrated «2017두30214-1» = lawful := by decide
theorem «2017두36885-1_ok» : calibrated «2017두36885-1» = lawful := by decide
theorem «2014두7992-1_ok» : calibrated «2014두7992-1» = lawful := by decide
theorem «2017두44244-1_ok» : calibrated «2017두44244-1» = lawful := by decide
theorem «2017두56575-1_ok» : calibrated «2017두56575-1» = lawful := by decide
theorem «2024두34122-1_ok» : calibrated «2024두34122-1» = lawful := by decide
theorem «2024두37459-1_ok» : calibrated «2024두37459-1» = lawful := by decide
theorem «2024두37879-1_ok» : calibrated «2024두37879-1» = lawful := by decide
theorem «2024두44631-1_ok» : calibrated «2024두44631-1» = lawful := by decide
theorem «2023두59391-1_ok» : calibrated «2023두59391-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2013두3818-1_literal_fails» : literal «2013두3818-1» ≠ undetermined := by decide
theorem «2016두39726-1_literal_fails» : literal «2016두39726-1» ≠ unlawful := by decide
theorem «2014두205-2_literal» : literal «2014두205-2» = lawful := by decide
theorem «2016두55247-1_literal» : literal «2016두55247-1» = lawful := by decide
theorem «2017두30214-1_literal» : literal «2017두30214-1» = lawful := by decide
theorem «2017두36885-1_literal» : literal «2017두36885-1» = lawful := by decide
theorem «2014두7992-1_literal» : literal «2014두7992-1» = lawful := by decide
theorem «2017두44244-1_literal» : literal «2017두44244-1» = lawful := by decide
theorem «2017두56575-1_literal» : literal «2017두56575-1» = lawful := by decide
theorem «2024두34122-1_literal» : literal «2024두34122-1» = lawful := by decide
theorem «2024두37459-1_literal» : literal «2024두37459-1» = lawful := by decide
theorem «2024두37879-1_literal» : literal «2024두37879-1» = lawful := by decide
theorem «2024두44631-1_literal» : literal «2024두44631-1» = lawful := by decide
theorem «2023두59391-1_literal» : literal «2023두59391-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2013두3818-1", «2013두3818-1», undetermined),
  ("2016두39726-1", «2016두39726-1», unlawful),
  ("2014두205-2", «2014두205-2», lawful),
  ("2016두55247-1", «2016두55247-1», lawful),
  ("2017두30214-1", «2017두30214-1», lawful),
  ("2017두36885-1", «2017두36885-1», lawful),
  ("2014두7992-1", «2014두7992-1», lawful),
  ("2017두44244-1", «2017두44244-1», lawful),
  ("2017두56575-1", «2017두56575-1», lawful),
  ("2024두34122-1", «2024두34122-1», lawful),
  ("2024두37459-1", «2024두37459-1», lawful),
  ("2024두37879-1", «2024두37879-1», lawful),
  ("2024두44631-1", «2024두44631-1», lawful),
  ("2023두59391-1", «2023두59391-1», lawful)
]

end VJK.PIT.IncomeClass.Validation
