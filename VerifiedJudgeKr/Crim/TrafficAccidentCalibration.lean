import VerifiedJudgeKr.Crim.TrafficAccident

/-!
# 교통사고처리 특례 보정용 판례 (2000~2014년 선고)

`scripts/traffic3/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Crim.TrafficAccident.Calibration

open Verdict

/-- 99도3716-1 (선고 20000222). 15t 화물차 적재함에서 철근 적재작업을 하던 피해자가 내린 것을 확인하지 않고 출발해 요치 16주 상해를 입힌 사안. 제10호 의무는 사람의 운송에 공하는 차의 운전자가 승객에 대해 부담하는 의무이므로 이 사고는 단서 제10호에 해당하지 않는다고 본 원심을 지지하고 검사의 상고를 기각하였다. -/
def «99도3716-1» : Facts := { date := 20000222, item := some .passenger, injuryOnly := some true, exceptionMet := some false }

/-- 2001도2939-1 (선고 20011009). 피해자가 보행 녹색등화 점멸 개시 후 횡단을 시작했고 적색으로 바뀐 뒤 차량신호에 따라 진행한 피고인 차량에 충격된 사안. 피해자는 점멸신호에 위반하여 횡단 중이어서 횡단보도를 통행 중인 보행자라고 보기 어렵다며, 업무상 과실은 별론으로 하고 단서 제6호의 보행자보호의무 위반에 해당하지 않는다고 본 원심을 지지하여 검사의 상고를 기각하였다. -/
def «2001도2939-1» : Facts := { date := 20011009, item := some .crosswalk, exceptionMet := some false }

/-- 2001도4283-1 (선고 20011214). 피해자가 치료비 전액 부담 조건으로 민·형사상 문제삼지 않기로 합의하고 합의금 일부 150만 원을 받으며 합의서를 교부, 피고인이 이를 수사기관에 제출한 사안. 피해자가 피고인에게 처벌불원의사 표시 대리권을 수여한 것으로 보아 적법하게 표시되었고, 이후 치료비 전액 미지급이어도 철회할 수 없으므로 공소제기가 무효라는 원심(공소기각)을 지지하여 검사의 상고를 -/
def «2001도4283-1» : Facts := { date := 20011214, injuryOnly := some true, consent := some true }

/-- 2003도1895-1 (선고 20030627). 고속도로 건설공사와 관련해 건설회사가 우회도로를 개설하며 설치한 황색 점선은 지방경찰청장이 설치하거나 그 위임에 따라 설치한 것이라는 증거가 없으므로 단서 제2호의 중앙선이 아니라고 본 원심을 지지하여 검사의 상고를 기각하였다. -/
def «2003도1895-1» : Facts := { date := 20030627, item := some .centerline, exceptionMet := some false }

/-- 2003도1895-2 (선고 20030627). 적법한 설치권자가 설치한 황색 점선은 안전표지(노면표지)이나, 이 사건 황색 점선은 건설회사가 임의로 설치한 것으로 도로교통법 제64조에 따라 관할경찰서장의 지시로 설치된 것도 아니고 사후 승인 자료도 없어 단서 제1호의 안전표지도 아니라고 본 원심을 지지하였다. -/
def «2003도1895-2» : Facts := { date := 20030627, item := some .signal, exceptionMet := some false }

/-- 2003도3529-1 (선고 20031023). 피고인이 보행등 없는 횡단보도를 건너던 15세 피해자를 충격해 약 6주 상해를 입힌 사안. 원심은 교차로 차량진행신호에 따라 진행했으므로 보행자보호의무 위반이 아니고 종합보험에 가입되어 있다며 공소기각하였으나, 대법원은 횡단보도표시가 있는 이상 도로교통법상 횡단보도이고 차량신호는 교차로 진행을 허용할 뿐 보행자보호의무를 면제하지 않는다며 원심을 파기환송하였 -/
def «2003도3529-1» : Facts := { date := 20020508, item := some .crosswalk, injuryOnly := some true, exceptionMet := some true, insured := some true }

/-- 2003도8145-1 (선고 20040326). 원심은 택시가 왼쪽 일부만 중앙선을 침범한 상태로 자기 진행차로 내에서 피해자를 충격했을 개연성이 높다며 중앙선침범사고가 아니라고 보아 공소기각한 제1심을 유지하였다. 대법원은 도로 폭과 차량 폭, 목격자 진술 등에 비추어 택시가 완전히 또는 대부분 중앙선을 침범한 상태에서 사고가 났을 가능성을 배제할 수 없고, 승합차가 어린이통학버스라면 사고가 중앙선 침 -/
def «2003도8145-1» : Facts := { date := 20040326, item := some .centerline }

/-- 2004도2551-1 (선고 20040709). 26세 이상 가족운전자 한정운전 특약이 붙은 종합보험 차량을 피보험자 의사에 기하지 않고 26세 미만 가족이나 제3자가 운전한 경우, 보험회사가 도난 조항으로 보험금 지급책임을 지더라도 이는 기명피보험자의 배상책임을 대상으로 할 뿐 당해 운전자의 배상책임을 대상으로 하지 않으므로 '당해 차의 운전자'에 해당하지 않는다. 원심 이유는 부적절하나 결론은 옳다며 -/
def «2004도2551-1» : Facts := { date := 20040709, insured := some false }

/-- 2004도4693-1 (선고 20041126). 피고인이 신호위반 과실로 피해자에게 2주 경추부 염좌상을 입혔다는 공소사실에 대해 원심은 신호위반 증거가 없다며 무죄를 선고하였다. 대법원은 신호위반이 없다는 사실인정은 수긍하되, 차량이 종합보험에 가입되어 있으므로 특례법 제4조 제1항에 위반한 공소제기로서 공소기각하여야 한다며 원심과 제1심을 파기하고 공소를 기각하였다. -/
def «2004도4693-1» : Facts := { date := 20041126, item := some .signal, injuryOnly := some true, exceptionMet := some false, insured := some true }

/-- 2007도828-2 (선고 20070412). 도주차량 공소사실에 포함된 특례법 위반죄(제3조 제1항, 제2항 제10호)를 공소장변경 없이 인정해도 방어권에 실질적 불이익이 없고, 피고인이 뒷문이 열린 상태에서 시내버스를 출발시킨 업무상 과실로 내리던 피해자를 넘어지게 하여 상해를 입힌 사실을 인정해 유죄로 본 원심을 지지하여 피고인의 상고를 기각하였다. -/
def «2007도828-2» : Facts := { date := 20070412, item := some .passenger, injuryOnly := some true, fled := some false, exceptionMet := some true }

/-- 2007도2330-1 (선고 20070531). 중앙선 침범을 예외사유로 둔 이유 중 하나가 반대차선 운전자의 신뢰 보호에 있다 하여 그 신뢰에 어긋난 운행으로 사고를 일으킨 경우에 한정할 수 없고, 피고인이 든 선례들은 중앙선 침범이 직접적 사고원인이 아니었던 사안이라며 유죄를 인정한 원심을 지지하여 피고인의 상고를 기각하였다. -/
def «2007도2330-1» : Facts := { date := 20070531, item := some .centerline, exceptionMet := some true }

/-- 2008도2092-1 (선고 20080612). 피고인이 무보험 '대포차'를 운전하다 무단횡단 피해자에게 늑골 골절 등 상해를 입혔고, 다른 차량 보험의 '다른 자동차 운전담보 특별약관'으로 피해액이 배상되자 원심은 보험 가입에 해당한다며 공소기각한 제1심을 유지하였다. 대법원은 운전자가 가입한 운행 관련 보험도 손해배상금 전액의 신속·확실한 보상이 주어지면 포함되나, 위 특약은 대인배상Ⅰ을 보장하지 않 -/
def «2008도2092-1» : Facts := { date := 20080612, injuryOnly := some true, insured := some false }

/-- 2007도9598-1 (선고 20090514). 원심은 피해자가 녹색등화 점멸 중 횡단을 시작해 점멸신호를 위반하였으므로 횡단보도 통행 보행자가 아니어서 단서 제6호에 해당하지 않고 피해자가 처벌을 원하지 않는다며 공소기각하였다. 대법원은 점멸신호는 보행자에 대한 신호일 뿐 운전자의 보호의무에 영향이 없고, 점멸 중 횡단보도를 통행하는 모든 보행자가 보호대상이라며 원심을 파기환송하였다. 2001도2939 -/
def «2007도9598-1» : Facts := { date := 20090514, item := some .crosswalk, injuryOnly := some true, exceptionMet := some true, consent := some true }

/-- 2009도12671-1 (선고 20110428). 피고인 차량이 횡단보도를 걷던 공소외인을 충격하여 그가 부축하던 피해자가 횡단보도 밖에서 밀려 넘어져 상해를 입은 사안. 원심은 피해자가 횡단보도 밖에 있었으므로 보호대상이 아니라며 특례법 제3조 제2항·제4조 제1항 본문을 적용해 공소기각한 제1심을 유지하였으나, 대법원은 보행자보호의무 위반과 상해 사이에 직접적 원인관계가 있으면 제3자의 상해라도 단서  -/
def «2009도12671-1» : Facts := { date := 20110428, item := some .crosswalk, injuryOnly := some true, exceptionMet := some true, insured := some true }

/-- 2009도8222-1 (선고 20110728). 피고인이 삼거리 교차로 차량신호 적색, 연접 횡단보도 보행등 녹색인 상태에서 정지선에 정지하지 않고 횡단보도를 통과해 우회전하다 신호에 따라 직진하던 자전거를 들이받아 운전자에게 상해를 입힌 사안. 원심은 신호위반 책임이 없다며 공소기각한 제1심을 유지했으나, 대법원은 교차로 차량용 적색등화는 횡단보도 앞 정지의무도 명하고 보행등이 녹색이면 우회전할 수 없 -/
def «2009도8222-1» : Facts := { date := 20110728, item := some .signal, injuryOnly := some true, exceptionMet := some true }

/-- 2011도3970-1 (선고 20110728). 택시 운전자인 피고인이 교차로에서 적색등화에 우회전하다 신호에 따라 진행하던 피해자 승용차를 충격해 상해를 입힌 사안. 적색등화 시 우회전 허용 규정은 다른 차마의 교통을 방해하지 않을 안전운전의무를 부과한 것일 뿐 방해 시 신호위반 책임까지 지우려는 것이 아니라며, 신호위반 사고가 아니라고 보아 공소기각한 제1심을 유지한 원심을 지지하여 검사의 상고를 기 -/
def «2011도3970-1» : Facts := { date := 20110728, item := some .signal, injuryOnly := some true, exceptionMet := some false }

/-- 2010도3436-1 (선고 20120315). 피고인이 일반도로를 후진하여 역주행한 과실로 횡단하던 피해자에게 상해를 입힌 사안. 구 도로교통법 제62조의 후진 금지는 고속도로·자동차전용도로에 한하므로 일반도로 후진은 단서 제2호 후단에 해당하지 않고, 중앙선 우측 차로 내 후진은 전단의 중앙선 침범에도 해당하지 않으므로 반의사불벌죄인데, 피해자가 공소제기 전 처벌희망 의사를 철회하였다며 공소기각한 원 -/
def «2010도3436-1» : Facts := { date := 20120315, item := some .centerline, injuryOnly := some true, exceptionMet := some false, consent := some true }

/-- 2011도17117-1 (선고 20120315). 택시 운전자인 피고인이 적색 등화임에도 정지선 직전에 정지하지 않고 횡단보도에 진입하였고 녹색으로 바뀌자 그대로 교차로에 진입하여 교차로를 거의 통과한 피해 승용차를 충돌해 상해를 입힌 사안. 원심은 신호위반이 직접 원인이라 단정하기 어렵다며 공소기각한 제1심을 유지하였으나, 대법원은 정지선에서 정지하였다면 사고가 발생하지 않았을 것이 분명하므로 신호위반이 -/
def «2011도17117-1» : Facts := { date := 20110521, item := some .signal, injuryOnly := some true, exceptionMet := some true }

/-- 2011도6273-1 (선고 20121025). 피고인이 자전거를 운전하다 전방주시 태만으로 피해자에게 다발성타박상 등을 입혔고, 별도로 가입한 일상생활 배상책임(한도 1억 원) 종합보험으로 피해액이 배상되자 원심은 보험 가입에 해당한다며 공소기각하였다. 대법원은 보상한도가 1억 원에 불과하여 손해배상금 전액보상을 요건으로 하는 제4조 제1·2항의 보험이 아니라며 원심을 파기환송하였다. -/
def «2011도6273-1» : Facts := { date := 20121025, injuryOnly := some true, insured := some false }

/-- 2012도568-1 (선고 20130926). 피해자가 의식을 회복하지 못해 처벌희망 여부에 관한 소송능력이 없고, 아버지가 피해자를 대리하여 처벌불원 의사를 표시하는 것은 허용되지 않으며, 성년 피해자의 경우 의사능력이 없다는 것만으로 아버지가 당연히 법정대리인이 되는 것도 아니므로 그 의사표시는 효력이 없다고 본 원심을 지지하였다. 형사소송법 제26조·제225조 유추적용 주장을 배척하고 피고인의 상 -/
def «2012도568-1» : Facts := { date := 20130926, injuryOnly := some true, consent := some false }

/-- 2014도3235-1 (선고 20140828). 도로교통법 제62조의 유턴 금지는 고속도로·자동차전용도로에 한하므로 사고 도로가 고속도로 등이라는 증거가 없는 이상 단서 제2호 후단에 해당하지 않는다고 본 원심 판단은 정당하다고 하였다(이 부분 검사의 상고이유 배척). -/
def «2014도3235-1» : Facts := { date := 20140828, item := some .centerline, injuryOnly := some true, exceptionMet := some false }

/-- 2014도3235-2 (선고 20140828). 피고인이 녹색 직진신호에 유턴금지 교차로에서 유턴하려다 같은 방향 후방에서 진입한 피해차량에 충격된 사안. 원심은 신호위반 증명 부족으로 공소기각 사유에 해당한다고 보았으나, 대법원은 이러한 교차로에서 녹색등화에 유턴한 것은 특별한 사정이 없는 한 신호위반이고, 같은 방향 후방 차량의 신뢰도 보호할 필요가 있어 후방차량에 대하여도 신호위반 책임을 진다며 원 -/
def «2014도3235-2» : Facts := { date := 20140828, item := some .signal, injuryOnly := some true, exceptionMet := some true }

theorem «99도3716-1_ok» : calibrated «99도3716-1» = unlawful := by decide
theorem «2001도2939-1_ok» : calibrated «2001도2939-1» = unlawful := by decide
theorem «2001도4283-1_ok» : calibrated «2001도4283-1» = unlawful := by decide
theorem «2003도1895-1_ok» : calibrated «2003도1895-1» = unlawful := by decide
theorem «2003도1895-2_ok» : calibrated «2003도1895-2» = unlawful := by decide
theorem «2003도3529-1_ok» : calibrated «2003도3529-1» = lawful := by decide
theorem «2003도8145-1_fail» : calibrated «2003도8145-1» ≠ undetermined := by decide
theorem «2004도2551-1_ok» : calibrated «2004도2551-1» = lawful := by decide
theorem «2004도4693-1_ok» : calibrated «2004도4693-1» = unlawful := by decide
theorem «2007도828-2_ok» : calibrated «2007도828-2» = lawful := by decide
theorem «2007도2330-1_ok» : calibrated «2007도2330-1» = lawful := by decide
theorem «2008도2092-1_ok» : calibrated «2008도2092-1» = lawful := by decide
theorem «2007도9598-1_ok» : calibrated «2007도9598-1» = lawful := by decide
theorem «2009도12671-1_ok» : calibrated «2009도12671-1» = lawful := by decide
theorem «2009도8222-1_ok» : calibrated «2009도8222-1» = lawful := by decide
theorem «2011도3970-1_ok» : calibrated «2011도3970-1» = unlawful := by decide
theorem «2010도3436-1_ok» : calibrated «2010도3436-1» = unlawful := by decide
theorem «2011도17117-1_ok» : calibrated «2011도17117-1» = lawful := by decide
theorem «2011도6273-1_ok» : calibrated «2011도6273-1» = lawful := by decide
theorem «2012도568-1_ok» : calibrated «2012도568-1» = lawful := by decide
theorem «2014도3235-1_ok» : calibrated «2014도3235-1» = unlawful := by decide
theorem «2014도3235-2_ok» : calibrated «2014도3235-2» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «99도3716-1_literal» : literal «99도3716-1» = unlawful := by decide
theorem «2001도2939-1_literal» : literal «2001도2939-1» = unlawful := by decide
theorem «2001도4283-1_literal» : literal «2001도4283-1» = unlawful := by decide
theorem «2003도1895-1_literal» : literal «2003도1895-1» = unlawful := by decide
theorem «2003도1895-2_literal» : literal «2003도1895-2» = unlawful := by decide
theorem «2003도3529-1_literal» : literal «2003도3529-1» = lawful := by decide
theorem «2003도8145-1_literal_fails» : literal «2003도8145-1» ≠ undetermined := by decide
theorem «2004도2551-1_literal» : literal «2004도2551-1» = lawful := by decide
theorem «2004도4693-1_literal» : literal «2004도4693-1» = unlawful := by decide
theorem «2007도828-2_literal» : literal «2007도828-2» = lawful := by decide
theorem «2007도2330-1_literal» : literal «2007도2330-1» = lawful := by decide
theorem «2008도2092-1_literal» : literal «2008도2092-1» = lawful := by decide
theorem «2007도9598-1_literal» : literal «2007도9598-1» = lawful := by decide
theorem «2009도12671-1_literal» : literal «2009도12671-1» = lawful := by decide
theorem «2009도8222-1_literal» : literal «2009도8222-1» = lawful := by decide
theorem «2011도3970-1_literal» : literal «2011도3970-1» = unlawful := by decide
theorem «2010도3436-1_literal» : literal «2010도3436-1» = unlawful := by decide
theorem «2011도17117-1_literal» : literal «2011도17117-1» = lawful := by decide
theorem «2011도6273-1_literal» : literal «2011도6273-1» = lawful := by decide
theorem «2012도568-1_literal_fails» : literal «2012도568-1» ≠ lawful := by decide
theorem «2014도3235-1_literal» : literal «2014도3235-1» = unlawful := by decide
theorem «2014도3235-2_literal» : literal «2014도3235-2» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("99도3716-1", «99도3716-1», unlawful),
  ("2001도2939-1", «2001도2939-1», unlawful),
  ("2001도4283-1", «2001도4283-1», unlawful),
  ("2003도1895-1", «2003도1895-1», unlawful),
  ("2003도1895-2", «2003도1895-2», unlawful),
  ("2003도3529-1", «2003도3529-1», lawful),
  ("2003도8145-1", «2003도8145-1», undetermined),
  ("2004도2551-1", «2004도2551-1», lawful),
  ("2004도4693-1", «2004도4693-1», unlawful),
  ("2007도828-2", «2007도828-2», lawful),
  ("2007도2330-1", «2007도2330-1», lawful),
  ("2008도2092-1", «2008도2092-1», lawful),
  ("2007도9598-1", «2007도9598-1», lawful),
  ("2009도12671-1", «2009도12671-1», lawful),
  ("2009도8222-1", «2009도8222-1», lawful),
  ("2011도3970-1", «2011도3970-1», unlawful),
  ("2010도3436-1", «2010도3436-1», unlawful),
  ("2011도17117-1", «2011도17117-1», lawful),
  ("2011도6273-1", «2011도6273-1», lawful),
  ("2012도568-1", «2012도568-1», lawful),
  ("2014도3235-1", «2014도3235-1», unlawful),
  ("2014도3235-2", «2014도3235-2», lawful)
]

end VJK.Crim.TrafficAccident.Calibration
