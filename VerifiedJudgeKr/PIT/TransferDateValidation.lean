import VerifiedJudgeKr.PIT.TransferDate

/-!
# 양도·취득의 시기 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/pit98/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.TransferDate.Validation

open Verdict

/-- 2015두41630-1 (선고 20181109). 파기환송. 처분은 양도소득이 2005년에 귀속함을 전제로 한 것(처분이 본 구체적 날짜는 판결문에 없음). 원심은 명의수탁자 명의 등기접수일(2005. 12. 29., 12. 30.)을 양도시기로 보아 적법하다고 했으나, 대법원은 명의수탁자 명의 등기는 영 제162조 제1항 제2호의 소유권이전등기가 아니므로 양도시기는 대금을 청산한 '2006. 1. 20. -/
def «2015두41630-1» : Facts := { date := 20060120, txn := some .sale, contract := some 20051229, paid := some 20060120, balanceDue := some 20060119, lastDue := some 20060119, cutoff := some 20060101, nInst := some 2, payUnclear := some false, regBeforePay := some false, dueFixed := some true, taxSide := some .before }

theorem «2015두41630-1_ok» : calibrated «2015두41630-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2015두41630-1_literal» : literal «2015두41630-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2015두41630-1", «2015두41630-1», unlawful)
]

end VJK.PIT.TransferDate.Validation
