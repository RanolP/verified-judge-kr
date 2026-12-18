import VerifiedJudgeKr.LocalTax.PropertyTaxpayer

/-!
# 재산세 납세의무자 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/prop107/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.PropertyTaxpayer.Validation

open Verdict

/-- 2014두2980-1 (선고 20161229). 피고는 2007~2012년분 재산세를 재건축조합(원고)에 부과하였다. 조합원들은 분양대금을 모두 납부하고 가처분결정에 따라 입주한 뒤 보존등기를 마쳤다. 대법원은 주택조합은 조합원에게 소유권을 취득시킬 의무를 부담하고 건축물대장상 최초 소유자인 조합원의 보존등기를 막을 수 없으며 취득세 법리와 재산세의 수익세적 성격에 비추어 특별한 사정이 없는 한 사실상  -/
def «2014두2980-1» : Facts := { date := 20161229, role := some .other, registeredOwner := some false, actualOwner := some false }

/-- 2014두2980-2 (선고 20161229). 원심은 원고가 조합원들이 분양받기로 확정될 때까지 아파트를 잠정적으로 관리하고 있을 따름이어서 제107조 제3항의 사용자가 아니라고 판단하였고, 대법원은 재산을 일시 관리하는 자는 사용자에 해당하지 않는다는 법리에 따라 이를 수긍하였다. 소유권 귀속 불분명 요건 충족 여부는 따로 판단하지 않았다. -/
def «2014두2980-2» : Facts := { date := 20161229, role := some .other, registeredOwner := some false, actualOwner := some false }

/-- 2016두56790-1 (선고 20170309). 원심은 도시개발법 제36조 제1항·제3항에 따라 종전 토지 소유자가 환지예정지에 종전과 같은 권리를 행사하고 이를 사실상 처분할 수 있다는 점 등을 들어 원고들이 과세기준일 현재 환지예정지를 사실상 소유하고 있는 자라고 판단하였고, 대법원은 이 부분 상고이유를 배척하였다. 파기 사유는 재처분금지(쟁점 2)이다. -/
def «2016두56790-1» : Facts := { date := 20170309, role := some .other, actualOwner := some true }

/-- 2016두50846-1 (선고 20191031). 토지는 하나다올신탁 명의로 신탁등기되어 있었고, 원심은 원고(미인가 지역주택조합)를 제107조 제2항 제5호의 실질적 위탁자로서 납세의무자로 보아 원고 단위로 합산한 처분을 적법하다고 하였다. 대법원은 과세기준일 현재 원고 앞으로 소유권이전등기가 된 적이 없으므로 원고와 조합원들 사이에서 신탁재산으로 편입되지 않았다며, 이유설시는 부적절하나 결론을 수긍하였 -/
def «2016두50846-1» : Facts := { date := 20130601, role := some .truster, registeredOwner := some false, trust := some false }

/-- 2017두32142-1 (선고 20191031). 종합부동산세 사건이나 합산 단위가 재산세 납세의무자이다. 원심은 원고를 제107조 제2항 제5호의 실질적 위탁자인 납세의무자로 보아 원고 단위 하나의 과세표준으로 산정한 처분이 적법하다고 하였다. 대법원은 과세기준일 현재 원고 앞으로 소유권이전등기가 없어 원고·조합원 사이 신탁재산으로 편입되지 않았다며 원심 결론을 수긍하였다(이유설시 부적절 지적). 201 -/
def «2017두32142-1» : Facts := { date := 20130601, role := some .truster, registeredOwner := some false, trust := some false }

/-- 2023두30529-1 (선고 20230427). 대법원은 2016두56790을 인용하여 종전 토지 소유자가 과세기준일 당시 환지예정지를 사실상 소유하는 자로서 재산세 납세의무를 진다고 밝혔다. 이는 다툼의 전제로 설시된 것이고, 실제 쟁점은 과세대상 구분(쟁점 2)이다. -/
def «2023두30529-1» : Facts := { date := 20230427, role := some .other, actualOwner := some true }

/-- 2023두37315-1 (선고 20230818). 원고는 매립지의 실질적 소유자는 국가라고 주장하였다. 원심은 토지가 농업생산기반시설 등이 아니어서 원고가 사업시행자·매립면허취득자로서 소유권을 취득하였고, 국가의 관여는 공공성의 징표일 뿐이라며 원고가 법률상·실질상 소유자로서 납세의무자라고 판단하였으며 대법원은 이를 수긍하였다. -/
def «2023두37315-1» : Facts := { date := 20230818, role := some .other, actualOwner := some true }

/-- 2022두67630-1 (선고 20250814). 원고들은 부동산을 대표자·배우자 등에게 신탁한 직후 10만 원에 위탁자 지위를 친인척 등에게 이전하였고, 수탁자들은 최종 양수인이 납세의무자라고 신고하였다. 원심은 이전이 과세기준일 직전 오로지 조세회피 목적의 가장행위라 보아 원고들이 여전히 위탁자로서 납세의무를 진다고 하였고 대법원은 이를 수긍하였다. 수탁자들의 납세의무자 신고는 있었으나 결론에 영향이  -/
def «2022두67630-1» : Facts := { date := 20210601, role := some .truster, registeredOwner := some false, trust := some true }

/-- 2022두67630-2 (선고 20250814). 2021. 5. 24. 신탁계약 해지 후 2021. 5. 31. 원고 명의 소유권이전등기가 되어 과세기준일 현재 소유자이므로 납세의무자라는 원심 판단에 대해, 위 원고들이 상고장·상고이유서에 불복 이유를 기재하지 않아 상고가 기각되었다. -/
def «2022두67630-2» : Facts := { date := 20210601, role := some .registeredOwner, registeredOwner := some true, actualOwner := some true, trust := some false }

theorem «2014두2980-1_ok» : calibrated «2014두2980-1» = notLiable := by decide
theorem «2014두2980-2_ok» : calibrated «2014두2980-2» = notLiable := by decide
theorem «2016두56790-1_ok» : calibrated «2016두56790-1» = liable := by decide
theorem «2016두50846-1_fail» : calibrated «2016두50846-1» ≠ liable := by decide
theorem «2017두32142-1_fail» : calibrated «2017두32142-1» ≠ liable := by decide
theorem «2023두30529-1_ok» : calibrated «2023두30529-1» = liable := by decide
theorem «2023두37315-1_ok» : calibrated «2023두37315-1» = liable := by decide
theorem «2022두67630-1_ok» : calibrated «2022두67630-1» = liable := by decide
theorem «2022두67630-2_ok» : calibrated «2022두67630-2» = liable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014두2980-1_literal» : literal «2014두2980-1» = notLiable := by decide
theorem «2014두2980-2_literal» : literal «2014두2980-2» = notLiable := by decide
theorem «2016두56790-1_literal» : literal «2016두56790-1» = liable := by decide
theorem «2016두50846-1_literal_fails» : literal «2016두50846-1» ≠ liable := by decide
theorem «2017두32142-1_literal_fails» : literal «2017두32142-1» ≠ liable := by decide
theorem «2023두30529-1_literal» : literal «2023두30529-1» = liable := by decide
theorem «2023두37315-1_literal» : literal «2023두37315-1» = liable := by decide
theorem «2022두67630-1_literal» : literal «2022두67630-1» = liable := by decide
theorem «2022두67630-2_literal» : literal «2022두67630-2» = liable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014두2980-1", «2014두2980-1», notLiable),
  ("2014두2980-2", «2014두2980-2», notLiable),
  ("2016두56790-1", «2016두56790-1», liable),
  ("2016두50846-1", «2016두50846-1», liable),
  ("2017두32142-1", «2017두32142-1», liable),
  ("2023두30529-1", «2023두30529-1», liable),
  ("2023두37315-1", «2023두37315-1», liable),
  ("2022두67630-1", «2022두67630-1», liable),
  ("2022두67630-2", «2022두67630-2», liable)
]

end VJK.LocalTax.PropertyTaxpayer.Validation
