import VerifiedJudgeKr.LocalTax.Luxury

/-!
# 사치성 재산 중과 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/lux13/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.Luxury.Validation

open Verdict

/-- 2014두12529-1 (선고 20150312). 골프장 부지 내 위치, 분양가 1,903,910,677원, 관리비, 대표자 주거지와의 거리, 전기·수도료 납부현황 등에 비추어 업무협의 장소로 쓰였더라도 주된 용도가 아니고 임직원의 휴양·위락용 별장에 해당한다고 보았다. 이유 설시가 다소 미흡하나 별장으로 본 원심 결론을 지지하여 상고기각. 분양가는 시가표준액이 아니므로 value는 null. -/
def «2014두12529-1» : Facts := { date := 20090618, tax := some .acquisition, category := some .villa, residential := some false }

/-- 2017두56681-1 (선고 20171129). 원고는 스포츠센터로 쓰려고 취득 후 도급계약·선금지급·용도변경신고를 했으나 유치권자의 인도거부로 30일 내 착공하지 못했고, 장애 해소 즉시 착공하려 했으므로 취득세 중과세율을 적용할 수 없는 정당한 사유가 있다. 중과 대상이라 본 원심을 법리오해로 파기환송. -/
def «2017두56681-1» : Facts := { date := 20160419, tax := some .acquisition, category := some .entertainment, changeOfUse := some true }

/-- 2017두56681-2 (선고 20171129). 취득세 중과를 막는 장애가 취득 시점에 연이은 재산세 과세기준일까지 계속되었고 장애가 없었다면 과세기준일에 용도변경공사가 이루어졌을 것으로 보이는 특별한 사정이 있어 재산세 중과세율도 적용할 수 없다. 원심 파기. -/
def «2017두56681-2» : Facts := { date := 20160601, tax := some .property, category := some .entertainment, changeOfUse := some true }

theorem «2014두12529-1_ok» : calibrated «2014두12529-1» = heavy := by decide
theorem «2017두56681-1_ok» : calibrated «2017두56681-1» = notHeavy := by decide
theorem «2017두56681-2_ok» : calibrated «2017두56681-2» = notHeavy := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014두12529-1_literal» : literal «2014두12529-1» = heavy := by decide
theorem «2017두56681-1_literal» : literal «2017두56681-1» = notHeavy := by decide
theorem «2017두56681-2_literal» : literal «2017두56681-2» = notHeavy := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014두12529-1", «2014두12529-1», heavy),
  ("2017두56681-1", «2017두56681-1», notHeavy),
  ("2017두56681-2", «2017두56681-2», notHeavy)
]

end VJK.LocalTax.Luxury.Validation
