import VerifiedJudgeKr.NTS.GoodFaith

/-!
# 국세 신의칙·비과세관행·소급과세 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/nts15/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.GoodFaith.Validation

open Verdict

/-- 2016두43077-1 (선고 20161013). 원심은 비과세관행 주장에 대해 명시적으로 판단하지 않았으나, 대법원은 과세관청이 타인 명의 사업자등록자 발행 세금계산서를 사실과 다른 세금계산서로 보아 거래상대방에게 과세한 사례가 거의 없었다는 사정만으로는 과세하지 않겠다는 의사를 명시적·묵시적으로 표시한 것으로 볼 수 없다고 하여 비과세관행 성립을 부정했다. 판단누락·법리오해 주장을 배척하고 상고를 기각 -/
def «2016두43077-1» : Facts := { doctrine := .practice, intentNotToTax := some false }

/-- 2019두39635-1 (선고 20211028). 2016. 1. 1. 증여일 당시에는 2016년 개정 시행령 제34조의4가 시행되지 않았고(2016. 2. 5. 시행, 부칙상 시행 이후 증여분부터 적용), 당시 시행되던 2014년 개정 시행령 제31조 제6항은 무효이므로, 위임 시행령 없이 법률 규정만을 근거로 한 2016년 증여분 부과처분은 조세법률주의나 소급과세금지 원칙 등에 비추어 위법하다고 직권판 -/
def «2019두39635-1» : Facts := { doctrine := .retroactivity, liabilityBefore := some true, retroactiveApplied := some true }

theorem «2016두43077-1_ok» : calibrated «2016두43077-1» = notViolated := by decide
theorem «2019두39635-1_ok» : calibrated «2019두39635-1» = violated := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2016두43077-1_literal_fails» : literal «2016두43077-1» ≠ notViolated := by decide
theorem «2019두39635-1_literal» : literal «2019두39635-1» = violated := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2016두43077-1", «2016두43077-1», notViolated),
  ("2019두39635-1", «2019두39635-1», violated)
]

end VJK.NTS.GoodFaith.Validation
