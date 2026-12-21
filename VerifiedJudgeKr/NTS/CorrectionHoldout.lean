import VerifiedJudgeKr.NTS.Correction

/-!
# 납세의무의 성립·확정과 경정의 효력 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/nts22/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Correction.Holdout

open Verdict

/-- 78누143-1 (선고 19790313). 과세처분이 있고 그에 의하여 납세의무자가 확정되려면 적어도 납세의무자에 대한 납세의 고지가 있어야 하는데, 원고들을 납세의무자로 명시하지 않은 과세결정과 고지서 발부만으로는 원고들에 대한 구체적 과세처분이 있다고 볼 수 없다는 원심(과세처분 부존재확인 인용)을 정당하다고 하였다. 1976.3.15. 고지서는 '조송미 외 2인' 앞으로 발부된 것이어서 원고들 -/
def «78누143-1» : Facts := { date := 19760315, dispute := some .needsFixing, tax := some .govAssessed, ref := some 19760618, returned := some false }

/-- 79누145-1 (선고 19800129). 원심은 피고 직원의 권고행위(사실행위)를 대상으로 한 소로 보아 부적법하다고 하였다. 대법원은 영업세는 신고·납부만으로 확정되지 않고 부과결정처분으로 확정되므로 이 소는 조세채무를 확정시키는 부과처분을 다투는 것으로 보아야 하고, 결정일 1977.3.15. 기준으로 이의신청(1977.5.9.)도 기간 내라고 하여 파기환송하였다. 납세고지는 없었고(자진납부로 -/
def «79누145-1» : Facts := { date := 19770315, dispute := some .noticeNature, tax := some .govAssessed, returnDate := some 19770120, returned := some true, sameAsReturn := some true }

/-- 83누43-1 (선고 19830614). 조세채무는 과세요건의 충족으로 당연히 자동적으로 성립하므로 납세의무자가 건축금지 해제사실을 알았는지와 무관하게 성립한다는 원심을 정당하다고 하였다. 군사시설보호구역 해제는 개별 통지를 요하지 않으므로 통지 없이 한 과세처분에 절차상 하자가 있다는 주장도 배척. 처분일·과세기준일은 판결문에 없다. -/
def «83누43-1» : Facts := { date := 19830614, dispute := some .needsAccrual, tax := some .govAssessed, returned := some false }

/-- 83누279-1 (선고 19850122). 조세채무는 과세요건이 충족되면 과세관청이나 납세의무자의 특별한 행위 없이 당연히 자동적으로 성립하므로 원고가 해제사실을 알았는지와 무관하게 성립한다는 원심을 정당하다고 하였다. 처분일·과세기준일은 판결문에 없다. -/
def «83누279-1» : Facts := { date := 19850122, dispute := some .needsAccrual, tax := some .govAssessed, returned := some false }

/-- 87누607-1 (선고 19871110). 원심은 합의해제로 물권변동이 소급 소멸하여 증여에 의한 재산취득이 처음부터 없었다고 보아 과세처분을 위법하다고 하였다. 대법원은 재산 취득으로 조세채권이 발생한 뒤의 합의해제는 이미 발생한 조세채권에 영향을 줄 수 없다고 하여 파기환송하였다(파기환송, 대법원 법리 방향으로 기재). 처분일은 판결문에 없다. accrual_event_date는 원심이 확정한  -/
def «87누607-1» : Facts := { date := 19871110, dispute := some .needsAccrual, tax := some .govAssessed, eventDate := some 19831231, returned := some false }

/-- 88누8715-1 (선고 19890613). 환송 후 원심이 조세채권 발생 뒤의 합의해제는 이미 발생한 조세채권에 영향이 없다고 판단한 것을 정당하다고 하였다. 토지 증여의 취득시기는 소유권이전등기일(1983.12.31.)이라는 원심도 지지. event_date·assessment_date는 판결문이 '과세당시'라고 적은 1986.3.17. -/
def «88누8715-1» : Facts := { date := 19860317, dispute := some .needsAccrual, tax := some .govAssessed, eventDate := some 19831231, assessDate := some 19860317, returned := some false }

/-- 88누7996-1 (선고 19891110). 원심은 나머지 4인을 특정하지 않고 1인에게만 송달하였으므로 4인에 대한 부과처분이 있다고 보기 어렵다고 하여 부존재확인 청구를 인용하였다. 대법원은 1982년 개정 상속세법 제25조의2에 의한 결정통지는 납세의무를 확정시키는 납세고지이고 시행령 제19조 제2항 각호의 1인에게 통지하면 그 효력이 상속인 모두에게 미치므로, 고지방법의 하자로 처분이 위법할  -/
def «88누7996-1» : Facts := { date := 19860529, dispute := some .needsFixing, tax := some .govAssessed, eventDate := some 19810309, assessDate := some 19860529, returned := some false }

/-- 86누369-1 (선고 19900213). 원심은 재판상 화해로 대금이 증액되고 이행기가 달라졌다는 이유로 최초 중도금 수령일을 양도시기로 볼 수 없다고 하여 양도소득세 부과를 적법하다고 보았다. 대법원은 납세의무는 과세요건 완성 시에 성립하고 과세는 그 당시 유효한 법률에 의해야 하는데, 중도금 일부를 받은 때 과세요건이 완성되었으므로 특별조치세법이 적용되고 소득세법에 의한 양도소득세를 부과할 수 -/
def «86누369-1» : Facts := { date := 19900213, dispute := some .lawApplies, tax := some .capitalGains, ref := some 19750101, returned := some false }

/-- 90누6477-1 (선고 19910125). 증여세는 증여에 의하여 재산을 취득하는 때에 성립하므로 등기를 요하는 부동산 증여는 민법 제187조의 경우를 제외하고 등기일이 취득일로서 증여시기라고 하였다. 매수대금을 증여받았다는 원고 주장을 배척하고 토지의 증여시기를 원고 명의 소유권이전등기가 경료된 때로 본 원심을 지지하였다. 등기는 1988.3.22.부터 5.28.까지 사이에 경료되었고(accrua -/
def «90누6477-1» : Facts := { date := 19910125, dispute := some .needsAccrual, tax := some .govAssessed, eventDate := some 19880528 }

/-- 92누848-1 (선고 19920724). 수시부과되는 특별부가세의 납세의무는 수시부과할 사유가 발생하는 때에 일응 성립하지만, 양도행위가 완성되어 소득이 확정되어 있음을 전제로 하므로 잔대금이 청산되지 않은 이상 납세의무는 성립하지 않는다고 하였다. 1989.12.20. 방위세 수시부과처분 당시 양도대금 청산이 이루어지지 않아 납세의무가 성립하지 않았다고 본 원심을 지지하였다. 다투는 처분은 법인 -/
def «92누848-1» : Facts := { date := 19891220, dispute := some .needsAccrual, tax := some .corp, assessDate := some 19891220, ref := some 19891220, returned := some false }

/-- 91누13670-3 (선고 19920908). 법인세 납세의무는 사업연도가 종료하는 때 성립하므로 과세기간 진행 중 새로운 해석이 있으면 과세기간 전체 소득에 종료 당시의 새 해석을 적용하는 것이 원칙이고 소급과세가 아니라고 하였다. 납세의무 성립일이 1987.12.31.이라면 그 전의 1987.9.10., 11.10., 11.18.자 예규를 적용하는 것은 소급과세가 아니고, 1988.3.1. 제정 기 -/
def «91누13670-3» : Facts := { date := 19920908, dispute := some .lawApplies, tax := some .corp, periodEnd := some 19871231, ref := some 19871110, returned := some false }

/-- 97누18479-1 (선고 19980227). 당초 납세고지서에 산출근거 등을 빠짐없이 기재한 이상 감액경정 통지에 이를 다시 기재하지 않았다고 위법하지 않고, 원고는 당초 부과처분 중 감액되어 잔존하는 56,358,700원 부분의 취소를 구하고 있으므로 설사 감액경정 통지가 부적법하여 효력이 없더라도 취소대상인 당초 부과처분은 유효하게 존재한다고 하였다. 같은 취지의 원심을 지지하였다. 지침 표의 뜻 -/
def «97누18479-1» : Facts := { date := 19960125, dispute := some .corrTarget, tax := some .capitalGains, periodEnd := some 19911231, assessDate := some 19951216, returned := some false, corr := some .decrease, target := some .original }

theorem «78누143-1_fail» : calibrated «78누143-1» ≠ unlawful := by decide
theorem «79누145-1_ok» : calibrated «79누145-1» = unlawful := by decide
theorem «83누43-1_fail» : calibrated «83누43-1» ≠ lawful := by decide
theorem «83누279-1_fail» : calibrated «83누279-1» ≠ lawful := by decide
theorem «87누607-1_ok» : calibrated «87누607-1» = lawful := by decide
theorem «88누8715-1_ok» : calibrated «88누8715-1» = lawful := by decide
theorem «88누7996-1_ok» : calibrated «88누7996-1» = lawful := by decide
theorem «86누369-1_fail» : calibrated «86누369-1» ≠ unlawful := by decide
theorem «90누6477-1_ok» : calibrated «90누6477-1» = lawful := by decide
theorem «92누848-1_fail» : calibrated «92누848-1» ≠ unlawful := by decide
theorem «91누13670-3_ok» : calibrated «91누13670-3» = lawful := by decide
theorem «97누18479-1_ok» : calibrated «97누18479-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «78누143-1_literal_fails» : literal «78누143-1» ≠ unlawful := by decide
theorem «79누145-1_literal» : literal «79누145-1» = unlawful := by decide
theorem «83누43-1_literal_fails» : literal «83누43-1» ≠ lawful := by decide
theorem «83누279-1_literal_fails» : literal «83누279-1» ≠ lawful := by decide
theorem «87누607-1_literal» : literal «87누607-1» = lawful := by decide
theorem «88누8715-1_literal» : literal «88누8715-1» = lawful := by decide
theorem «88누7996-1_literal» : literal «88누7996-1» = lawful := by decide
theorem «86누369-1_literal_fails» : literal «86누369-1» ≠ unlawful := by decide
theorem «90누6477-1_literal» : literal «90누6477-1» = lawful := by decide
theorem «92누848-1_literal_fails» : literal «92누848-1» ≠ unlawful := by decide
theorem «91누13670-3_literal» : literal «91누13670-3» = lawful := by decide
theorem «97누18479-1_literal_fails» : literal «97누18479-1» ≠ unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("78누143-1", «78누143-1», unlawful),
  ("79누145-1", «79누145-1», unlawful),
  ("83누43-1", «83누43-1», lawful),
  ("83누279-1", «83누279-1», lawful),
  ("87누607-1", «87누607-1», lawful),
  ("88누8715-1", «88누8715-1», lawful),
  ("88누7996-1", «88누7996-1», lawful),
  ("86누369-1", «86누369-1», unlawful),
  ("90누6477-1", «90누6477-1», lawful),
  ("92누848-1", «92누848-1», unlawful),
  ("91누13670-3", «91누13670-3», lawful),
  ("97누18479-1", «97누18479-1», unlawful)
]

end VJK.NTS.Correction.Holdout
