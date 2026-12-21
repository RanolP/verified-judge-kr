import VerifiedJudgeKr.NTS.PenaltyKind

/-!
# 가산세 종류·요건 보정용 판례 (2000~2014년 선고)

`scripts/nts47/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.PenaltyKind.Calibration

open Verdict

/-- 98두1253-1 (선고 20000908). 반출신고 불이행에 높은 가산세율(30%)을 적용하는 것은 반출신고 이행 확보라는 합리적 이유가 있어 조세평등주의에 반하지 않는다. 이 규정을 조세포탈 목적이 있는 경우로 제한해석하자는 주장은 독자적 견해로 배척했다. 원고는 1996. 1. 21.~31. 반출분을 기한(1996. 2. 5.) 경과 후인 1996. 2. 7. 신고했으며, 원심 판단을 지지했다. -/
def «98두1253-1» : Facts := { date := 19960205, penalty := some .other, heavy := some false, breached := some true }

/-- 2000두7520-3 (선고 20011026). 자산매매가 사업양도에 해당하지 않아 매입세액 공제·환급신고가 정당하므로 초과환급신고를 전제로 한 신고불성실가산세 5,734,000,000원은 전부 위법하다. 사업양도를 전제로 한 피고 상고는 기각했다. 원심이 가산세 전부가 위법하다면서 차감 고지세액 5,388,317,160원만 취소한 것은 취소범위에 관한 법리오해로서 가산세 부과처분 전부를 취소해야 한다며 -/
def «2000두7520-3» : Facts := { date := 20011026, penalty := some .underReturn, heavy := some false, breached := some false }

/-- 2000두5944-2 (선고 20020412). 원고는 취득시기를 잘못 판단하여 납부할 세액이 없다고 예정신고하고 정당세액에 대한 확정신고를 하지 않았다. 예정신고를 하였다는 이유로 가산세가 위법하다는 원고 주장을 배척한 원심을 지지하여, 자진신고·납부세액을 초과하는 정당세액에 대해 신고불성실가산세와 납부불성실가산세를 부과할 수 있다고 했다. -/
def «2000두5944-2» : Facts := { date := 20020412, penalty := some .underReturn, heavy := some false, breached := some true }

/-- 2001두8100-1 (선고 20030214). 비영리법인이라도 수익사업을 영위하면 그 수익사업에서 교부받은 계산서의 매입처별합계표를 기한 내 제출하지 않을 경우 공급가액 1% 가산세 납세의무가 있다는 원심을 지지했다. 부가가치세법상 매입처별세금계산서합계표 제출의무가 단순 협력의무여서 부가가치세법상 가산세를 부과할 수 없다는 점은 결론에 영향이 없다고 했다. -/
def «2001두8100-1» : Facts := { date := 20030214, penalty := some .other, heavy := some false, breached := some true }

/-- 2002두10643-1 (선고 20040226). '신고하여야 할 과세표준금액'은 과세관청이 관련 법령에 따라 가감하여 최종 산정한 정당한 과세표준금액이므로, 간접외국납부세액 공제에 따른 감액경정 과정에서 의제배당 익금산입으로 산정된 과세표준과 신고 과세표준의 차액은 과소신고가산세 대상이라는 원심을 지지했다. -/
def «2002두10643-1» : Facts := { date := 20040226, penalty := some .underReturn, heavy := some false, breached := some true }

/-- 2005두3714-3 (선고 20061026). 구 법 제78조 제2항의 취지와 내용상 대통령령에서 면제대상으로 정할 '평가가액의 차이'의 내용과 범위를 예측할 수 있어 조세법률주의나 포괄위임입법금지 원칙에 위반되지 않는다는 원심을 지지했다. -/
def «2005두3714-3» : Facts := { date := 20061026, penalty := some .latePayment, heavy := some false, breached := some true }

/-- 2010두12347-2 (선고 20121018). 원고들은 2006. 5. 3. 제2부동산을 증여받고 2006. 7. 11. 제1부동산 가액을 합산하지 않은 채 증여세를 신고했다. 합산하지 않고 과세표준을 미달 신고하면 구 상증세법 제78조 제1항 신고불성실가산세 부과대상이고 종전에 그 증여재산에 관한 증여세를 신고했다고 달리 볼 것이 아니므로, 원심의 판단누락은 결과에 영향이 없다고 했다(부과요건 충족; -/
def «2010두12347-2» : Facts := { date := 20121018, penalty := some .underReturn, heavy := some false, breached := some true }

/-- 2010두12347-4 (선고 20121018). 납세고지서에 신고불성실가산세와 납부불성실가산세가 종류별 구분 없이 합계액만 본세액과 별도로 기재되고 산출근거도 기재되지 않았으며 하자가 치유될 사정도 없으므로 위법하다. 본세 과세표준이 기재되어 있고 법령에 산출방식이 규정되어 있어 쉽게 파악할 수 있다는 원심 판단을 배척하고 가산세 부분을 파기환송했다. -/
def «2010두12347-4» : Facts := { date := 20121018, penalty := some .underReturn, heavy := some false, breached := some true, noticeOk := some false }

/-- 2010두12347-5 (선고 20121018). 쟁점 4와 동일한 납세고지서로 함께 부과된 납부불성실가산세도 종류 구분과 산출근거 기재가 없어 위법하다며 원심의 가산세 부분을 파기환송했다. 납부불성실 자체의 요건(미달 납부)에 대한 별도 판단은 없다. -/
def «2010두12347-5» : Facts := { date := 20121018, penalty := some .latePayment, heavy := some false, noticeOk := some false, breached := some true }

/-- 2013두12362-1 (선고 20131128). 원심은 2000~2002사업연도 작업진행률 조작(전표·보조원장 허위작성 및 재무제표 허위작성)과 이후 익금 과소계상을 일련의 행위로 보아 시행령 제27조 제2항 제1·5·6호의 부당한 방법에 해당한다고 했다. 대법원은 원고가 2007·2008사업연도에는 이미 과다 산입한 익금을 공제하는 소극적 방법으로 과소신고했을 뿐 새로운 부정한 적극적 행위가 없고 누진 -/
def «2013두12362-1» : Facts := { date := 20131128, penalty := some .underReturn, heavy := some true, fraud := some false, breached := some true }

theorem «98두1253-1_ok» : calibrated «98두1253-1» = lawful := by decide
theorem «2000두7520-3_ok» : calibrated «2000두7520-3» = unlawful := by decide
theorem «2000두5944-2_ok» : calibrated «2000두5944-2» = lawful := by decide
theorem «2001두8100-1_ok» : calibrated «2001두8100-1» = lawful := by decide
theorem «2002두10643-1_ok» : calibrated «2002두10643-1» = lawful := by decide
theorem «2005두3714-3_ok» : calibrated «2005두3714-3» = lawful := by decide
theorem «2010두12347-2_ok» : calibrated «2010두12347-2» = lawful := by decide
theorem «2010두12347-4_ok» : calibrated «2010두12347-4» = unlawful := by decide
theorem «2010두12347-5_ok» : calibrated «2010두12347-5» = unlawful := by decide
theorem «2013두12362-1_ok» : calibrated «2013두12362-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두1253-1_literal» : literal «98두1253-1» = lawful := by decide
theorem «2000두7520-3_literal» : literal «2000두7520-3» = unlawful := by decide
theorem «2000두5944-2_literal» : literal «2000두5944-2» = lawful := by decide
theorem «2001두8100-1_literal» : literal «2001두8100-1» = lawful := by decide
theorem «2002두10643-1_literal» : literal «2002두10643-1» = lawful := by decide
theorem «2005두3714-3_literal» : literal «2005두3714-3» = lawful := by decide
theorem «2010두12347-2_literal» : literal «2010두12347-2» = lawful := by decide
theorem «2010두12347-4_literal» : literal «2010두12347-4» = unlawful := by decide
theorem «2010두12347-5_literal» : literal «2010두12347-5» = unlawful := by decide
theorem «2013두12362-1_literal» : literal «2013두12362-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두1253-1", «98두1253-1», lawful),
  ("2000두7520-3", «2000두7520-3», unlawful),
  ("2000두5944-2", «2000두5944-2», lawful),
  ("2001두8100-1", «2001두8100-1», lawful),
  ("2002두10643-1", «2002두10643-1», lawful),
  ("2005두3714-3", «2005두3714-3», lawful),
  ("2010두12347-2", «2010두12347-2», lawful),
  ("2010두12347-4", «2010두12347-4», unlawful),
  ("2010두12347-5", «2010두12347-5», unlawful),
  ("2013두12362-1", «2013두12362-1», unlawful)
]

end VJK.NTS.PenaltyKind.Calibration
