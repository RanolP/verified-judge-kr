import VerifiedJudgeKr.NTS.Appeal

/-!
# 조세 불복 전심절차·청구기간·제소기간 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/nts55/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Appeal.Holdout

open Verdict

/-- 79누51-1 (선고 19790612). 대법원은 국세기본법 제56조가 심판청구 결정의 내용(각하·기각·취소 등)을 묻지 않고 소정 기간 내에 소를 제기할 것만 요구하므로, 소정 기간 내에 소정 재결청에 형식을 갖춘 청구를 한 이상 보정요구 불응으로 각하되더라도 전심 요건을 갖춘 것이라는 원심 판단을 정당하다고 하였다. 심판청구를 거치지 않아 소가 부적법하다는 피고의 본안전 항변을 배척한 원심을  -/
def «79누51-1» : Facts := { tax := some .national, tribunal := some true }

/-- 82누315-1 (선고 19821214). 대법원은 원고가 심사청구·심판청구에서 본세 부분에 대하여는 불복사유를 전혀 기재하지 않고 가산세 부과처분만 위법하다고 하였고, 심판청구 기각결정을 1976. 6. 1. 송달받은 뒤 1976. 6. 22. 가산세 부분 취소의 소를 제기하였다가 1976. 8. 26. 청구를 변경하여 부과처분 전부(본세 포함)의 취소를 구한 것이라면, 본세 부분은 전심절차를 거 -/
def «82누315-1» : Facts := { date := some 19760622, tax := some .national, review := some false, tribunal := some false, relatedExhausted := some true, commonGround := some false, suitBase := some 19760601, suitFiled := some 19760622, suitAmended := some 19760826, relatedBy := some .self }

/-- 82누315-2 (선고 19821214). 대법원은 원심 확정 사실로 원고가 가산세 부과처분에 대하여 심사청구·심판청구를 하였고 심판청구 기각결정을 1976. 6. 1. 송달받은 후 60일 이내인 1976. 6. 22. 소를 제기하였다고 적었다. 가산세 부분은 본안 판단(가산세 부과처분 위법)까지 나아가 피고 상고를 기각하였다. [추출 주의] 가산세 부분의 적법성에 관한 별도 판시는 없고 위 사실  -/
def «82누315-2» : Facts := { date := some 19760622, tax := some .national, review := some true, tribunal := some true, suitBase := some 19760601, suitFiled := some 19760622 }

/-- 82누399-1 (선고 19821214). 피고가 1980. 9. 6. 송달한 납세고지서를 1980. 9. 8. 회수하고 납부기한을 달리한 새 납세고지서를 같은 날 교부하였다면 당초 납세고지는 철회되고 새로운 납세고지를 한 것이므로, 심사청구기간은 새 납세고지서를 교부받은 1980. 9. 8.을 기준으로 산정하여야 한다는 원심 판단을 정당하다고 하였다. 심사청구기간 산정에 관한 법리오해라는 피고의  -/
def «82누399-1» : Facts := { date := some 19800908, tax := some .national, claimBase := some 19800908 }

/-- 84누175-1 (선고 19840529). 대법원은 행정처분의 당연무효를 선언하는 의미에서 취소를 청구하는 경우에도 소원의 전치와 제소기간 준수 등 취소소송의 제소요건을 갖추어야 하므로, 원심이 확정한 대로 과세처분 취소를 구하는 이 사건 소가 제소기간을 도과한 것이라면 각하를 면할 수 없다고 하여 소를 각하한 원심을 지지하였다. [추출 주의] 판결문에는 '제소기간을 도과'하였다는 원심 확정만 있고 -/
def «84누175-1» : Facts := { tax := some .national, suitTimely := some false }

/-- 85누304-1 (선고 19850723). 대법원은 국세처분에 관한 행정소송은 전치요건으로 심사 및 심판절차를 경유하여야 하는데, 원고는 양도소득세 부과처분에 대한 이의신청이 신청기간 도과를 이유로 각하되자 심사 및 심판청구 없이 바로 소를 제기하였으므로 전치절차를 이천하지 않은 부적법한 소라고 하여 소를 각하한 원심을 지지하였다. 전치절차에 관한 법을 몰랐다는 사정은 적법한 불복사유가 아니라고 하 -/
def «85누304-1» : Facts := { tax := some .national, objection := some true, review := some false, tribunal := some false }

/-- 85누848-1 (선고 19860708). 대법원은 직권으로, 원고가 1984. 6. 28. 심판청구를 하고 90일 이내인 1984. 9. 26.까지 결정 통지를 받지 못하였으므로(1984. 9. 28.에야 기각결정 통지를 받음) 그로부터 60일 이내인 1984. 11. 25.(일요일)의 다음 날인 1984. 11. 26.까지 소를 제기하여야 하는데 1984. 11. 27. 제기하였으니 제소기간 도 -/
def «85누848-1» : Facts := { date := some 19840628, tax := some .national, tribunal := some true, suitBase := some 19840928, suitFiled := some 19841127, holidays := [19841125] }

/-- 86누490-1 (선고 19870120). 원심은 직권으로 이 사건 소가 국세기본법 제56조 제2항에 따라 심판청구에 대한 결정의 통지를 받은 날부터 60일 내에 제기되지 않았다는 이유로 각하하였다. 대법원은 제소기간 준수 여부는 소송요건으로 직권조사사항이고 본안심리에 들어갔다고 하여 소송요건의 흠결을 덮어둘 수 없다고 하여 원심을 지지하였다. [추출 주의] 날짜는 판결문에 없고, suit_with -/
def «86누490-1» : Facts := { tax := some .national, tribunal := some true, suitTimely := some false }

/-- 86누805-1 (선고 19870310). 대법원은 직권으로, 원고가 1985. 3. 8. 심판청구를 하고 90일 이내인 1985. 6. 6.(공휴일)의 다음 날인 1985. 6. 7.까지 결정 통지를 받지 못하였으므로(1985. 6. 10.에야 기각결정을 받음) 그로부터 60일 이내인 1985. 8. 6.까지 소를 제기하여야 하는데 1985. 8. 7.에야 제기하였으니 특단의 사유가 없는 한 제소 -/
def «86누805-1» : Facts := { date := some 19850308, tax := some .national, tribunal := some true, suitBase := some 19850610, suitFiled := some 19850807, holidays := [19850606] }

/-- 86누667-1 (선고 19870609). 대법원은 상여·배당간주결정이나 소득금액변동통지는 원천징수의무 성립·확정을 위한 예비적 조치에 불과하여 독립하여 전심절차나 항고소송의 대상이 되는 부과처분이 아니므로, 그에 대한 심사청구·심판청구를 거친 것만으로는 갑종근로소득세 등 과세처분에 대하여 전심절차를 거친 것으로 볼 수 없고 달리 과세처분에 대한 전심 경유의 주장·입증도 없다고 하여 소를 부적법하다 -/
def «86누667-1» : Facts := { date := some 19840402, tax := some .national, objection := some false, review := some false, tribunal := some false, relatedExhausted := some true, known := some 19840402, disposed := some 19840402, relatedBy := some .self }

/-- 87누754-1 (선고 19871124). 대법원은 이의신청을 한 날부터 30일 내에 결정 통지가 없으면 기각된 것으로 간주되므로 그 뒤 결정 통지가 있었더라도 심사청구기간은 기각 간주된 날부터 기산하고, 원고의 심사청구는 이의신청 기각 간주일부터 법정 심사청구기간 60일을 도과하여 제기된 것이어서 부적법하다고 하였다. 국세청장이 기간 도과를 간과하고 기각결정(본안 결정)을 하였더라도 전심절차를 적 -/
def «87누754-1» : Facts := { tax := some .national, objection := some true, review := some true, claimTimely := some false }

/-- 85누147-1 (선고 19880223). 원심은 제2·제3과세처분이 제1과세처분과 별개의 처분이고 주장하는 취소사유도 다르다는 이유로 별도 전심절차 없이 청구취지만 변경한 부분의 소를 부적법하다고 하였다. 대법원은 제2·제3과세처분이 제1과세처분에서 고지된 세액의 일부를 별도로 납부고지한 것으로 과세소득의 발생원인·발생연도·세목·납세의무자가 동일하므로, 납세의무 성립시기가 달라 주장되는 취소사유가 -/
def «85누147-1» : Facts := { date := some 19840601, tax := some .national, review := some false, tribunal := some false, relatedExhausted := some true, commonGround := some false, disposed := some 19840601, relatedBy := some .self }

/-- 88누3758-1 (선고 19880927). 국세청장이 비과세농지에 관한 서류 보정을 명하고 불응하자 심사청구를 각하하였다. 대법원은 보정요구는 형식적 요건 불비에 한하고 실질적 요건 심리를 위한 증빙 보정요구 불응으로는 기각할 수 있을 뿐 각하할 수 없으며, 그러한 각하결정은 기각결정이 있었던 것으로 보아 다음 구제수단인 심판청구 또는 행정소송을 제기할 수 있다고 하여, 전심절차를 적법히 거쳤다고  -/
def «88누3758-1» : Facts := { tax := some .national, review := some true }

/-- 88누4379-1 (선고 19890228). 원고는 1986.12.11. 심사청구를 하였고 국세청장은 1987.1.9. 기각결정을 하였으나 원고는 1987.2.20.에야 결정서를 송달받고 1987.4.17. 심판청구를 하였다. 대법원은 결정기간(60일) 내 결정통지가 없어 기각간주된 이상 심판청구기간은 기각간주된 날(1987.2.10.)부터 기산하고, 결정서에 '결정서를 받은 날부터 60일 내 심판청 -/
def «88누4379-1» : Facts := { date := some 19861211, tax := some .national, review := some true, tribunal := some true, claimBase := some 19870210, claimFiled := some 19870417 }

/-- 89누923-1 (선고 19900123). 원고 민병호만 자신을 청구인 대표자로 표시하여 심사청구·심판청구를 거쳤고 나머지 원고들은 자기 이름으로 전심절차를 거치지 않았다. 원심은 나머지 원고들의 소를 부적법하다고 하였으나, 대법원은 공동상속인을 대표하여 상속세 결정통지를 받을 수 있는 자(상속인대표자로 지정되었고 호주상속인인 민병호)가 통지를 받고 전심절차를 거친 이상 나머지 상속인들은 동일한 전 -/
def «89누923-1» : Facts := { tax := some .national, review := some false, tribunal := some false, relatedExhausted := some true, relatedBy := some .coObligor }

/-- 88누6337-1 (선고 19900227). 피고는 1984.2.7. 법인세 등 부과처분과 함께 소득금액변동통지를 하고 1984.3.17. 갑종근로소득세 등 부과처분을 하였다. 원고는 소득금액변동통지에 대하여 심사청구를 하였으나 심사결정(1984.3.30.)은 갑종근로소득세 부과처분에 대하여 아무런 심리·판단을 하지 않았고 심판청구도 소득금액변동통지만을 대상으로 하였으며, 1985.1.24. 소 제기 -/
def «88누6337-1» : Facts := { date := some 19850124, tax := some .national, review := some false, tribunal := some false, relatedExhausted := some true, commonGround := some false, suitFiled := some 19850124, suitAmended := some 19850821, disposed := some 19840317, relatedBy := some .self }

/-- 90누5108-1 (선고 19901023). 원심은 원고가 1988.12.16. 심사청구 기각결정 통지를 받고 1989.2.15. 심판청구를 하여 60일을 하루 도과하였다며 소를 각하하였다. 대법원은 1988.12.16. 수령을 단정할 증거가 원고의 소장 기재뿐이고(결정문은 12.15. 17:00 국세청에서 발송), 원고가 스스로 기간 도과 사실을 아무 설명 없이 소장에 기재하는 것은 이례적이며 피고 -/
def «90누5108-1» : Facts := { date := some 19890215, tax := some .national, review := some true, tribunal := some true, claimFiled := some 19890215 }

/-- 90누6712-1 (선고 19901030). 원고는 적어도 1989.9.21. 심판청구를 하였고(심판청구서에는 1989.9.19. 접수, 심판결정서에는 9.21.로 기재) 국세심판소는 90일 내인 1989.12.20.까지 결정을 하지 않았다. 대법원은 제소기간이 기각간주된 다음날인 1989.12.21.부터 진행하고 그 후 결정서가 송달되어도 달라지지 않는데 원고는 60일을 넘긴 1990.3.16. 소 -/
def «90누6712-1» : Facts := { date := some 19890921, tax := some .national, tribunal := some true, suitBase := some 19891221, suitFiled := some 19900316 }

/-- 90누10216-1 (선고 19911224). 피고는 1988.12.19. 소득금액변동통지를 하고 1989.4.1. 부과처분을 하였으며, 원고는 통지를 받고 심사청구를 하여 1989.4.9. 기각되고 1989.6.3. 심판청구를 하였다. 원심은 전심 불복 대상이 소득금액변동통지(인정상여결정)뿐이라며 소를 각하하였다. 대법원은 심사청구 취지에 뒤따를 과세처분을 예견하여 그 취소까지 구하는 취지가 포함되어 -/
def «90누10216-1» : Facts := { date := some 19890401, tax := some .national, review := some true, tribunal := some true, disposed := some 19890401 }

/-- 91누6016-1 (선고 19920331). 원고는 심사청구·심판청구 등 전심절차를 거치지 않았음을 자인하였고, 1990.11.5. 재무부장관에게 보상금 교부를 요구하는 진정서를 제출하였다. 대법원은 이 처분이 국세기본법 제55조의 처분이어서 행정심판법이 적용되지 않아 불복방법 고지의무가 없고, 이의신청서·심사청구서는 당해 세무서장·그 외 세무서장·지방국세청장·국세청장에게 제출되어야 하므로 재무부장관 -/
def «91누6016-1» : Facts := { date := some 19901105, tax := some .national, objection := some false, review := some false, tribunal := some false, known := some 19901105 }

/-- 91누10695-1 (선고 19920728). 피고는 1987.5.1. 소득금액변동통지를 하고 1987.7.1. 갑종근로소득세 부과처분을 하였으며, 원고는 이의신청(1987.7.1.), 심사청구(1987.9.9.), 심판청구(1987.12.28.)를 하였다. 원심은 이들이 법인세 등 부과처분만을 대상으로 하고 소득금액변동통지를 비의하였을 뿐이어서 갑종근로소득세 부과처분에 대한 전심절차를 마치지 않았고  -/
def «91누10695-1» : Facts := { date := some 19870701, tax := some .national, objection := some true, review := some true, tribunal := some true, disposed := some 19870701 }

/-- 95누14220-1 (선고 19951226). 원심은 원고가 부과처분 통지를 받은 날부터 60일 내에 심사청구를 하지 않았다며 소를 각하하였다. 대법원은 전심절차 경유 여부는 직권조사사항이므로 원고가 스스로 처분을 고지받은 날이 1993.12.21.이라고 진술하고 심사청구서 등에도 같은 취지로 기재되어 있더라도 그것만으로 통지일을 단정할 수 없고, 국세청장과 국세심판소장이 모두 심사청구가 적법한 기간  -/
def «95누14220-1» : Facts := { tax := some .national, review := some true, tribunal := some true }

/-- 95누6328-1 (선고 19960730). 피고는 1992.2.6. 상속세 등 부과처분 후 1992.8.4. 증액경정처분을 하였고, 원고는 이의신청·심사청구·심판청구를 거쳐 1993.3.23. 국세심판소로부터 상속재산가액을 상속개시 당시 현황에 의하여 평가하여 경정한다는 결정을 받아 1993.3.하순경 송달받고도 60일 내에 제소하지 않았다. 피고가 1993.9.2. 감액경정결정을 하자 원고는 이를 -/
def «95누6328-1» : Facts := { date := some 19941116, tax := some .national, objection := some true, review := some true, tribunal := some true, reclaim := some true, suitTimely := some false, suitDecision := some 19930323, suitFiled := some 19941116, disposed := some 19920804 }

/-- 96누7045-1 (선고 19960906). 원심은 원고가 1994.10.10. 취득세 부과처분 통지를 받고 60일이 지난 1994.12.14. 이의신청을 하여 적법한 전심절차를 거치지 않았다며 소를 부적법하다고 하였다. 대법원은 원고의 이의신청서에 1994.10.10. 통지받았다고 기재되어 있더라도 이의신청 결정서·심사청구 결정서는 1994.10.17. 통지받았다고 확정하고 있어 통지일을 1994. -/
def «96누7045-1» : Facts := { date := some 19941214, tax := some .local, objection := some true, review := some true, claimFiled := some 19941214 }

/-- 98두3211-1 (선고 19980526). 피고는 1995.4.1. 상속세를 부과고지하였고 원고들은 심사청구를 거쳐 1995.7.12. 심판청구를 하였다. 국세심판소는 1996.9.5. 일부 항목은 과세가액 불산입·공제하고 채무 및 처분 부동산 가액 등 중 과세가액에 산입할 금액은 재조사하여 경정한다는 결정을 하였고, 원고들 대리인은 1996.9.6. 60일 내 행정소송 제기 가능 문구가 부기된 결 -/
def «98두3211-1» : Facts := { date := some 19970215, tax := some .national, review := some true, tribunal := some true, suitReinvest := some true, suitBase := some 19960906, suitFiled := some 19970215, disposed := some 19950401 }

/-- 96누17998-1 (선고 19980609). 피고는 1991.11.1. 예정과세처분을 하였고 원고들은 적법한 전심절차를 거쳐 1992.11.6. 그 취소소송을 제기하였다. 소송 계속 중 1995.12.5. 정기과세처분이 있자 원고들은 1996.1.22. 정기과세처분 취소로 청구를 변경하고 1996.7.22. 주위적으로 정기과세처분, 예비적으로 예정과세처분 취소로 다시 변경하였다. 원심은 정기과세처분에 -/
def «96누17998-1» : Facts := { date := some 19960122, tax := some .national, review := some false, tribunal := some false, relatedExhausted := some true, commonGround := some true, suitFiled := some 19921106, suitAmended := some 19960122, disposed := some 19951205, relatedBy := some .self }

/-- 97누16329-1 (선고 19990528). 피고는 1992.1.4. 제1차 처분, 1992.8.17. 감액하는 제2차 결정(납세고지서로 통지되지 않아 처분 부존재), 1993.8.5. 제2차 결정과의 차액만 고지한 제3차 처분, 1996.1.10. 증액 부분을 취소하는 제4차 처분을 하였다. 피고는 전심제기기간이 이미 도과된 제1차 처분을 대상으로 한 소여서 부적법하다고 항변하였으나, 원심은 제3차 -/
def «97누16329-1» : Facts := { date := some 19930805, tax := some .national, review := some true, tribunal := some true, relatedExhausted := some false, disposed := some 19930805, relatedBy := some .self }

theorem «79누51-1_ok» : calibrated «79누51-1» = lawful := by decide
theorem «82누315-1_ok» : calibrated «82누315-1» = unlawful := by decide
theorem «82누315-2_ok» : calibrated «82누315-2» = lawful := by decide
theorem «82누399-1_ok» : calibrated «82누399-1» = lawful := by decide
theorem «84누175-1_ok» : calibrated «84누175-1» = unlawful := by decide
theorem «85누304-1_ok» : calibrated «85누304-1» = unlawful := by decide
theorem «85누848-1_fail» : calibrated «85누848-1» ≠ unlawful := by decide
theorem «86누490-1_ok» : calibrated «86누490-1» = unlawful := by decide
theorem «86누805-1_fail» : calibrated «86누805-1» ≠ unlawful := by decide
theorem «86누667-1_ok» : calibrated «86누667-1» = unlawful := by decide
theorem «87누754-1_ok» : calibrated «87누754-1» = unlawful := by decide
theorem «85누147-1_fail» : calibrated «85누147-1» ≠ lawful := by decide
theorem «88누3758-1_ok» : calibrated «88누3758-1» = lawful := by decide
theorem «88누4379-1_ok» : calibrated «88누4379-1» = unlawful := by decide
theorem «89누923-1_fail» : calibrated «89누923-1» ≠ lawful := by decide
theorem «88누6337-1_ok» : calibrated «88누6337-1» = unlawful := by decide
theorem «90누5108-1_fail» : calibrated «90누5108-1» ≠ undetermined := by decide
theorem «90누6712-1_ok» : calibrated «90누6712-1» = unlawful := by decide
theorem «90누10216-1_ok» : calibrated «90누10216-1» = lawful := by decide
theorem «91누6016-1_ok» : calibrated «91누6016-1» = unlawful := by decide
theorem «91누10695-1_ok» : calibrated «91누10695-1» = lawful := by decide
theorem «95누14220-1_fail» : calibrated «95누14220-1» ≠ undetermined := by decide
theorem «95누6328-1_ok» : calibrated «95누6328-1» = unlawful := by decide
theorem «96누7045-1_fail» : calibrated «96누7045-1» ≠ undetermined := by decide
theorem «98두3211-1_fail» : calibrated «98두3211-1» ≠ unlawful := by decide
theorem «96누17998-1_ok» : calibrated «96누17998-1» = lawful := by decide
theorem «97누16329-1_ok» : calibrated «97누16329-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «79누51-1_literal» : literal «79누51-1» = lawful := by decide
theorem «82누315-1_literal» : literal «82누315-1» = unlawful := by decide
theorem «82누315-2_literal» : literal «82누315-2» = lawful := by decide
theorem «82누399-1_literal» : literal «82누399-1» = lawful := by decide
theorem «84누175-1_literal» : literal «84누175-1» = unlawful := by decide
theorem «85누304-1_literal» : literal «85누304-1» = unlawful := by decide
theorem «85누848-1_literal_fails» : literal «85누848-1» ≠ unlawful := by decide
theorem «86누490-1_literal» : literal «86누490-1» = unlawful := by decide
theorem «86누805-1_literal_fails» : literal «86누805-1» ≠ unlawful := by decide
theorem «86누667-1_literal» : literal «86누667-1» = unlawful := by decide
theorem «87누754-1_literal» : literal «87누754-1» = unlawful := by decide
theorem «85누147-1_literal_fails» : literal «85누147-1» ≠ lawful := by decide
theorem «88누3758-1_literal» : literal «88누3758-1» = lawful := by decide
theorem «88누4379-1_literal» : literal «88누4379-1» = unlawful := by decide
theorem «89누923-1_literal_fails» : literal «89누923-1» ≠ lawful := by decide
theorem «88누6337-1_literal» : literal «88누6337-1» = unlawful := by decide
theorem «90누5108-1_literal_fails» : literal «90누5108-1» ≠ undetermined := by decide
theorem «90누6712-1_literal» : literal «90누6712-1» = unlawful := by decide
theorem «90누10216-1_literal» : literal «90누10216-1» = lawful := by decide
theorem «91누6016-1_literal» : literal «91누6016-1» = unlawful := by decide
theorem «91누10695-1_literal» : literal «91누10695-1» = lawful := by decide
theorem «95누14220-1_literal_fails» : literal «95누14220-1» ≠ undetermined := by decide
theorem «95누6328-1_literal» : literal «95누6328-1» = unlawful := by decide
theorem «96누7045-1_literal_fails» : literal «96누7045-1» ≠ undetermined := by decide
theorem «98두3211-1_literal» : literal «98두3211-1» = unlawful := by decide
theorem «96누17998-1_literal_fails» : literal «96누17998-1» ≠ lawful := by decide
theorem «97누16329-1_literal» : literal «97누16329-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("79누51-1", «79누51-1», lawful),
  ("82누315-1", «82누315-1», unlawful),
  ("82누315-2", «82누315-2», lawful),
  ("82누399-1", «82누399-1», lawful),
  ("84누175-1", «84누175-1», unlawful),
  ("85누304-1", «85누304-1», unlawful),
  ("85누848-1", «85누848-1», unlawful),
  ("86누490-1", «86누490-1», unlawful),
  ("86누805-1", «86누805-1», unlawful),
  ("86누667-1", «86누667-1», unlawful),
  ("87누754-1", «87누754-1», unlawful),
  ("85누147-1", «85누147-1», lawful),
  ("88누3758-1", «88누3758-1», lawful),
  ("88누4379-1", «88누4379-1», unlawful),
  ("89누923-1", «89누923-1», lawful),
  ("88누6337-1", «88누6337-1», unlawful),
  ("90누5108-1", «90누5108-1», undetermined),
  ("90누6712-1", «90누6712-1», unlawful),
  ("90누10216-1", «90누10216-1», lawful),
  ("91누6016-1", «91누6016-1», unlawful),
  ("91누10695-1", «91누10695-1», lawful),
  ("95누14220-1", «95누14220-1», undetermined),
  ("95누6328-1", «95누6328-1», unlawful),
  ("96누7045-1", «96누7045-1», undetermined),
  ("98두3211-1", «98두3211-1», unlawful),
  ("96누17998-1", «96누17998-1», lawful),
  ("97누16329-1", «97누16329-1», lawful)
]

end VJK.NTS.Appeal.Holdout
