import VerifiedJudgeKr.VAT.InputTax

/-!
# 부가가치세 매입세액 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/vat17/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.InputTax.Validation

open Verdict

/-- 2012두28056-1 (선고 20151112). 토지(면세재화) 공급사업자의 토지취득 부대비용. -/
def «2012두28056-1» : Facts := { supply := some 20060701, category := .exemptBusiness }

/-- 2012두22447-2 (선고 20160218). 토지관련 매입세액인지 비용별로 다시 판단하라는 파기환송. 모형의 category는 미정을 표현하지 못해 ordinary로 둔다. -/
def «2012두22447-2» : Facts := { supply := some 20080701 }

/-- 2014두35706-1 (선고 20160218). 같은 과세기간 대금 지급·용역 제공, 거래사실 확인. -/
def «2014두35706-1» : Facts := { supply := some 20111031, invoice := some (.defective (.falseDate true)), confirmed := some true }

/-- 2013두19875-1 (선고 20160324). 국고보조금 재활용 처리 용역(비과세사업) 관련. -/
def «2013두19875-1» : Facts := { supply := some 20050101, category := .exemptBusiness }

/-- 2016두39849-2 (선고 20161013). 수입세금계산서 납부 연월일이 다른 과세기간. -/
def «2016두39849-2» : Facts := { supply := some 20110701, invoice := some (.defective (.falseDate false)) }

/-- 2016두43077-1 (선고 20161013). 공급하는 사업자 성명이 사실과 다름, 착오 단서 부적용. 선의·무과실은 판단되지 않음(실제 운영자가 원고 대표이사). -/
def «2016두43077-1» : Facts := { supply := some 20080701, invoice := some (.defective .falseSupplier), confirmed := some false }

/-- 2016두52606-1 (선고 20170125). 물류용역비용은 과세사업(물류대행업)에 실지귀속, 공통매입세액 아님. -/
def «2016두52606-1» : Facts := { vatCharged := true }

/-- 2016두55605-1 (선고 20170309). 분담비율 초과 공동경비. -/
def «2016두55605-1» : Facts := { supply := some 20060401, businessRelated := some false }

/-- 2016두57175-1 (선고 20170322). 분담금액 초과 연구비. -/
def «2016두57175-1» : Facts := { businessRelated := some false }

/-- 2016두40986-2 (선고 20180628). 폐석회처리공사는 부지 자본적 지출. -/
def «2016두40986-2» : Facts := { supply := some 20080101, category := .land }

/-- 2016두40986-3 (선고 20180628). 호수재정비공사는 토지 자본적 지출 아님. -/
def «2016두40986-3» : Facts := { supply := some 20090701 }

/-- 2016두62726-2 (선고 20190830). 직원 명의 등록이나 원고가 자기 계산으로 운영: 공급받는 자 기재가 사실과 다르지 않음. -/
def «2016두62726-2» : Facts := { supply := some 20080101 }

/-- 2022두31570-1 (선고 20230518). 들러리 입찰 설계용역비. -/
def «2022두31570-1» : Facts := { supply := some 20100101, businessRelated := some false }

/-- 2020두56384-1 (선고 20230831). 비과세사업(철도건널목 관리 등)에 실지귀속. -/
def «2020두56384-1» : Facts := { supply := some 20120701, category := .exemptBusiness }

/-- 2023두41314-1 (선고 20250529). 자회사 거래를 나타내는 세금계산서를 모회사가 수수. -/
def «2023두41314-1» : Facts := { supply := some 20110101, invoice := some (.defective .other), recipientMatches := false }

theorem «2012두28056-1_ok» : calibrated «2012두28056-1» = notDeductible := by decide
theorem «2012두22447-2_fail» : calibrated «2012두22447-2» ≠ undetermined := by decide
theorem «2014두35706-1_ok» : calibrated «2014두35706-1» = deductible := by decide
theorem «2013두19875-1_ok» : calibrated «2013두19875-1» = notDeductible := by decide
theorem «2016두39849-2_ok» : calibrated «2016두39849-2» = notDeductible := by decide
theorem «2016두43077-1_fail» : calibrated «2016두43077-1» ≠ notDeductible := by decide
theorem «2016두52606-1_ok» : calibrated «2016두52606-1» = deductible := by decide
theorem «2016두55605-1_ok» : calibrated «2016두55605-1» = notDeductible := by decide
theorem «2016두57175-1_ok» : calibrated «2016두57175-1» = notDeductible := by decide
theorem «2016두40986-2_ok» : calibrated «2016두40986-2» = notDeductible := by decide
theorem «2016두40986-3_ok» : calibrated «2016두40986-3» = deductible := by decide
theorem «2016두62726-2_ok» : calibrated «2016두62726-2» = deductible := by decide
theorem «2022두31570-1_ok» : calibrated «2022두31570-1» = notDeductible := by decide
theorem «2020두56384-1_ok» : calibrated «2020두56384-1» = notDeductible := by decide
theorem «2023두41314-1_ok» : calibrated «2023두41314-1» = notDeductible := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2012두28056-1_literal» : literal «2012두28056-1» = notDeductible := by decide
theorem «2012두22447-2_literal_fails» : literal «2012두22447-2» ≠ undetermined := by decide
theorem «2014두35706-1_literal» : literal «2014두35706-1» = deductible := by decide
theorem «2013두19875-1_literal» : literal «2013두19875-1» = notDeductible := by decide
theorem «2016두39849-2_literal_fails» : literal «2016두39849-2» ≠ notDeductible := by decide
theorem «2016두43077-1_literal» : literal «2016두43077-1» = notDeductible := by decide
theorem «2016두52606-1_literal» : literal «2016두52606-1» = deductible := by decide
theorem «2016두55605-1_literal» : literal «2016두55605-1» = notDeductible := by decide
theorem «2016두57175-1_literal» : literal «2016두57175-1» = notDeductible := by decide
theorem «2016두40986-2_literal» : literal «2016두40986-2» = notDeductible := by decide
theorem «2016두40986-3_literal» : literal «2016두40986-3» = deductible := by decide
theorem «2016두62726-2_literal» : literal «2016두62726-2» = deductible := by decide
theorem «2022두31570-1_literal» : literal «2022두31570-1» = notDeductible := by decide
theorem «2020두56384-1_literal» : literal «2020두56384-1» = notDeductible := by decide
theorem «2023두41314-1_literal» : literal «2023두41314-1» = notDeductible := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2012두28056-1", «2012두28056-1», notDeductible),
  ("2012두22447-2", «2012두22447-2», undetermined),
  ("2014두35706-1", «2014두35706-1», deductible),
  ("2013두19875-1", «2013두19875-1», notDeductible),
  ("2016두39849-2", «2016두39849-2», notDeductible),
  ("2016두43077-1", «2016두43077-1», notDeductible),
  ("2016두52606-1", «2016두52606-1», deductible),
  ("2016두55605-1", «2016두55605-1», notDeductible),
  ("2016두57175-1", «2016두57175-1», notDeductible),
  ("2016두40986-2", «2016두40986-2», notDeductible),
  ("2016두40986-3", «2016두40986-3», deductible),
  ("2016두62726-2", «2016두62726-2», deductible),
  ("2022두31570-1", «2022두31570-1», notDeductible),
  ("2020두56384-1", «2020두56384-1», notDeductible),
  ("2023두41314-1", «2023두41314-1», notDeductible)
]

end VJK.VAT.InputTax.Validation
