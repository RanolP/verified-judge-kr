import VerifiedJudgeKr.PIT.OneHouse

/-!
# 1세대1주택 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/pit_onehouse/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.OneHouse.Validation

open Verdict

/-- 2016두35083-1 (선고 20170907). 협의이혼한 종전 배우자는 법률상 배우자가 아니므로 별도 세대. 종전 배우자 주택은 세대의 다른 주택이 아님. -/
def «2016두35083-1» : Facts := { transfer := some 20080908, subjectAcquired := some 20030521, holdingMonths := some 63 }

/-- 2024두55426-1 (선고 20250213). 2주택→3주택→2주택 경로에는 일시적 2주택 특례 불적용. 모형은 '종전 1주택 세대' 전제를 검사하지 않는다. -/
def «2024두55426-1» : Facts := { transfer := some 20211126, subjectAcquired := some 20170420, others := [{ acquired := some 20190419 }], special := .temporaryTwo 20190419 20190419, holdingMonths := some 55 }

/-- 2026두30078-1 (선고 20260605). 조정대상지역 일시적 2주택 특례의 신규 주택 전입요건(기존 임대차 종료일) 미충족. 모형은 조정대상지역 기간·전입요건이 없다. -/
def «2026두30078-1» : Facts := { transfer := some 20201223, subjectAcquired := some 19991227, others := [{ acquired := some 20201102 }], special := .temporaryTwo 20201102 20201102, holdingMonths := some 251 }

theorem «2016두35083-1_ok» : judge «2016두35083-1» = exempt := by decide
theorem «2024두55426-1_fail» : judge «2024두55426-1» ≠ taxable := by decide
theorem «2026두30078-1_fail» : judge «2026두30078-1» ≠ taxable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2016두35083-1", «2016두35083-1», exempt),
  ("2024두55426-1", «2024두55426-1», taxable),
  ("2026두30078-1", «2026두30078-1», taxable)
]

end VJK.PIT.OneHouse.Validation
