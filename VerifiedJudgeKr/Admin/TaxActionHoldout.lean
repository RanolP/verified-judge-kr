import VerifiedJudgeKr.Admin.TaxAction

/-!
# 조세소송의 대상 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/adm19/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Admin.TaxAction.Holdout

open Verdict

/-- 84누288-3 (선고 19840925). 1982. 8. 30. 자 당초 과세처분은 1983. 3. 1. 과세표준과 세액을 증액한 경정처분에 흡수되어 소멸하였으므로 원심은 증액경정처분의 적법 여부만 판단하면 된다고 하였다. 원심이 당초 처분의 적법 여부까지 판단한 것은 불필요한 판단에 불과하다고 보아, 당초 처분이 유효하게 존재함을 전제로 한 상고이유를 배척하였다. 원고는 증액경정처분에 대한 심판 -/
def «84누288-3» : Facts := { date := 19830301, act := some .increase }

/-- 86누147-1 (선고 19861028). 가산금·중가산금은 법률에 따라 당연히 발생·확정되지만 징수절차 개시는 독촉으로 가능하고, 납부독촉이 부당하거나 절차에 하자가 있으면 그 징수처분에 대하여 취소소송으로 불복할 수 있다고 하였다. 독촉장 발부는 가산금을 새로 과세하는 것이 아니어서 부과처분이 존재하지 않는다며 청구를 배척한 원심을, 원고 청구는 부과처분이든 독촉처분이든 가산금 등을 납부하라는  -/
def «86누147-1» : Facts := { date := 19861028, act := some .assessment, actExists := some true }

/-- 84누134-1 (선고 19870324). 피고가 1982.1.15 종전 세액을 판결에 따라 감액하면서 신고누락 양도소득분을 추가결정하여 합산 경정결정하였으나 납세고지서 등으로 통지하지 않았다. 추가결정된 부분은 적법하게 고지된 바 없어 효력을 발생할 수 없으므로 그 취소소송은 대상이 되는 처분이 존재하지 않아 부적법하다는 원심 판단을 지지하였다. 무효확인을 구하는 의미의 취소소송으로 보더라도 같은 -/
def «84누134-1» : Facts := { date := 19820115, act := some .increase, actExists := some false }

/-- 83누112-1 (선고 19870414). 수정신고기간 내에 환급을 구하는 취지의 수정신고를 한 데 대하여 피고가 거부한 경우 그 환급거부처분의 취소를 구하는 소송을 제기할 수 있다고 하였다. 환급거부결정 자체만의 취소를 구하는 청구는 소의 이익이 없어 부적법하다고 한 원심은 환급거부처분 또는 수정신고거부처분의 법리를 오해한 것이라고 하였다. 다만 청구가 주장 자체로 이유 없고 원고만 상고하여 각하 -/
def «83누112-1» : Facts := { date := 19870414, act := some .refusal }

/-- 90누6903-1 (선고 19901113). 피고가 국세심판소의 감액결정에 따라 감액경정하는 결정을 하였으나 원고에게 통지하지 아니하였으므로 부과처분취소소송의 대상은 갱정 이전의 당초 부과처분이라고 하였다. 당초의 부과처분을 대상으로 삼아 정당한 세액을 초과하는 부분을 취소한 원심의 조처를 정당하다고 하고, 환급통지를 수령하였다는 피고 주장은 원심에서 주장하지 않은 사실이라 하여 배척하였다. (lat -/
def «90누6903-1» : Facts := { date := 19901113, act := some .assessment, laterDecrease := some false }

/-- 90누5771-1 (선고 19901226). 국가는 부과권 존속기간 내에 직권으로 경정결정할 수 있고 불리한 과세처분을 받은 납세의무자는 그에 불복할 수 있으므로 조리상의 감액경정청구권을 별도로 인정할 것이 아니라고 하였다. 따라서 상속세 등 감액수정신청을 거절하였다 하여 항고소송의 대상인 거부처분이 되는 것은 아니라고 하여, 상속세법에 규정이 없는 감액수정신청의 거절은 거부처분이 아니라며 소를 각하 -/
def «90누5771-1» : Facts := { date := 19890927, act := some .refusal, basis := some .absent }

/-- 90누8244-1 (선고 19910726). 증액경정처분에 의하여 신고확정의 효력은 소멸되어 증액경정처분에 흡수되고, 그 후 증액경정처분을 취소하여도 신고확정의 효력이 되살아나는 것이 아니라 신고된 금액의 한도로 감액경정처분을 한 것으로 보아야 하므로 신고된 금액만큼의 부과처분이 존재한다고 하였다. 따라서 당사자는 신고로 확정되었던 과세표준과 세액의 위법도 다툴 수 있다는 원심 판단을 지지하고 피고의 -/
def «90누8244-1» : Facts := { date := 19910726, act := some .increase, actExists := some true }

/-- 91누1547-1 (선고 19911008). 증액경정의 경우 처음의 과세처분은 경정처분의 일부로 흡수되어 소멸하고 오직 경정처분만이 쟁송의 대상이 되며, 처음의 처분이 확정된 뒤에 증액경정이 있어도 경정처분에 대한 소송에서 처음 처분의 과세표준과 세액의 위법을 다툴 수 있다고 하였다. 1987.12.31. 부과처분 뒤 1988.3.16. 증액경정처분이 있었으므로 1988.3.16.자 경정처분을 쟁송대 -/
def «91누1547-1» : Facts := { date := 19880316, act := some .increase }

/-- 92누7580-1 (선고 19921222). 국세징수법 제81조 제1항 제3호, 같은법시행령 제79조는 세무서장에게 압류재산의 매각대금을 담보권자에게 우선순위에 따라 배분할 공법상의 의무를 부과한 것이므로 그 규정에 따른 담보권자의 매각대금배분신청을 거부한 행위는 행정쟁송의 대상인 거부처분에 해당한다고 하였다. 나아가 거부처분이 위법하다는 원심 판단을 지지하였다. -/
def «92누7580-1» : Facts := { date := 19921222, act := some .refusal, basis := some .statute }

/-- 93누9989-1 (선고 19931109). 감액경정처분은 당초 부과처분과 별개 독립의 과세처분이 아니라 당초 부과처분의 변경으로서 세액의 일부취소라는 유리한 효과를 가져오는 처분이므로, 남은 부분을 다투는 경우 항고소송의 대상은 당초 부과처분 중 취소되지 않고 남은 부분이고 경정결정은 대상이 아니라고 하였다. 감액된 세액과 종전과 동일한 납기를 기재한 납세고지서의 재발급은 새로운 부과처분이 아니라  -/
def «93누9989-1» : Facts := { date := 19911125, act := some .decrease }

/-- 97누16329-1 (선고 19990528). 증액경정처분이 되면 당초처분은 흡수되어 소멸하고 오직 경정처분만이 쟁송의 대상이 되며 차액만을 추가 고지한 경우에도 같다고 하였다. 감액한 제2차 결정은 납세고지서로 통지된 바 없어 제2차 처분이 존재하지 않으므로, 차액만 기재한 제3차 처분은 납세고지서의 객관적 의미상 제1차 처분에 대한 증액경정처분이고 제1차 처분은 이에 흡수·소멸되었다고 보았다. 제3 -/
def «97누16329-1» : Facts := { date := 19930805, act := some .increase }

theorem «84누288-3_ok» : calibrated «84누288-3» = lawful := by decide
theorem «86누147-1_ok» : calibrated «86누147-1» = lawful := by decide
theorem «84누134-1_ok» : calibrated «84누134-1» = unlawful := by decide
theorem «83누112-1_fail» : calibrated «83누112-1» ≠ lawful := by decide
theorem «90누6903-1_ok» : calibrated «90누6903-1» = lawful := by decide
theorem «90누5771-1_ok» : calibrated «90누5771-1» = unlawful := by decide
theorem «90누8244-1_ok» : calibrated «90누8244-1» = lawful := by decide
theorem «91누1547-1_ok» : calibrated «91누1547-1» = lawful := by decide
theorem «92누7580-1_ok» : calibrated «92누7580-1» = lawful := by decide
theorem «93누9989-1_ok» : calibrated «93누9989-1» = unlawful := by decide
theorem «97누16329-1_ok» : calibrated «97누16329-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «84누288-3_literal» : literal «84누288-3» = lawful := by decide
theorem «86누147-1_literal» : literal «86누147-1» = lawful := by decide
theorem «84누134-1_literal» : literal «84누134-1» = unlawful := by decide
theorem «83누112-1_literal» : literal «83누112-1» = lawful := by decide
theorem «90누6903-1_literal» : literal «90누6903-1» = lawful := by decide
theorem «90누5771-1_literal_fails» : literal «90누5771-1» ≠ unlawful := by decide
theorem «90누8244-1_literal» : literal «90누8244-1» = lawful := by decide
theorem «91누1547-1_literal» : literal «91누1547-1» = lawful := by decide
theorem «92누7580-1_literal» : literal «92누7580-1» = lawful := by decide
theorem «93누9989-1_literal_fails» : literal «93누9989-1» ≠ unlawful := by decide
theorem «97누16329-1_literal» : literal «97누16329-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("84누288-3", «84누288-3», lawful),
  ("86누147-1", «86누147-1», lawful),
  ("84누134-1", «84누134-1», unlawful),
  ("83누112-1", «83누112-1», lawful),
  ("90누6903-1", «90누6903-1», lawful),
  ("90누5771-1", «90누5771-1», unlawful),
  ("90누8244-1", «90누8244-1», lawful),
  ("91누1547-1", «91누1547-1», lawful),
  ("92누7580-1", «92누7580-1», lawful),
  ("93누9989-1", «93누9989-1», unlawful),
  ("97누16329-1", «97누16329-1», lawful)
]

end VJK.Admin.TaxAction.Holdout
