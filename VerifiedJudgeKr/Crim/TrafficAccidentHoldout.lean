import VerifiedJudgeKr.Crim.TrafficAccident

/-!
# 교통사고처리 특례 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/traffic3/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Crim.TrafficAccident.Holdout

open Verdict

/-- 83도1052-1 (선고 19830913). 피해자의 오빠가 제1심 법정에서 처벌불원 의사를 표시하였으나 피해자의 대리행위라고 인정할 자료가 없으므로 피해자의 처벌불원 의사표시로 볼 수 없다. 따라서 유죄로 판단한 원심은 제3조 제2항에 위반되지 않는다고 하여 상고를 기각하였다. -/
def «83도1052-1» : Facts := { date := 19830913, injuryOnly := some true, consent := some false }

/-- 83도3006-4 (선고 19840313). 사용자인 회사가 피용인인 피고인들을 위하여 피해자들과 합의한 것이므로 합의서에 가해자가 갑 또는 회사로 기재되었더라도 특단의 사정이 없는 한 두 피고인 모두에게 효력이 있다. 원심이 피고인 김성태에 대해 해당 피해자 부분을 공소기각하지 않고 상상적 경합으로 처단한 것은 반의사불벌죄 법리오해라 하여 파기하였다. -/
def «83도3006-4» : Facts := { date := 19830105, injuryOnly := some true, consent := some true }

/-- 84도182-1 (선고 19840327). 사고지점이 중앙선이 그어져 있지 않은 교차로이므로 중앙선 침범 사고라 할 수 없고, 공제조합에 가입된 차량 운전자에 대한 공소는 무효라 하여 공소기각한 제1심을 유지한 원심을 수긍하였다. -/
def «84도182-1» : Facts := { date := 19840327, item := some .centerline, exceptionMet := some false, insured := some true }

/-- 84도2208-1 (선고 19850312). 원심은 706번 정지선 표지는 일시정지를 지시하는 표지가 아니고 자전거 탄 사람은 보행자가 아니라며 공소기각하였다. 대법원은 횡단보도의 일시정지를 표시하는 노면표지는 706번뿐이므로 그 표지만 있는 횡단보도에서 일시정지 없이 운행하면 단서 제1호에 해당한다고 보아 원심을 파기환송하였다. -/
def «84도2208-1» : Facts := { date := 19850312, item := some .signal, injuryOnly := some true, exceptionMet := some true }

/-- 84도2194-1 (선고 19850409). 원심은 확정판결상 배상금 전액을 보상하는 보험에 가입되었다고 보고 공소기각하였다. 대법원은 사업용 차량은 지급기준에 따른 금액만 배상하는 약관이고 가입증명서에 '제4조의 규정에 의한 증명이 아니다'라고 기재되어 있어 제4조 제2항의 보험이 아닐 여지가 있으므로 약관 내용을 더 심리해 공소제기 적법 여부를 가려야 한다며 파기환송하였다. -/
def «84도2194-1» : Facts := { date := 19850409 }

/-- 85도384-1 (선고 19850514). 폭우 중 급브레이크를 밟은 과실로 미끄러져 중앙선을 넘어 언덕 아래로 전복되어 동승자가 다친 사고는 중앙선 침범행위가 직접 원인이 아니므로 단서 제2호를 적용할 수 없다고 본 제1심을 유지하고 검사의 비약적 상고를 기각하였다. -/
def «85도384-1» : Facts := { date := 19850514, item := some .centerline, injuryOnly := some true, exceptionMet := some false }

/-- 84도2923-1 (선고 19850611). 사고장소가 중앙선을 넘어선 지점이기는 하나 자전거가 갑자기 도로 중앙으로 꺾어 들어와 일어난 사고로서 중앙선 침범 운전행위로 인한 것이 아니므로 예외규정에 해당하지 않는다고 본 원심을 유지하였다. -/
def «84도2923-1» : Facts := { date := 19831109, item := some .centerline, injuryOnly := some true, exceptionMet := some false }

/-- 85도1407-1 (선고 19850910). 전방 횡단자를 뒤늦게 발견하고 피하려 급히 좌회전해 중앙선을 침범하였다가 마주오던 택시와 충돌한 경우 부득이한 사유로 인한 침범이므로 예외규정에 해당하지 않는다고 본 원심을 유지하였다. -/
def «85도1407-1» : Facts := { date := 19850910, item := some .centerline, exceptionMet := some false }

/-- 86도50-1 (선고 19860311). 2차선 차량이 갑자기 끼어들자 충돌을 피하려 급정차했으나 빗길에 미끄러져 차체가 돌면서 중앙선을 넘어 승객이 다친 경우 중앙선 침범에 해당하지 않는다고 본 원심을 유지하였다. -/
def «86도50-1» : Facts := { date := 19860311, item := some .centerline, injuryOnly := some true, exceptionMet := some false }

/-- 86도76-1 (선고 19860722). 보험에 가입된 차량이 얼음이 언 내리막길에서 미끄러지며 중앙선을 넘어 마주오던 버스를 충격한 경우 계속적 침범운행이나 부득이한 사유 없는 침범이 아니므로 예외규정에 해당하지 않는다고 본 원심을 유지하였다. -/
def «86도76-1» : Facts := { date := 19860722, item := some .centerline, exceptionMet := some false, insured := some true }

/-- 86도1142-1 (선고 19860909). 정차차량을 뒤늦게 발견해 급정차하다 미끄러져 1차 충격 후 당황하여 핸들을 과대조작하는 바람에 중앙분리대를 넘어 반대차선 차량과 2차 충돌한 경우 단서 제2호에 해당하지 않는다고 본 원심을 수긍하였다. -/
def «86도1142-1» : Facts := { date := 19860909, item := some .centerline, injuryOnly := some true, exceptionMet := some false }

/-- 84도473-1 (선고 19860923). 피해자가 사고 직후 제1회 진술조서에서 처벌을 원치 않는다고 하였으나 이후 보상하지 않으면 처벌을 원한다고 진술한 점, 상해 정도와 사고경위에 비추어 치료비가 해결되면 처벌을 원치 않는다는 취지로 보여 명시한 처벌불원 의사가 있었다고 할 수 없다며 유죄로 본 원심을 유지하였다. -/
def «84도473-1» : Facts := { date := 19860923, injuryOnly := some true, consent := some false }

/-- 87도2173-1 (선고 19871222). 피고인에게 앞 택시와의 안전거리를 확보하지 않고 미끄러운 도로를 운행한 과실이 있더라도, 택시와의 충돌을 피하기 위해 부득이 중앙선을 침범할 수밖에 없었던 이상 중앙선 침범 사고에 해당하지 않는다고 본 원심을 유지하였다. -/
def «87도2173-1» : Facts := { date := 19871222, item := some .centerline, exceptionMet := some false }

/-- 87도2171-1 (선고 19880322). 원심은 빗물을 피하려다 미끄러져 중앙선을 침범한 것이 부득이하다며 예외규정 해당을 부정하였다. 대법원은 고인 빗물은 장애물이라 할 수 없고, 과속 상태에서 핸들을 급히 꺾지 않는 한 단순 차선변경으로 미끄러질 수 없어 운전자가 지배할 수 없는 외부적 여건에 의한 것이 아니므로 부득이한 사유가 아니라고 보아 원심을 파기환송하였다. -/
def «87도2171-1» : Facts := { date := 19880322, item := some .centerline, exceptionMet := some true }

/-- 88도2010-1 (선고 19890523). 앞차가 급정차하자 충돌을 피하려 핸들을 틀며 급제동했으나 미끄러져 중앙선을 넘어 보행자들을 충돌한 경우 중앙선 침범은 부득이한 것이어서 예외규정에 해당하지 않는다고 본 원심을 유지하였다. -/
def «88도2010-1» : Facts := { date := 19890523, item := some .centerline, exceptionMet := some false }

/-- 90도296-1 (선고 19900626). 원심은 일시적 중앙선 침범이 사고의 직접 원인이 아니고 보험에 가입되어 있다며 공소기각을 유지하였다. 대법원은 후진으로 중앙선에 걸친 뒤 진행해야 할 차선이 아닌 반대방향 차선을 따라 운행한 것은 중앙선을 침범 통과하여 반대차선에 이른 경우와 같은 범주로서 단서의 중앙선 침범행위에 해당한다며 파기환송하였다. -/
def «90도296-1» : Facts := { date := 19880307, item := some .centerline, injuryOnly := some true, exceptionMet := some true, insured := some true }

/-- 90도761-1 (선고 19901016). 원심은 손수레를 끄는 사람은 차의 운전자이므로 보행자가 아니라며 공소기각한 제1심을 유지하였다. 대법원은 손수레는 끌고 가는 것 외에 다른 이동방법이 없으므로 횡단보도를 건널 때는 보행자로 보호받아야 한다고 보아 원심을 파기환송하였다. -/
def «90도761-1» : Facts := { date := 19901016, item := some .crosswalk, exceptionMet := some true }

/-- 90도2420-1 (선고 19910212). 화물차 왼쪽 일부가 중앙선을 침범한 상태였으나 자기 진행차선 내에서 차체 오른쪽 부분으로 버스 앞에서 나온 횡단자를 친 것이므로 중앙선 침범행위로 인한 사고가 아니라고 본 원심을 유지하였다. -/
def «90도2420-1» : Facts := { date := 19910212, item := some .centerline, injuryOnly := some true, exceptionMet := some false }

/-- 91도2674-1 (선고 19921013). 피해자가 보행자 신호에 따라 횡단 중 사고를 당했다는 증거를 배척하고 피고인 진입 시 차량신호가 황색이었다는 증거도 없다고 한 원심의 사실인정을 수긍하였다. 황색등에 관한 원심의 설시는 가정적 판단이라 판결에 영향이 없다고 하였다. -/
def «91도2674-1» : Facts := { date := 19921013, item := some .signal, exceptionMet := some false }

/-- 91도2674-2 (선고 19921013). 공소장에 단서 제1호 위반사실을 들어 공소제기되었음이 명백하므로 현실적 공판심리 범위를 넘어 단서 제6호 위반 여부까지 판단할 수 없다고 한 원심을 정당하다고 보았다. -/
def «91도2674-2» : Facts := { date := 19921013, item := some .crosswalk }

/-- 93도1118-1 (선고 19930813). '보행자가 횡단보도를 통행하고 있는 때'는 도로를 횡단할 의사로 통행하는 경우에 한하므로 횡단보도상에 엎드려 있던 피해자에 대하여는 보행자 보호의무가 없다. 단서에 해당하지 않고 공제조합에 가입되어 있어 제1심 유죄판결을 취소하고 공소기각한 원심을 정당하다고 보았다. -/
def «93도1118-1» : Facts := { date := 19930813, item := some .crosswalk, exceptionMet := some false, insured := some true }

/-- 95도1928-1 (선고 19951208). 원심은 위 신호기가 횡단보도 보행자 보호용일 뿐 교차로 통행 지시 신호기가 아니라며 공소기각한 제1심을 유지하였다. 대법원은 교차로의 성상·규모, 신호기 위치, 교차로 입구 정지선의 존재 등에 비추어 그 신호기는 교차로를 통과하는 모든 차량에 대한 지시를 표시하는 것이므로 정지신호를 무시하고 진행하다 낸 사고는 단서 제1호의 신호위반 사고라며 파기환송하였다 -/
def «95도1928-1» : Facts := { date := 19951208, item := some .signal, injuryOnly := some true, exceptionMet := some true }

/-- 98도832-1 (선고 19980728). 피고인이 운전 조작 미숙으로 급차선변경해 1차선 차량을 들이받고 곧바로 중앙선을 침범해 마주오던 차량들을 들이받은 것이므로, 들이받혀 부득이 중앙선을 넘었다는 피고인 주장을 배척한 원심 판단을 정당하다고 보았다. -/
def «98도832-1» : Facts := { date := 19980728, item := some .centerline, injuryOnly := some true, exceptionMet := some true, insured := some true }

/-- 98도832-2 (선고 19980728). 이 부분 상해 사고는 피고인 차량에 들이받힌 공소외 1 차량이 밀려 중앙선을 넘어 발생한 것으로 피고인의 중앙선 침범행위가 직접 원인이 아니므로 중앙선침범사고가 아니고, 종합보험에 가입되어 있으므로 공소기각하였어야 한다. 이를 유죄로 인정해 나머지와 하나의 형을 선고한 원심을 직권으로 전부 파기환송하였다(같은 충돌로 공소외 3은 사망). -/
def «98도832-2» : Facts := { date := 19980728, item := some .centerline, injuryOnly := some true, exceptionMet := some false, insured := some true }

theorem «83도1052-1_ok» : calibrated «83도1052-1» = lawful := by decide
theorem «83도3006-4_ok» : calibrated «83도3006-4» = unlawful := by decide
theorem «84도182-1_ok» : calibrated «84도182-1» = unlawful := by decide
theorem «84도2208-1_ok» : calibrated «84도2208-1» = lawful := by decide
theorem «84도2194-1_fail» : calibrated «84도2194-1» ≠ undetermined := by decide
theorem «85도384-1_ok» : calibrated «85도384-1» = unlawful := by decide
theorem «84도2923-1_ok» : calibrated «84도2923-1» = unlawful := by decide
theorem «85도1407-1_ok» : calibrated «85도1407-1» = unlawful := by decide
theorem «86도50-1_ok» : calibrated «86도50-1» = unlawful := by decide
theorem «86도76-1_ok» : calibrated «86도76-1» = unlawful := by decide
theorem «86도1142-1_ok» : calibrated «86도1142-1» = unlawful := by decide
theorem «84도473-1_ok» : calibrated «84도473-1» = lawful := by decide
theorem «87도2173-1_ok» : calibrated «87도2173-1» = unlawful := by decide
theorem «87도2171-1_ok» : calibrated «87도2171-1» = lawful := by decide
theorem «88도2010-1_ok» : calibrated «88도2010-1» = unlawful := by decide
theorem «90도296-1_ok» : calibrated «90도296-1» = lawful := by decide
theorem «90도761-1_ok» : calibrated «90도761-1» = lawful := by decide
theorem «90도2420-1_ok» : calibrated «90도2420-1» = unlawful := by decide
theorem «91도2674-1_ok» : calibrated «91도2674-1» = unlawful := by decide
theorem «91도2674-2_fail» : calibrated «91도2674-2» ≠ unlawful := by decide
theorem «93도1118-1_ok» : calibrated «93도1118-1» = unlawful := by decide
theorem «95도1928-1_ok» : calibrated «95도1928-1» = lawful := by decide
theorem «98도832-1_ok» : calibrated «98도832-1» = lawful := by decide
theorem «98도832-2_ok» : calibrated «98도832-2» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «83도1052-1_literal_fails» : literal «83도1052-1» ≠ lawful := by decide
theorem «83도3006-4_literal» : literal «83도3006-4» = unlawful := by decide
theorem «84도182-1_literal» : literal «84도182-1» = unlawful := by decide
theorem «84도2208-1_literal» : literal «84도2208-1» = lawful := by decide
theorem «84도2194-1_literal_fails» : literal «84도2194-1» ≠ undetermined := by decide
theorem «85도384-1_literal» : literal «85도384-1» = unlawful := by decide
theorem «84도2923-1_literal» : literal «84도2923-1» = unlawful := by decide
theorem «85도1407-1_literal» : literal «85도1407-1» = unlawful := by decide
theorem «86도50-1_literal» : literal «86도50-1» = unlawful := by decide
theorem «86도76-1_literal» : literal «86도76-1» = unlawful := by decide
theorem «86도1142-1_literal» : literal «86도1142-1» = unlawful := by decide
theorem «84도473-1_literal_fails» : literal «84도473-1» ≠ lawful := by decide
theorem «87도2173-1_literal» : literal «87도2173-1» = unlawful := by decide
theorem «87도2171-1_literal» : literal «87도2171-1» = lawful := by decide
theorem «88도2010-1_literal» : literal «88도2010-1» = unlawful := by decide
theorem «90도296-1_literal» : literal «90도296-1» = lawful := by decide
theorem «90도761-1_literal» : literal «90도761-1» = lawful := by decide
theorem «90도2420-1_literal» : literal «90도2420-1» = unlawful := by decide
theorem «91도2674-1_literal» : literal «91도2674-1» = unlawful := by decide
theorem «91도2674-2_literal_fails» : literal «91도2674-2» ≠ unlawful := by decide
theorem «93도1118-1_literal» : literal «93도1118-1» = unlawful := by decide
theorem «95도1928-1_literal» : literal «95도1928-1» = lawful := by decide
theorem «98도832-1_literal» : literal «98도832-1» = lawful := by decide
theorem «98도832-2_literal» : literal «98도832-2» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("83도1052-1", «83도1052-1», lawful),
  ("83도3006-4", «83도3006-4», unlawful),
  ("84도182-1", «84도182-1», unlawful),
  ("84도2208-1", «84도2208-1», lawful),
  ("84도2194-1", «84도2194-1», undetermined),
  ("85도384-1", «85도384-1», unlawful),
  ("84도2923-1", «84도2923-1», unlawful),
  ("85도1407-1", «85도1407-1», unlawful),
  ("86도50-1", «86도50-1», unlawful),
  ("86도76-1", «86도76-1», unlawful),
  ("86도1142-1", «86도1142-1», unlawful),
  ("84도473-1", «84도473-1», lawful),
  ("87도2173-1", «87도2173-1», unlawful),
  ("87도2171-1", «87도2171-1», lawful),
  ("88도2010-1", «88도2010-1», unlawful),
  ("90도296-1", «90도296-1», lawful),
  ("90도761-1", «90도761-1», lawful),
  ("90도2420-1", «90도2420-1», unlawful),
  ("91도2674-1", «91도2674-1», unlawful),
  ("91도2674-2", «91도2674-2», unlawful),
  ("93도1118-1", «93도1118-1», unlawful),
  ("95도1928-1", «95도1928-1», lawful),
  ("98도832-1", «98도832-1», lawful),
  ("98도832-2", «98도832-2», unlawful)
]

end VJK.Crim.TrafficAccident.Holdout
