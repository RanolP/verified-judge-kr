import VerifiedJudgeKr.NTS.Appeal

/-!
# 조세 불복 전심절차·청구기간·제소기간 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/nts55/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Appeal.Validation

open Verdict

/-- 2023두39939-1 (선고 20230831). 대법원은 직권으로, 원고가 각 징수(부과)처분과 각 독촉처분에 대해서는 심판청구 등의 임의적 전심절차를 거치지 않았고 이 사건 소(2020. 7. 29. 제기)는 그 처분서 송달일부터 90일이 지난 뒤 제기되었으므로 제소기간 경과로 부적법하다고 판단하였다. 이 사건 소가 거부처분에 대한 심판청구 기각결정 송달일부터는 90일 이내에 제기되었다는 사실도 함께  -/
def «2023두39939-1» : Facts := { date := some 20200729, tax := some .local, review := some false, tribunal := some false, relatedExhausted := some true, suitFiled := some 20200729, disposed := some 20191209, relatedBy := some .self }

/-- 2023두39939-2 (선고 20230831). 대법원은 직권판단 중 사실인정으로, 원고가 이 사건 거부처분에 대해서는 조세심판원에 심판청구를 하였고 이 사건 소가 그 기각결정 송달일부터 90일 이내에 제기되었다고 인정하였다. 이 부분은 각하하지 않고 본안(상고이유)을 판단하여 쌍방 상고를 기각하였다. [추출 주의] 적법하다는 명시적 판시는 없고, 위 사실인정과 본안 판단으로 나아간 점에서 적법이 전제되 -/
def «2023두39939-2» : Facts := { date := some 20200729, tax := some .local, tribunal := some true, suitTimely := some true, suitFiled := some 20200729 }

/-- 2022두65160-1 (선고 20241031). 대법원은 위 기간의 경정처분은 감액경정결정이어서 다툴 소의 이익이 없고 증액경정결정에 해당하는 후속 처분만이 심판대상이라고 본 다음, 원고가 후속 처분에 대한 적법한 심판청구를 제기하여 2014. 9. 12. 기각결정을 받고 2014. 12. 11. 소를 제기하였으므로 구 국세기본법 제56조 제3항 본문의 90일 제소기간을 준수하였음이 명백하다고 판단하였다 -/
def «2022두65160-1» : Facts := { date := some 20141211, tax := some .national, tribunal := some true, suitReinvest := some false, reclaim := some true, suitDecision := some 20140912, suitFiled := some 20141211 }

theorem «2023두39939-1_fail» : calibrated «2023두39939-1» ≠ unlawful := by decide
theorem «2023두39939-2_ok» : calibrated «2023두39939-2» = lawful := by decide
theorem «2022두65160-1_ok» : calibrated «2022두65160-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2023두39939-1_literal_fails» : literal «2023두39939-1» ≠ unlawful := by decide
theorem «2023두39939-2_literal» : literal «2023두39939-2» = lawful := by decide
theorem «2022두65160-1_literal» : literal «2022두65160-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2023두39939-1", «2023두39939-1», unlawful),
  ("2023두39939-2", «2023두39939-2», lawful),
  ("2022두65160-1", «2022두65160-1», lawful)
]

end VJK.NTS.Appeal.Validation
