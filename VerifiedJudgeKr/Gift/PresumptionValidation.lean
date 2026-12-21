import VerifiedJudgeKr.Gift.Presumption

/-!
# 증여추정(제44조·제45조) 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/gift44/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.Presumption.Validation

open Verdict


/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/


/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
]

end VJK.Gift.Presumption.Validation
