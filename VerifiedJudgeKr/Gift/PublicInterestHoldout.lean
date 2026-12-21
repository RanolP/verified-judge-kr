import VerifiedJudgeKr.Gift.PublicInterest

/-!
# 공익법인 출연재산 과세가액 불산입·사후관리 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/gift48/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.PublicInterest.Holdout

open Verdict

/-- 83누578-1 (선고 19840911). 원심은 평가액을 영으로 하여 형식상 출연했으므로 출연이 아니라고 보았다. 대법원은 채권을 재단법인의 목적재산으로 출연한 이상 당사자의 평가액에 따라 출연의 효과가 좌우되지 않고, 채권이 소멸했거나 회수 불가능해 재산가치가 전혀 없는 경우에만 출연이 없다고 볼 수 있다고 하여 이 부분 원고 패소 부분을 파기환송했다. 출연이 허위표시라면 효력을 부인할 수 있으 -/
def «83누578-1» : Facts := { ground := .inheritance, date := 19791018, deathDate := some 19791018 }

/-- 83누578-2 (선고 19840911). 피상속인은 1979. 10. 18. 사망 전에 대여금 채권을 회사 손실 전보에 우선 충당하고 잔액을 사회사업 재단에 희사하거나 육영 목적 재단법인을 설립해 출연한다는 유언을 했고, 유언집행인이 1980. 12. 8. 설립허가를 받아 재단법인을 설립하며 이 채권을 출연재산에 포함했다(평가액 0 표시). 대법원은 민법 제48조 제2항에 따라 채권이 사망 시에  -/
def «83누578-2» : Facts := { ground := .inheritance, date := 19791018, deathDate := some 19791018, performed := some true, decedentPledge := some true, reverted := some false }

/-- 85누355-1 (선고 19870224). 원심은 '의료인이 출연하고 그 출연자만이 이사로 된 법인'이 아니므로 공익사업에 출연한 재산이 아니라고 보아 처분이 적법하다고 했다. 대법원은 출연자인 의료인이 이사가 된 것은 공익법인성 부인사유가 아니고, 당해 공익사업과 특별한 관계가 없는 비의료인이 함께 이사가 되는 경우에도 공익법인에 해당한다고 하여, 비의료인 이사 3명이 법인과 특별한 관계가 있는  -/
def «85누355-1» : Facts := { ground := .gift, date := 19870224 }

/-- 90누1062-2 (선고 19900525). 원심은 증여 사실을 인정하기 어렵고, 설사 증여 약정이 있었더라도 피상속인이 생전에 소유권이전등기를 해 주지 않았고 상속인들도 상속세 신고기한은 물론 원심 변론종결 시까지 등기절차를 이행하지 않아 출연이 현실적으로 이행되지 않았으므로 과세가액에 산입해야 한다고 했고, 대법원은 이를 지지했다(상고기각). 1987. 8. 14. 상속인들이 사단법인에 소유권이전 -/
def «90누1062-2» : Facts := { ground := .inheritance, date := 19900525, performed := some false, decedentPledge := some true, delayLegal := some false, inDeadline := some false }

/-- 91누9046-1 (선고 19920214). 원고는 1987. 7. 16. 출연받은 토지 15필지를 처분허가(대금 용도: 학교시설자금)를 받아 1987. 9. 12.경부터 1988. 9. 29.경까지 합계 2,414,458,000원에 매도했는데, 차액 356,516,130원은 출연자 중 1인인 이사장이 개인 통장에 입금했고 과세처분 뒤 관할 관청의 시정지시가 있자 1990. 7. 11. 비로소 장부에 -/
def «91누9046-1» : Facts := { ground := .notUsed, date := 19920214, receivedDate := some 19870716, used := some false, usedInTime := some false }

/-- 91누4355-1 (선고 19920922). 원고는 1982. 3. 12. 설립등기된 의료법인으로, 피고는 1987. 9. 1. 2년 내 미사용을 이유로 과세했다(event_date는 처분일). 원고는 토지가 군사보호지역이었고 가압류되어 병원을 지을 수 없어 1986년 말 다른 지역의 의원을 인수하며 2억 원을 썼다고 주장했으나, 원심은 설립허가조건과 다른 병원 인수는 출연목적 사용이 아니고 2년이  -/
def «91누4355-1» : Facts := { ground := .notUsed, date := 19870901, used := some false, usedInTime := some false, recognized := some false, reported := some false }

/-- 92누17716-1 (선고 19930527). 대법원은 시행령 제3조의2 제7항 제2호가 법 제8조의2 제4항의 위임을 받아 과세대상의 구체적 범위를 정한 것으로 조세법률주의에 위반되지 않는다고 하여 같은 취지의 원심을 지지하고 재단법인의 상고를 기각하였다. 판결문에는 운용소득·사용실적 등 구체적 사실관계와 금액, 사업연도가 적혀 있지 않다(시행령 무효 주장만 판단). -/
def «92누17716-1» : Facts := { ground := .income, date := 19930527 }

/-- 96누7700-1 (선고 19961210). 대법원은 시행령 제3조의2 제2항 및 시행규칙 제3조의2가 공익사업의 종류를 예시한 것이 아니라 한정한 규정이라고 보았다. 원고가 운영하는 사업이 위 각 호 어느 것에도 해당하지 않아 법 제8조의2 제1항 제1호의 공익사업으로 볼 수 없다고 한 원심 판단을 정당하다고 하여 상고를 기각하였다. 출연받은 날은 판결문에 없다. -/
def «96누7700-1» : Facts := { ground := .gift, date := 19961210, publicEntity := some false }

/-- 96누10461-1 (선고 19970124). 대법원은 법 제8조의2 제6항이 포괄위임이 아니고, 상속인 출연의 요건으로 신고기한 내 출연과 출연 상속인이 그 법인의 이사가 되지 않을 것 등을 정한 시행령 제3조의2 제13항 제1, 2호가 조세법률주의나 평등원칙에 반하지 않는다고 하여 원심을 지지하였다. 원고 1이 장학재단 이사장으로 취임하여 제13항 제2호 요건을 충족하지 못한 이상 출연재산 전부가  -/
def «96누10461-1» : Facts := { ground := .inheritance, date := 19970124, performed := some true, decedentPledge := some false }

/-- 96누2644-1 (선고 19970211). 대법원은 시행령 제3조의2 제13항 제2호의 공익사업은 교육법에 의한 교육기관을 운영하는 사업을 제외한 공익사업을 뜻한다고 해석하였다. 따라서 상속인이 교육기관 운영 사업에 상속재산을 출연한 경우 그 상속인이 이사가 되거나 사업운영에 관여하는지는 과세가액 산입 여부 판단에서 고려할 사항이 아니라고 하여 같은 취지의 원심을 지지하고 과세관청의 상고를 기각하였 -/
def «96누2644-1» : Facts := { ground := .inheritance, date := 19970211, performed := some true, decedentPledge := some false }

/-- 96누3494-1 (선고 19970613). 대법원은 사용에 장기간을 요하는 사실을 주무부장관이 인정하면 증여세 부과대상에서 당연히 제외되고 세무서장 보고로 비로소 제외되는 것이 아니라고 하였다. 원고가 보건사회부장관이 연장승인한 사업추진 기간(1992. 8. 9.~1994. 8. 8.) 내에 출연재산을 전부 출연목적에 사용하였으므로 세무서장에게 보고하지 않았어도 과세대상에서 제외된다는 원심을 지지하 -/
def «96누3494-1» : Facts := { ground := .notUsed, date := 19970613, obstacleEnd := some 19940808, used := some true, usedInTime := some false, obstacle := some true, recognized := some true, reported := some false }

/-- 97누13320-1 (선고 19990514). 파기환송. 원심은 출연재산이 1979. 12. 3. 출연받은 토지에 한정되는데 과세관청이 법인이 신축(1981. 11. 20.)한 건물 등 수익사업부문 자산 전부를 포함해 평가하였으므로 미달 여부를 알 수 없어 과세요건 흠결이라며 처분을 취소하였다. 대법원은 시행규칙 제4조 제1항의 산식[대차대조표상 총자산가액－(부채가액＋당기순이익)]에 따라야 하고, 원고 -/
def «97누13320-1» : Facts := { ground := .income, date := 19920229 }

theorem «83누578-1_ok» : calibrated «83누578-1» = undetermined := by decide
theorem «83누578-2_ok» : calibrated «83누578-2» = unlawful := by decide
theorem «85누355-1_ok» : calibrated «85누355-1» = undetermined := by decide
theorem «90누1062-2_ok» : calibrated «90누1062-2» = lawful := by decide
theorem «91누9046-1_ok» : calibrated «91누9046-1» = lawful := by decide
theorem «91누4355-1_ok» : calibrated «91누4355-1» = lawful := by decide
theorem «92누17716-1_fail» : calibrated «92누17716-1» ≠ lawful := by decide
theorem «96누7700-1_ok» : calibrated «96누7700-1» = lawful := by decide
theorem «96누10461-1_fail» : calibrated «96누10461-1» ≠ lawful := by decide
theorem «96누2644-1_fail» : calibrated «96누2644-1» ≠ unlawful := by decide
theorem «96누3494-1_fail» : calibrated «96누3494-1» ≠ unlawful := by decide
theorem «97누13320-1_fail» : calibrated «97누13320-1» ≠ lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «83누578-1_literal» : literal «83누578-1» = undetermined := by decide
theorem «83누578-2_literal» : literal «83누578-2» = unlawful := by decide
theorem «85누355-1_literal» : literal «85누355-1» = undetermined := by decide
theorem «90누1062-2_literal_fails» : literal «90누1062-2» ≠ lawful := by decide
theorem «91누9046-1_literal» : literal «91누9046-1» = lawful := by decide
theorem «91누4355-1_literal» : literal «91누4355-1» = lawful := by decide
theorem «92누17716-1_literal_fails» : literal «92누17716-1» ≠ lawful := by decide
theorem «96누7700-1_literal» : literal «96누7700-1» = lawful := by decide
theorem «96누10461-1_literal_fails» : literal «96누10461-1» ≠ lawful := by decide
theorem «96누2644-1_literal_fails» : literal «96누2644-1» ≠ unlawful := by decide
theorem «96누3494-1_literal_fails» : literal «96누3494-1» ≠ unlawful := by decide
theorem «97누13320-1_literal_fails» : literal «97누13320-1» ≠ lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("83누578-1", «83누578-1», undetermined),
  ("83누578-2", «83누578-2», unlawful),
  ("85누355-1", «85누355-1», undetermined),
  ("90누1062-2", «90누1062-2», lawful),
  ("91누9046-1", «91누9046-1», lawful),
  ("91누4355-1", «91누4355-1», lawful),
  ("92누17716-1", «92누17716-1», lawful),
  ("96누7700-1", «96누7700-1», lawful),
  ("96누10461-1", «96누10461-1», lawful),
  ("96누2644-1", «96누2644-1», unlawful),
  ("96누3494-1", «96누3494-1», unlawful),
  ("97누13320-1", «97누13320-1», lawful)
]

end VJK.Gift.PublicInterest.Holdout
