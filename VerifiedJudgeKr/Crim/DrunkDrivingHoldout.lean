import VerifiedJudgeKr.Crim.DrunkDriving

/-!
# 음주운전·음주측정거부 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/dui44/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Crim.DrunkDriving.Holdout

open Verdict

/-- 89도2014-1 (선고 19900309). 당시 법문상 음주측정불응죄의 주체는 시행령 제31조의 한계수치(혈중알코올 0.05%) 이상의 알코올을 체내에 보유한 자이고, 피고인이 한계수치를 초과한 상태였다는 증거가 없다며 무죄를 선고한 원심을 지지했다. -/
def «89도2014-1» : Facts := { date := 19900309, kind := .refusal, bacProven := some false }

/-- 90도720-1 (선고 19900727). 위드마크 공식으로 추산해도 범행 당시 혈중알코올농도는 0.021%에 불과하여 술에 취한 상태(0.05% 이상)였다는 수사보고서는 믿을 수 없고 달리 증거가 없다고 본 원심을 지지하여 검사 상고를 기각했다. -/
def «90도720-1» : Facts := { date := 19900727, kind := .drunk, bacMilli := some 21, driving := some true, bacProven := some false }

/-- 90도720-2 (선고 19900727). 위드마크 공식으로 추산해도 범행 당시 혈중알코올농도는 0.021%에 불과하여 술에 취한 상태(0.05% 이상)였다는 수사보고서는 믿을 수 없고 달리 증거가 없다고 본 원심을 지지하여 검사 상고를 기각했다. 당시 법리상 음주측정불응죄도 기준치 이상 주취 상태를 요건으로 하였으므로 함께 무죄가 유지되었다. -/
def «90도720-2» : Facts := { date := 19900727, kind := .refusal, bacMilli := some 21, bacProven := some false, driving := some true }

/-- 92도2901-1 (선고 19930119). 혈중알코올 0.31% 상태로 노상주차장에서 시동을 걸고 약 1m 운전했으나 차량 일부도 도로에 진입하지 않았으므로 도로에서의 주취운전이 아니라는 원심 결론을 지지했다. 다만 '도로에 완전히 진입하지 않은 이상 도로 운행이 아니다'라는 원심 설시는 잘못이고, 일부라도 도로에 진입하면 도로에서의 주취운전이라고 밝혔다. -/
def «92도2901-1» : Facts := { date := 19930119, kind := .drunk, bacMilli := some 310, driving := some true, onRoad := some false }

/-- 92도3402-1 (선고 19930527). 피고인은 음주 후 운전하여 자기 집 앞에 주차하고 걸어오다가 연행되어 파출소에서 측정 요구에 불응했으나, 이미 운전을 종료하여 교통안전과 위험방지의 필요성이 없고 측정 요구는 증거확보 목적으로 부적법하다며 무죄를 선고한 원심을 지지했다. -/
def «92도3402-1» : Facts := { date := 19930527, kind := .refusal, driving := some true, refused := some true, lawfulRequest := some false }

/-- 94도1562-1 (선고 19940927). 캔맥주 반 통을 마시고 운전하다 단속지점 앞 공사장 주차장에 정차한 피고인은 잠시 운전을 중단한 상태에 불과하여 측정 요구에 교통안전과 위험방지의 필요성이 있었고, 얼굴빛이 붉어 음주 의심의 상당한 이유도 있었으며, 측정기를 제대로 불지 않아 불응했다고 본 원심을 지지했다. -/
def «94도1562-1» : Facts := { date := 19940927, kind := .refusal, driving := some true, suspicion := some true, refused := some true, lawfulRequest := some true }

/-- 94도2172-1 (선고 19941007). 소주를 마시고 약 500m 운전 후 도로가에 주차했다가 시비 끝에 신고되어 경찰서에서 측정 요구를 받고 불응한 사안에서, 이미 운전을 종료했고 다시 운전할 사정이 없어 측정 요구는 증거확보 목적의 부적법한 것이라며 무죄를 선고한 원심을 지지했다. -/
def «94도2172-1» : Facts := { date := 19941007, kind := .refusal, driving := some true, onRoad := some true, refused := some true, lawfulRequest := some false }

/-- 94도1519-1 (선고 19951222). 군수품관리법에 의한 차량이라 자동차관리법 적용이 배제되더라도 원동기를 사용하는 일반형 승용자동차이므로 도로교통법 제2조 제14호의 자동차에 해당한다며 무죄로 본 원심을 법리오해로 파기했다. 다만 이 도로교통법위반죄는 1995.12.2. 일반사면되어 환송 후 면소판결을 하여야 한다고 했다. -/
def «94도1519-1» : Facts := { date := 19951222, kind := .drunk, driving := some true }

/-- 96도1848-1 (선고 19961025). 성균관대 구내 길은 수위 등이 차량·보행 출입을 엄격히 통제하며 자주적으로 관리하는 곳으로 불특정 다수에게 공개된 장소가 아니어서 도로가 아니므로, 그곳에서 술에 취해 운전했어도 제41조 제1항 위반이 아니라는 원심을 지지했다. -/
def «96도1848-1» : Facts := { date := 19961025, kind := .drunk, driving := some true, onRoad := some false }

/-- 96도3069-1 (선고 19970613). 피고인은 음주 무면허 운전 중 사고를 내고 도주·귀가한 뒤 경찰서에서 약 2시간 후 측정 요구를 받고 불응했다. 사고 당시와 측정 요구 당시 상당히 취해 보였으므로 술에 취한 상태에서 운전했다고 인정할 상당한 이유가 있고 사후 측정으로 확인이 불가능한 경우도 아니어서, 시간적 근접성 부족을 이유로 무죄로 본 원심을 파기환송했다. -/
def «96도3069-1» : Facts := { date := 19960327, kind := .refusal, driving := some true, onRoad := some true, suspicion := some true, refused := some true, lawfulRequest := some true }

/-- 97도1841-1 (선고 19971111). 술에 취해 노상주차장 위를 약 1m 전·후진한 것은 도로상의 주취중운전이 아니라는 원심을 지지했다. 노상주차장에는 주차장법이 우선 적용된다. -/
def «97도1841-1» : Facts := { date := 19971111, kind := .drunk, driving := some true, onRoad := some false }

/-- 97도1841-2 (선고 19971111). 주민과 시비하던 중 신고로 출동한 경찰관의 측정 요구에 운전한 사실이 없다며 불응했으나, 그 상황의 측정 요구는 교통안전과 위험방지를 위하여 필요한 경우가 아니어서 음주측정거부에 해당하지 않는다는 원심을 지지했다. -/
def «97도1841-2» : Facts := { date := 19971111, kind := .refusal, driving := some true, onRoad := some false, refused := some true, lawfulRequest := some false }

/-- 99도2127-1 (선고 19991210). 아파트 구내는 주민 등 특정인만 사용하고 주민들이 자주적으로 관리하는 장소로 도로가 아니므로, 그곳에서 40~50m 주취운전했더라도 제41조 제1항 위반으로 볼 여지가 없어 측정 불응도 음주측정불응죄에 해당하지 않는다는 원심을 지지했다. -/
def «99도2127-1» : Facts := { date := 19991210, kind := .refusal, driving := some true, onRoad := some false, refused := some true }

/-- 98도138-1 (선고 19991228). 주취운전은 혈중알코올농도 0.05% 이상 상태의 운전이므로 농도가 특정되어야 처벌할 수 있는데, 0.18% 상태였다는 증거는 믿기 어렵고 달리 증명이 없다며 무죄로 본 원심을 지지하여 이 부분 검사 상고를 기각했다. -/
def «98도138-1» : Facts := { date := 19991228, kind := .drunk, driving := some true, bacProven := some false }

/-- 99도2899-1 (선고 19991228). 피고인이 음주상태에서 운전하였다고 인정하기에 부족할 뿐 아니라 측정거부 당시 상황에 비추어 술에 취한 상태에서 운전하였다고 인정할 상당한 이유도 없다며 무죄를 선고한 제1심을 유지한 원심을 지지했다. -/
def «99도2899-1» : Facts := { date := 19991228, kind := .refusal, bacProven := some false, suspicion := some false }

theorem «89도2014-1_fail» : calibrated «89도2014-1» ≠ unlawful := by decide
theorem «90도720-1_ok» : calibrated «90도720-1» = unlawful := by decide
theorem «90도720-2_fail» : calibrated «90도720-2» ≠ unlawful := by decide
theorem «92도2901-1_ok» : calibrated «92도2901-1» = unlawful := by decide
theorem «92도3402-1_ok» : calibrated «92도3402-1» = unlawful := by decide
theorem «94도1562-1_ok» : calibrated «94도1562-1» = lawful := by decide
theorem «94도2172-1_ok» : calibrated «94도2172-1» = unlawful := by decide
theorem «94도1519-1_ok» : calibrated «94도1519-1» = lawful := by decide
theorem «96도1848-1_ok» : calibrated «96도1848-1» = unlawful := by decide
theorem «96도3069-1_ok» : calibrated «96도3069-1» = lawful := by decide
theorem «97도1841-1_ok» : calibrated «97도1841-1» = unlawful := by decide
theorem «97도1841-2_ok» : calibrated «97도1841-2» = unlawful := by decide
theorem «99도2127-1_ok» : calibrated «99도2127-1» = unlawful := by decide
theorem «98도138-1_ok» : calibrated «98도138-1» = unlawful := by decide
theorem «99도2899-1_ok» : calibrated «99도2899-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «89도2014-1_literal_fails» : literal «89도2014-1» ≠ unlawful := by decide
theorem «90도720-1_literal» : literal «90도720-1» = unlawful := by decide
theorem «90도720-2_literal_fails» : literal «90도720-2» ≠ unlawful := by decide
theorem «92도2901-1_literal» : literal «92도2901-1» = unlawful := by decide
theorem «92도3402-1_literal_fails» : literal «92도3402-1» ≠ unlawful := by decide
theorem «94도1562-1_literal» : literal «94도1562-1» = lawful := by decide
theorem «94도2172-1_literal_fails» : literal «94도2172-1» ≠ unlawful := by decide
theorem «94도1519-1_literal» : literal «94도1519-1» = lawful := by decide
theorem «96도1848-1_literal» : literal «96도1848-1» = unlawful := by decide
theorem «96도3069-1_literal» : literal «96도3069-1» = lawful := by decide
theorem «97도1841-1_literal» : literal «97도1841-1» = unlawful := by decide
theorem «97도1841-2_literal» : literal «97도1841-2» = unlawful := by decide
theorem «99도2127-1_literal» : literal «99도2127-1» = unlawful := by decide
theorem «98도138-1_literal» : literal «98도138-1» = unlawful := by decide
theorem «99도2899-1_literal» : literal «99도2899-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("89도2014-1", «89도2014-1», unlawful),
  ("90도720-1", «90도720-1», unlawful),
  ("90도720-2", «90도720-2», unlawful),
  ("92도2901-1", «92도2901-1», unlawful),
  ("92도3402-1", «92도3402-1», unlawful),
  ("94도1562-1", «94도1562-1», lawful),
  ("94도2172-1", «94도2172-1», unlawful),
  ("94도1519-1", «94도1519-1», lawful),
  ("96도1848-1", «96도1848-1», unlawful),
  ("96도3069-1", «96도3069-1», lawful),
  ("97도1841-1", «97도1841-1», unlawful),
  ("97도1841-2", «97도1841-2», unlawful),
  ("99도2127-1", «99도2127-1», unlawful),
  ("98도138-1", «98도138-1», unlawful),
  ("99도2899-1", «99도2899-1», unlawful)
]

end VJK.Crim.DrunkDriving.Holdout
