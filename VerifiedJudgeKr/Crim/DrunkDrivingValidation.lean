import VerifiedJudgeKr.Crim.DrunkDriving

/-!
# 음주운전·음주측정거부 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/dui44/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Crim.DrunkDriving.Validation

open Verdict

/-- 2014도16051-1 (선고 20150709). 원심은 운전자가 호흡측정 결과에 불복한 경우에만 혈액채취 재측정이 허용된다고 보아 혈액감정 결과 등을 위법수집증거로 배제하고 음주운전 부분을 무죄로 보았다. 대법원은 호흡측정 결과에 오류가 있다고 인정할 객관적·합리적 사정이 있고 운전자의 자발적 동의로 채혈한 경우 적법하다고 보아, 이 사건 채혈과 혈액측정 결과(0.239%)의 증거능력을 인정하고 원심을  -/
def «2014도16051-1» : Facts := { date := 20130602, kind := .drunk, bacMilli := some 239, driving := some true, onRoad := some true, lawfulRequest := some true }

/-- 2013도8481-1 (선고 20151224). 경찰관들이 동행을 거절하는 피고인의 팔을 잡아끌고 교통조사계로 데려간 것은 위법한 강제연행이므로 그 상태에서의 음주측정요구도 위법하다. 따라서 이에 불응하였다고 음주측정불응죄로 처벌할 수 없다는 원심을 수긍하였다. -/
def «2013도8481-1» : Facts := { date := 20120529, kind := .refusal, refused := some true, lawfulRequest := some false }

/-- 2013도8481-2 (선고 20151224). 파출소 동행은 자발적이어서 측정요구가 위법한 체포 상태에서 이루어진 것은 아니나, 갑작스러운 측정요구에 운전 사실을 다투며 1회 불응하였고 경찰관이 더 이상 측정을 요구하지 않았으며 불이익 고지나 적발보고서 작성도 없었다. 이 1회 불응만으로는 측정불응의사가 객관적으로 명백하다고 할 수 없어 무죄로 본 원심을 수긍하였다. -/
def «2013도8481-2» : Facts := { date := 20120529, kind := .refusal, refused := some false, lawfulRequest := some true }

/-- 2015도2798-1 (선고 20160928). 피고인이 자발적으로 순찰차에 탑승하였고 이동 중 하차를 요구했으나 설명을 듣고 빨리 가자고 요구하였으므로 임의동행이 적법하고 그 후의 음주측정 결과는 증거능력이 있다고 본 원심을 수긍하였다. 경찰관 증언 중 피고인 진술 부분의 증거능력도 인정하여 음주운전 유죄를 유지하였다. -/
def «2015도2798-1» : Facts := { date := 20160928, kind := .drunk, driving := some true, lawfulRequest := some true }

/-- 2016도16121-1 (선고 20170608). 원심이 면전에서 음주측정기에 의한 측정을 요구하였는지만을 기준으로 불응이 아니라고 본 부분은 법리오해라고 지적하였다(음주감지기 시험 거부도 측정불응이 될 수 있음). 그러나 운전 종료 후 약 2시간이 지났고 현장에서 술을 마셨을 가능성이 있어 술에 취한 상태에서 운전하였다고 인정할 상당한 이유가 부족하므로 무죄 결론은 정당하다고 하였다. -/
def «2016도16121-1» : Facts := { date := 20170608, kind := .refusal, driving := some true, suspicion := some false }

/-- 2017도5115-1 (선고 20170615). 원심은 음주측정기에 의한 측정 요구에 불응한 사실이 없고 음주감지기는 음주측정기와 동일하지 않다는 이유로 무죄로 보았다. 대법원은 음주감지기 시험도 측정의 사전절차로 요구할 수 있고, 목격자 신고·도주 시도·술냄새·붉은 얼굴 등으로 상당한 이유가 있었으며 감지기 시험을 명시적으로 거부하여 측정불응의사가 객관적으로 명백하다고 보아, 음주측정기 측정을 명시적으 -/
def «2017도5115-1» : Facts := { date := 20160611, kind := .refusal, driving := some true, onRoad := some true, suspicion := some true, refused := some true, lawfulRequest := some true }

/-- 2017도661-1 (선고 20170921). 원심은 경찰관이 혈액채취 재측정 가능성을 고지하지 않고 귀가시켜 채혈 기회를 박탈하였다는 등의 이유로 호흡측정 결과(0.047%, 위드마크 역추산 0.053%)의 증명력을 부정하여 무죄로 보았다. 대법원은 불복이 없는 한 재측정은 원칙적으로 허용되지 않고, 경찰관에게 재측정 가능성이나 위드마크 공식 적용 가능성을 고지할 의무가 없으므로 미고지만으로 증명력을 -/
def «2017도661-1» : Facts := { date := 20150607, kind := .drunk, bacMilli := some 47, driving := some true, bacProven := some true, lawfulRequest := some true }

/-- 2018도11378-1 (선고 20181115). 원심은 '2회 이상 위반한 사람'을 유죄판결이 확정된 경우로 보아, 확정되지 않은 2017. 2. 2.자 음주운전을 제외하고 가중처벌 조항 적용 부분을 무죄로 판단하였다. 대법원은 형의 선고나 확정판결이 없어도 2회 이상 음주운전 사실이 인정되면 족하다고 보아 가중처벌 조항을 적용해야 한다며 원심을 파기환송하였다. -/
def «2018도11378-1» : Facts := { date := 20170227, kind := .drunk, bacMilli := some 177, driving := some true, onRoad := some true }

/-- 2017도12949-1 (선고 20181213). 원심은 경찰관이 피고인을 약 5분간 붙잡아 둔 것이 위법한 체포이고 그 상태의 측정요구도 위법하다며 무죄로 보았다. 대법원은 피고인에게 음주운전의 상당한 이유가 있었고 감지기 반응 후 측정을 위한 일련의 요구에 불응하면 측정거부가 될 수 있으므로, 현장 이탈 시도 시점에 이미 측정거부죄가 성립하고 이후 제지는 성립 후의 사정에 불과한지, 아니면 여전히 불법 -/
def «2017도12949-1» : Facts := { date := 20160502, kind := .refusal, driving := some true, suspicion := some true }

/-- 2018도6870-1 (선고 20181227). 원심은 소년보호사건 송치처분 사실만으로는 위반 전력에 포함되지 않는다고 보아 가중처벌 조항 적용 부분을 무죄로 판단하였다. 대법원은 음주운전 사실 자체가 인정되면 보호처분 전력도 위반 전력에 포함되므로 특별한 사정이 없는 한 2회 위반 전력이 인정되어 가중처벌 조항을 적용해야 한다며 원심을 파기환송하였다. -/
def «2018도6870-1» : Facts := { date := 20161009, kind := .drunk, bacMilli := some 134, driving := some true, onRoad := some true }

/-- 2018도6477-1 (선고 20190725). 원심은 상승기 가능성을 들어 운전 당시 0.05% 이상이 합리적 의심 없이 증명되지 않았다며 무죄를 유지하였다. 대법원은 운전 종료 후 5~10분 만에 통상 절차로 측정되었고, 최종 음주 후 20분 경과와 입 헹굼 조치가 있었으며 피고인이 이의하지 않은 점, 감정관 진술은 추측성에 불과한 점 등을 종합하면 상승기 가능성을 감안해도 운전 당시 0.05% 이상 -/
def «2018도6477-1» : Facts := { date := 20170307, kind := .drunk, bacMilli := some 59, driving := some true, onRoad := some true, bacProven := some true }

/-- 2020도7154-1 (선고 20200820). 원심은 피고인이 음주운전의 상당한 이유가 있는 상태에서 3회에 걸친 측정요구에 부는 시늉만 하여 불응하였고 음주운전 전과 2회가 있다며 개정 제148조의2 제1항을 적용하여 유죄로 판단하였다. 대법원은 개정법 시행 이전의 위반 전과도 '2회 이상 위반'에 포함되고 이는 형벌불소급이나 일사부재리 원칙에 위배되지 않는다며 원심을 수긍하였다. -/
def «2020도7154-1» : Facts := { date := 20190804, kind := .refusal, driving := some true, suspicion := some true, refused := some true, lawfulRequest := some true }

/-- 2017도10815-1 (선고 20210114). '운전'에 해당하려면 엔진 시동만으로는 부족하고 발진조작의 완료가 필요하며, 자동차가 고장이나 결함 등으로 애초에 객관적으로 발진할 수 없었던 상태라면 발진조작을 완료하였다고 볼 수 없다. 이에 따라 공소사실을 무죄로 본 제1심을 유지한 원심을 수긍하고 검사의 상고를 기각하였다. -/
def «2017도10815-1» : Facts := { date := 20210114, kind := .drunk, driving := some false }

/-- 2021도12856-1 (선고 20220113). 원심은 0.03% 이상 상태 운전이 합리적 의심 없이 증명되지 않았다며 형사소송법 제325조 후단으로 무죄를 선고하였다. 대법원은 위헌결정으로 적용 조항이 소급 실효되어 제325조 전단('범죄로 되지 아니하는 때')에 따라 무죄를 선고하여야 하므로 후단 적용은 부적절하나 무죄 결론은 정당하다며 검사의 상고를 기각하였다. 혈중알코올농도 증명 문제는 판단하지  -/
def «2021도12856-1» : Facts := { date := 20200326, kind := .drunk, driving := some true }

/-- 2021도17110-1 (선고 20220224). 원심이 적용한 개정 도로교통법 제148조의2 제1항 중 '제44조 제1항을 2회 이상 위반한 사람' 부분은 헌법재판소 2021. 11. 25. 위헌결정의 심판대상은 아니었지만 같은 이유로 비례원칙에 어긋날 수 있으므로, 원심은 위헌 여부나 공소장 변경 필요성 등을 심리했어야 한다며 음주운전 유죄 부분을 파기하였다. -/
def «2021도17110-1» : Facts := { date := 20210505, kind := .drunk, driving := some true, onRoad := some true }

/-- 2022도32-1 (선고 20220630). 원심은 개정 도로교통법 제148조의2 제1항, 제44조 제1항을 적용해 유죄를 유지했으나, 그중 제44조 제1항 위반만을 구성요건으로 하는 부분은 2022. 5. 26. 위헌결정으로 소급 실효되었다. 이 사건은 구법 제148조의2 제1항 중 '제44조 제2항을 위반한 사람으로서 다시 같은 조 제1항을 위반한 사람' 부분이 적용될 사안인데 이는 심판대상은 아 -/
def «2022도32-1» : Facts := { date := 20200519, kind := .drunk, driving := some true }

/-- 2020도6417-1 (선고 20231228). 원심은 사고 후 측정치 0.169%에서 피고인에게 가장 유리한 체내흡수율 0.9·위드마크 상수 0.52로 계산한 후행음주 증가분 0.141%를 공제하여 운전 당시 0.028%로 추정하고, 처벌기준치 0.03%에 미달하여 무죄로 판단하였다. 대법원은 이를 수긍하여 검사의 상고를 기각하면서, 의도적 추가음주 문제는 입법적 조치가 필요하나 현재로서는 죄형법정주의 -/
def «2020도6417-1» : Facts := { date := 20190720, kind := .drunk, bacMilli := some 28, driving := some true, bacProven := some false }

/-- 2024도11906-1 (선고 20250718). 원심은 추가음주분을 위드마크 공식으로 공제하면 운전 당시 0.031~0.044%로 처벌기준치를 넘고 상승기도 종료되었다며 유죄로 보았다. 대법원은 검사가 1차 음주 종료시점과 음주량을 증명하지 못해 운전 시점이 상승기일 가능성을 배제할 수 없고, 역추산치 0.031%는 기준치를 근소하게 초과할 뿐이므로 0.03% 이상 상태가 합리적 의심 없이 증명되지 않았 -/
def «2024도11906-1» : Facts := { date := 20230618, kind := .drunk, driving := some true, onRoad := some true, bacProven := some false }

/-- 2025도6752-1 (선고 20251211). 원심은 경찰관의 식당 출입을 위법한 수색으로 보아 그 상태의 음주측정과 정황진술보고서 등을 위법수집증거로 배제하고 무죄로 판단하였다. 대법원은 불특정 다수가 출입 가능한 24시간 식당에 물리력 없이 통상적 방법으로 출입하여 피고인을 찾은 것은 임의수사로 허용되고 이어진 음주측정도 적법하다며 원심을 파기환송하였다(유죄 방향). -/
def «2025도6752-1» : Facts := { date := 20240128, kind := .drunk, driving := some true, onRoad := some true, lawfulRequest := some true }

/-- 2025도8137-1 (선고 20251211). 원심은 상승기 가능성을 이유로 운전 당시 0.03% 이상이 증명되지 않았다며 음주운전 무죄, 교특법위반(치상) 공소기각을 선고하였다. 대법원은 통상적 단속 절차로 운전 종료 약 12분 후 측정되었고 입 헹굼 후 이의 없이 측정한 점, 말 더듬거림·비틀거림 및 사고 경위 등을 종합하면 상승기 가능성을 감안해도 0.03% 이상으로 보는 것이 경험칙에 부합한다며 -/
def «2025도8137-1» : Facts := { date := 20231009, kind := .drunk, bacMilli := some 37, driving := some true, onRoad := some true, bacProven := some true }

/-- 2025도16613-1 (선고 20261001). 원심은 입헹굼물 미제공은 피고인 귀책이고 신빙성 문제에 불과하며 상승기를 감안해도 0.03% 이상이 인정된다며 유죄를 유지하였다. 대법원은 시행규칙 조항이 법규명령이고 입헹굼물 제공 절차는 형사소송법 제308조의2의 적법절차에 해당하는데, 잠들어 있다는 이유로 이를 이행하지 않고 얻은 호흡측정 결과(0.081%)는 위법수집증거이며 예외에도 해당하지 않아 유 -/
def «2025도16613-1» : Facts := { date := 20231209, kind := .drunk, driving := some true, onRoad := some true, lawfulRequest := some false, bacProven := some false }

theorem «2014도16051-1_ok» : calibrated «2014도16051-1» = lawful := by decide
theorem «2013도8481-1_ok» : calibrated «2013도8481-1» = unlawful := by decide
theorem «2013도8481-2_ok» : calibrated «2013도8481-2» = unlawful := by decide
theorem «2015도2798-1_ok» : calibrated «2015도2798-1» = lawful := by decide
theorem «2016도16121-1_ok» : calibrated «2016도16121-1» = unlawful := by decide
theorem «2017도5115-1_ok» : calibrated «2017도5115-1» = lawful := by decide
theorem «2017도661-1_fail» : calibrated «2017도661-1» ≠ lawful := by decide
theorem «2018도11378-1_ok» : calibrated «2018도11378-1» = lawful := by decide
theorem «2017도12949-1_fail» : calibrated «2017도12949-1» ≠ undetermined := by decide
theorem «2018도6870-1_ok» : calibrated «2018도6870-1» = lawful := by decide
theorem «2018도6477-1_ok» : calibrated «2018도6477-1» = lawful := by decide
theorem «2020도7154-1_ok» : calibrated «2020도7154-1» = lawful := by decide
theorem «2017도10815-1_ok» : calibrated «2017도10815-1» = unlawful := by decide
theorem «2021도12856-1_fail» : calibrated «2021도12856-1» ≠ unlawful := by decide
theorem «2021도17110-1_fail» : calibrated «2021도17110-1» ≠ undetermined := by decide
theorem «2022도32-1_fail» : calibrated «2022도32-1» ≠ undetermined := by decide
theorem «2020도6417-1_ok» : calibrated «2020도6417-1» = unlawful := by decide
theorem «2024도11906-1_ok» : calibrated «2024도11906-1» = unlawful := by decide
theorem «2025도6752-1_ok» : calibrated «2025도6752-1» = lawful := by decide
theorem «2025도8137-1_ok» : calibrated «2025도8137-1» = lawful := by decide
theorem «2025도16613-1_ok» : calibrated «2025도16613-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014도16051-1_literal» : literal «2014도16051-1» = lawful := by decide
theorem «2013도8481-1_literal_fails» : literal «2013도8481-1» ≠ unlawful := by decide
theorem «2013도8481-2_literal» : literal «2013도8481-2» = unlawful := by decide
theorem «2015도2798-1_literal» : literal «2015도2798-1» = lawful := by decide
theorem «2016도16121-1_literal» : literal «2016도16121-1» = unlawful := by decide
theorem «2017도5115-1_literal» : literal «2017도5115-1» = lawful := by decide
theorem «2017도661-1_literal_fails» : literal «2017도661-1» ≠ lawful := by decide
theorem «2018도11378-1_literal» : literal «2018도11378-1» = lawful := by decide
theorem «2017도12949-1_literal_fails» : literal «2017도12949-1» ≠ undetermined := by decide
theorem «2018도6870-1_literal» : literal «2018도6870-1» = lawful := by decide
theorem «2018도6477-1_literal» : literal «2018도6477-1» = lawful := by decide
theorem «2020도7154-1_literal» : literal «2020도7154-1» = lawful := by decide
theorem «2017도10815-1_literal» : literal «2017도10815-1» = unlawful := by decide
theorem «2021도12856-1_literal_fails» : literal «2021도12856-1» ≠ unlawful := by decide
theorem «2021도17110-1_literal_fails» : literal «2021도17110-1» ≠ undetermined := by decide
theorem «2022도32-1_literal_fails» : literal «2022도32-1» ≠ undetermined := by decide
theorem «2020도6417-1_literal» : literal «2020도6417-1» = unlawful := by decide
theorem «2024도11906-1_literal» : literal «2024도11906-1» = unlawful := by decide
theorem «2025도6752-1_literal» : literal «2025도6752-1» = lawful := by decide
theorem «2025도8137-1_literal» : literal «2025도8137-1» = lawful := by decide
theorem «2025도16613-1_literal» : literal «2025도16613-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014도16051-1", «2014도16051-1», lawful),
  ("2013도8481-1", «2013도8481-1», unlawful),
  ("2013도8481-2", «2013도8481-2», unlawful),
  ("2015도2798-1", «2015도2798-1», lawful),
  ("2016도16121-1", «2016도16121-1», unlawful),
  ("2017도5115-1", «2017도5115-1», lawful),
  ("2017도661-1", «2017도661-1», lawful),
  ("2018도11378-1", «2018도11378-1», lawful),
  ("2017도12949-1", «2017도12949-1», undetermined),
  ("2018도6870-1", «2018도6870-1», lawful),
  ("2018도6477-1", «2018도6477-1», lawful),
  ("2020도7154-1", «2020도7154-1», lawful),
  ("2017도10815-1", «2017도10815-1», unlawful),
  ("2021도12856-1", «2021도12856-1», unlawful),
  ("2021도17110-1", «2021도17110-1», undetermined),
  ("2022도32-1", «2022도32-1», undetermined),
  ("2020도6417-1", «2020도6417-1», unlawful),
  ("2024도11906-1", «2024도11906-1», unlawful),
  ("2025도6752-1", «2025도6752-1», lawful),
  ("2025도8137-1", «2025도8137-1», lawful),
  ("2025도16613-1", «2025도16613-1», unlawful)
]

end VJK.Crim.DrunkDriving.Validation
