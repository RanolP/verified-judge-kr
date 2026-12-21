import VerifiedJudgeKr.Crim.TrafficAccident

/-!
# 교통사고처리 특례 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/traffic3/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Crim.TrafficAccident.Validation

open Verdict

/-- 2012도11431-1 (선고 20150514). 신호위반 과실로 2주 상해를 입혔다는 공소사실에 대해 신호위반 증명이 부족하고 피고인 차량이 공제조합에 가입되어 제4조 제1항 본문 사유가 있다. 원칙적으로 공소기각 사유이나, 실체심리가 완료되어 단서 사유가 없고 달리 제3조 제1항의 죄도 인정되지 않으면 피고인 이익을 위해 무죄를 선고할 수 있다며 무죄 유지 원심을 지지, 검사 상고 기각. -/
def «2012도11431-1» : Facts := { date := 20150514, item := some .signal, injuryOnly := some true, exceptionMet := some false, insured := some true }

/-- 2013도10958-1 (선고 20150528). 신호위반으로 2주 상해와 수리비 약 6,109만 원(대물한도 5천만 원 초과)의 재물손괴를 야기했다는 공소사실에 대해, 신호위반 증거는 증거능력이 없거나 믿기 어려워 신호위반이 인정되지 않는다. 신호위반 외 다른 업무상 과실도 인정할 증거가 없어 피고인 이익을 위한 무죄 유지가 정당하다며 검사 상고 기각. -/
def «2013도10958-1» : Facts := { date := 20150528, item := some .signal, injuryOnly := some true, exceptionMet := some false }

/-- 2015도3107-1 (선고 20151112). 원심은 교차로 직전 백색실선·직진표지가 교차로 내 진로변경도 금지한다며 단서 제1호 해당으로 유죄 인정. 대법원은 교차로 진입 직전 백색실선을 교차로 내 진로변경 금지 안전표지와 동일시할 수 없어 단서 제1호 지시위반 사고가 아니라며 원심 파기환송(연쇄충돌로 보도의 피해자 상해). -/
def «2015도3107-1» : Facts := { date := 20151112, item := some .signal, injuryOnly := some true, exceptionMet := some false }

/-- 2016도18941-1 (선고 20170125). 피고인은 적색신호에 유턴허용구역의 흰색 점선을 넘어 유턴하다 직진 오토바이와 충돌하여 2주 상해를 입혔다. 원심은 흰색 점선에 중앙선 의미가 있다고 전제하되 중앙선 침범이 직접 원인이 아니라며 공소기각 1심을 유지. 대법원은 유턴허용구역의 흰색 점선을 넘은 것은 애초에 중앙선 침범이 아니라며 이유 설시는 부적절하나 결론은 정당하다고 상고 기각. -/
def «2016도18941-1» : Facts := { date := 20150615, item := some .centerline, injuryOnly := some true, exceptionMet := some false }

/-- 2016도17442-1 (선고 20170315). 원심은 보행자 신호가 녹색으로 바뀌었는데도 일시정지하지 않은 과실로 피해자에게 상해를 입혔고 인과관계도 있다며, 보행자 보호의무 위반이 아니라고 보아 공소기각한 1심을 파기환송하였다. 대법원은 횡단보도 진입 선후를 불문하고 일시정지 등으로 보행자 통행을 방해하지 않아야 한다는 법리에 따라 원심을 지지, 피고인 상고 기각. -/
def «2016도17442-1» : Facts := { date := 20170315, item := some .crosswalk, injuryOnly := some true, exceptionMet := some true }

/-- 2016도21034-1 (선고 20170531). 트럭이 완전히 정차되어 있었더라도 사고가 트럭의 이동·정차 과정에서 발생하여 특례법상 교통사고에 해당하고, 트럭이 제4조 제1항의 보험에 가입되어 있으므로 운전자인 피고인 2에 대한 공소기각은 정당하다며 이 부분 검사 상고 기각. -/
def «2016도21034-1» : Facts := { date := 20170531, insured := some true, injuryOnly := some true }

/-- 2016도21034-2 (선고 20170531). 피고인 1은 트럭을 운전하지 않았고 다른 회사의 작업팀장으로서 상하차 작업상 안전조치를 하지 않은 업무상 과실로 기소되었으므로, 공소사실이 인정되면 특례법이 적용되는 운전자가 아니라 형법 제268조의 죄책을 진다. 피고인 2와 같이 특례법을 적용해 공소기각한 1심·원심을 파기하고 1심법원에 환송. -/
def «2016도21034-2» : Facts := { date := 20170531, insured := some true, injuryOnly := some true }

/-- 2017도9392-1 (선고 20171129). 원심은 회전교차로 표지와 유도표시가 회전방향 지시일 뿐 통행금지 안전표지가 아니라며 종합보험 가입을 이유로 공소기각. 대법원은 이들 표지가 화살표 반대방향 진행을 금지하는 안전표지이므로 역주행은 단서 제1호 해당이라며 원심 파기환송. -/
def «2017도9392-1» : Facts := { date := 20160514, item := some .signal, injuryOnly := some true, exceptionMet := some true, insured := some true }

/-- 2017도12194-1 (선고 20171222). 원심은 긴급자동차로서 긴급하고 부득이한 경우였으므로 신호위반이 아니라며 종합보험 가입 및 피해자들의 처벌불원을 이유로 공소기각 1심을 유지. 대법원은 도로교통법 제29조 제2항이 의무 전부를 면제하지 않으므로 교통안전에 특히 주의하여 통행하였는지 심리한 뒤 신호위반 여부를 판단해야 한다며 심리미진으로 파기환송(신호위반 인정 방향). -/
def «2017도12194-1» : Facts := { date := 20150615, item := some .signal, injuryOnly := some true, insured := some true, consent := some true }

/-- 2018도14262-1 (선고 20181227). 원심은 정지선이나 횡단보도가 없으면 황색등화에 교차로 직전 정지의무가 없다며 교특법위반(치상) 및 도로교통법위반(재물손괴)을 모두 무죄로 본 1심을 유지. 대법원은 황색등화 시 교차로 직전에 정지해야 하고 진행 여부를 선택할 수 없으므로 신호위반이라며 원심 파기환송. -/
def «2018도14262-1» : Facts := { date := 20161211, item := some .signal, injuryOnly := some true, exceptionMet := some true }

/-- 2020도8675-1 (선고 20201224). 피고인 차량이 신호기 없는 횡단보도에 진입한 순간 주차차량 뒤에서 피해자가 뛰어 건너기 시작해 충돌하였다. 원심은 일시정지 또는 감속 의무를 게을리한 것이 보행자 보호의무 위반이라며 공소기각 1심을 파기환송하였고, 대법원은 이를 정당하다고 보아 피고인 상고 기각. -/
def «2020도8675-1» : Facts := { date := 20201224, item := some .crosswalk, injuryOnly := some true, exceptionMet := some true }

/-- 2020도17724-1 (선고 20220414). 피고인 화물차가 피해자(14세)보다 먼저 신호기 없는 횡단보도에 진입하였더라도 일시정지 등 보행자 보호의무가 있고, 이를 위반하여 통과한 것은 단서 제6호에 해당하며 그 위반이 사고의 원인이 되었다고 본 원심을 지지, 피고인 상고 기각. -/
def «2020도17724-1» : Facts := { date := 20200204, item := some .crosswalk, injuryOnly := some true, exceptionMet := some true }

/-- 2021도17733-1 (선고 20230629). 원심은 무면허운전 고의가 증명되지 않았다며 도로교통법위반(무면허운전) 무죄, 교특법위반(치상) 공소기각의 1심을 유지. 대법원은 단서 제7호의 '도로교통법 제43조 위반'도 무면허운전죄와 같이 유효한 면허 없음을 알면서 운전한 경우만 의미한다며 검사 상고 기각. -/
def «2021도17733-1» : Facts := { date := 20230629, item := some .unlicensed, injuryOnly := some true, exceptionMet := some false }

/-- 2021도11126-1 (선고 20230717). 피고인은 자전거 운행 중 전방주시 태만으로 보행자를 들이받아 식물인간 상태의 중상해를 입혔고, 성년후견인(배우자)이 가정법원 허가 범위 내에서 합의금 4,000만 원을 받고 1심 판결선고 전 처벌불원서를 제출하였다. 전원합의체 다수의견은 반의사불벌죄에서 성년후견인은 명문 규정 없이 처벌불원의사를 대리할 수 없다며 유죄를 유지한 원심을 지지, 상고 기각(5인 -/
def «2021도11126-1» : Facts := { date := 20181119, injuryOnly := some true, seriousInjury := some true, consent := some false }

/-- 2022도12175-1 (선고 20240620). 피고인이 백색실선을 넘어 진로변경하자 2차로 택시가 급정지하여 승객이 2주 상해를 입었다. 원심은 백색실선이 통행금지 안전표지가 아니고 종합보험에 가입되어 있다며 공소기각 1심을 유지. 전원합의체는 백색실선 진로변경제한선은 단서 제1호의 통행금지 안전표지가 아니어서 처벌특례가 적용된다며 검사 상고 기각하고 2004도1196 등 종전 판례를 변경. -/
def «2022도12175-1» : Facts := { date := 20210709, item := some .signal, injuryOnly := some true, exceptionMet := some false, insured := some true }

/-- 2024도15542-1 (선고 20250313). 피고인이 저수지 준설 공사현장에서 굴착기 작업 중 후방주시 없이 후진하여 근로자에게 상해를 입혔다. 원심은 '차'인 굴착기를 운전하여 후진한 이상 작업수행 중이라도 제4조 제1항 본문 특례가 적용된다며 공소기각하였고, 대법원은 이를 정당하다고 보아 검사 상고 기각. -/
def «2024도15542-1» : Facts := { date := 20250313, injuryOnly := some true, insured := some true }

/-- 2025도1049-2 (선고 20250612). 직권판단으로, 제한속도 초과가 사고의 직접 원인이라 단정할 수 없고 택시가 공제에 가입되어 있어 제4조 제1항 본문에 반한 공소제기로 무효이다. 유죄 원심과 무죄 1심(공소기각했어야 함)을 모두 파기하고 형사소송법 제327조 제2호로 공소기각 자판. -/
def «2025도1049-2» : Facts := { date := 20220722, item := some .speeding, injuryOnly := some true, exceptionMet := some false, insured := some true }

/-- 2024도16742-1 (선고 20250716). 원심은 적색등화 우회전에 신호위반 책임이 없고 사고 장소가 횡단보도 밖이라 인과관계도 없다며 종합보험 가입을 이유로 공소기각. 대법원은 교차로 차량신호기가 연접 횡단보도 통행까지 지시하므로 보행등 녹색 시 정지·우회전 금지이고, 신호위반이 사고의 직접 원인이면 장소가 횡단보도 밖이라도 신호위반 업무상과실치상이 성립한다며 원심 파기환송. -/
def «2024도16742-1» : Facts := { date := 20250716, item := some .signal, injuryOnly := some true, exceptionMet := some true, insured := some true }

/-- 2025도14445-1 (선고 20260508). 원심은 중앙선 침범 및 보행자 보호의무 위반(제6호) 증명이 부족하다며 유죄 1심을 파기하고 종합보험 가입을 이유로 공소기각. 대법원은 단일한 중앙선 침범 좌회전 중 사고로 위험이 일단락되지 않았고 피해자 통행방법도 비정상적이지 않으며 부득이한 사유도 없어 중앙선 침범이 직접 원인이라며 원심 파기환송(제6호 상고이유는 판단 생략). -/
def «2025도14445-1» : Facts := { date := 20230627, item := some .centerline, injuryOnly := some true, exceptionMet := some true, insured := some true }

theorem «2012도11431-1_ok» : calibrated «2012도11431-1» = unlawful := by decide
theorem «2013도10958-1_ok» : calibrated «2013도10958-1» = unlawful := by decide
theorem «2015도3107-1_ok» : calibrated «2015도3107-1» = unlawful := by decide
theorem «2016도18941-1_ok» : calibrated «2016도18941-1» = unlawful := by decide
theorem «2016도17442-1_ok» : calibrated «2016도17442-1» = lawful := by decide
theorem «2016도21034-1_ok» : calibrated «2016도21034-1» = unlawful := by decide
theorem «2016도21034-2_fail» : calibrated «2016도21034-2» ≠ lawful := by decide
theorem «2017도9392-1_ok» : calibrated «2017도9392-1» = lawful := by decide
theorem «2017도12194-1_fail» : calibrated «2017도12194-1» ≠ undetermined := by decide
theorem «2018도14262-1_ok» : calibrated «2018도14262-1» = lawful := by decide
theorem «2020도8675-1_ok» : calibrated «2020도8675-1» = lawful := by decide
theorem «2020도17724-1_ok» : calibrated «2020도17724-1» = lawful := by decide
theorem «2021도17733-1_ok» : calibrated «2021도17733-1» = unlawful := by decide
theorem «2021도11126-1_ok» : calibrated «2021도11126-1» = lawful := by decide
theorem «2022도12175-1_ok» : calibrated «2022도12175-1» = unlawful := by decide
theorem «2024도15542-1_ok» : calibrated «2024도15542-1» = unlawful := by decide
theorem «2025도1049-2_ok» : calibrated «2025도1049-2» = unlawful := by decide
theorem «2024도16742-1_ok» : calibrated «2024도16742-1» = lawful := by decide
theorem «2025도14445-1_ok» : calibrated «2025도14445-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2012도11431-1_literal» : literal «2012도11431-1» = unlawful := by decide
theorem «2013도10958-1_literal» : literal «2013도10958-1» = unlawful := by decide
theorem «2015도3107-1_literal» : literal «2015도3107-1» = unlawful := by decide
theorem «2016도18941-1_literal» : literal «2016도18941-1» = unlawful := by decide
theorem «2016도17442-1_literal» : literal «2016도17442-1» = lawful := by decide
theorem «2016도21034-1_literal» : literal «2016도21034-1» = unlawful := by decide
theorem «2016도21034-2_literal_fails» : literal «2016도21034-2» ≠ lawful := by decide
theorem «2017도9392-1_literal» : literal «2017도9392-1» = lawful := by decide
theorem «2017도12194-1_literal_fails» : literal «2017도12194-1» ≠ undetermined := by decide
theorem «2018도14262-1_literal» : literal «2018도14262-1» = lawful := by decide
theorem «2020도8675-1_literal» : literal «2020도8675-1» = lawful := by decide
theorem «2020도17724-1_literal» : literal «2020도17724-1» = lawful := by decide
theorem «2021도17733-1_literal» : literal «2021도17733-1» = unlawful := by decide
theorem «2021도11126-1_literal» : literal «2021도11126-1» = lawful := by decide
theorem «2022도12175-1_literal» : literal «2022도12175-1» = unlawful := by decide
theorem «2024도15542-1_literal» : literal «2024도15542-1» = unlawful := by decide
theorem «2025도1049-2_literal» : literal «2025도1049-2» = unlawful := by decide
theorem «2024도16742-1_literal» : literal «2024도16742-1» = lawful := by decide
theorem «2025도14445-1_literal» : literal «2025도14445-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2012도11431-1", «2012도11431-1», unlawful),
  ("2013도10958-1", «2013도10958-1», unlawful),
  ("2015도3107-1", «2015도3107-1», unlawful),
  ("2016도18941-1", «2016도18941-1», unlawful),
  ("2016도17442-1", «2016도17442-1», lawful),
  ("2016도21034-1", «2016도21034-1», unlawful),
  ("2016도21034-2", «2016도21034-2», lawful),
  ("2017도9392-1", «2017도9392-1», lawful),
  ("2017도12194-1", «2017도12194-1», undetermined),
  ("2018도14262-1", «2018도14262-1», lawful),
  ("2020도8675-1", «2020도8675-1», lawful),
  ("2020도17724-1", «2020도17724-1», lawful),
  ("2021도17733-1", «2021도17733-1», unlawful),
  ("2021도11126-1", «2021도11126-1», lawful),
  ("2022도12175-1", «2022도12175-1», unlawful),
  ("2024도15542-1", «2024도15542-1», unlawful),
  ("2025도1049-2", «2025도1049-2», unlawful),
  ("2024도16742-1", «2024도16742-1», lawful),
  ("2025도14445-1", «2025도14445-1», lawful)
]

end VJK.Crim.TrafficAccident.Validation
