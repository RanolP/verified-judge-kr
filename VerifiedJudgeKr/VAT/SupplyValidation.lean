import VerifiedJudgeKr.VAT.Supply

/-!
# 재화의 공급 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/vat6/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.Supply.Validation

open Verdict

/-- 2014두1956-1 (선고 20160707). 원고는 판매용 또는 용도 미특정으로 수입하여 매입세액을 공제받은 차량을 약 6개월간 임직원 출장 등에 사용하여 가치가 상당히 하락하였으므로 비영업용으로 전용한 것이고, 전용 시에 재화의 공급으로 의제된다. 원심의 이유 설시에 미흡한 점은 있으나 공급의제 규정을 적용한 처분을 적법하다고 본 결론을 대법원이 지지하였다. -/
def «2014두1956-1» : Facts := { date := 20160707, cause := some .selfSupply, business := some true, consideration := some false, inputDeducted := some true }

/-- 2014두1956-2 (선고 20160707). 자동차판매업자인 원고가 비영업용으로 전용되어 공급의제로 과세된 차량을 딜러에게 신차보다 할인하여 다시 판매한 거래는 별도의 부가가치세 과세대상 거래에 해당한다. 원고의 상고이유를 배척하였다. -/
def «2014두1956-2» : Facts := { date := 20160707, cause := some .sale, business := some true, consideration := some true }

/-- 2014두1956-4 (선고 20160707). 시승용 차량은 딜러 요청에 따라 소비자의 구매의사를 강화하여 판매를 촉진하기 위해 제공된 것으로 원고의 자동차판매업에 직접 사용하는 영업용 차량이므로 공급의제 대상이 아니다. 원심 판단을 지지하고 피고의 상고를 기각하였다. -/
def «2014두1956-4» : Facts := { date := 20160707, cause := some .selfSupply, business := some true, consideration := some false }

/-- 2012두22485-1 (선고 20170518). 수탁자 케이비부동산신탁이 신탁재산 관리·처분권한에 기초하여 건물을 우선수익자에게 처분한 것이므로 그 공급에 따른 납세의무자는 원칙적으로 수탁자이고, 위탁자인 원고가 재화를 공급한 것이 아니다. 전원합의체로 위탁자·수익자를 납세의무자로 보던 종전 판례를 변경하였고, 원심의 이유설시는 부적절하나 원고에 대한 처분이 위법하다는 결론을 지지하였다. holding은 -/
def «2012두22485-1» : Facts := { date := 20090223, cause := some .trust, consideration := some true }

/-- 2014두13393-1 (선고 20170615). 대한주택보증은 신탁계약을 원인으로 건물 소유권을 이전받아 수탁자 지위에서 제3자에게 처분한 것이므로, 분양대금 환급 사정만으로 신탁재산 이전과 구별되는 별도의 재화의 공급이 원고로부터 대한주택보증에게 존재한다고 볼 수 없다. 환급 및 구상채무 통지로 건물 권리가 이전되어 재화의 공급에 해당한다고 본 원심을 법리오해로 파기환송하였다. -/
def «2014두13393-1» : Facts := { date := 20170615, cause := some .trust, business := some true }

/-- 2014두6111-1 (선고 20170615). 위탁자인 원고가 공사대금 채무에 갈음하기로 하면서 수탁자에게 상가 등을 이전하고 롯데건설을 우선수익자로 지정하였더라도 수익권은 신탁계약에 의해 원시적으로 채권자에게 귀속되므로 별도의 재화 공급이 존재하지 않는다. 원고가 롯데건설에 재화를 공급하였다고 보아 처분을 적법하다고 한 원심을 법리오해로 파기환송하였다. -/
def «2014두6111-1» : Facts := { date := 20060727, cause := some .trust, business := some true }

/-- 2014두47099-1 (선고 20171114). 위탁자인 소외 회사가 원고의 채권 보전을 위해 신탁계약을 체결하면서 원고를 우선수익자로 지정하였더라도 우선수익권은 원시적으로 원고에게 귀속될 뿐이어서 재화의 공급 자체를 상정할 수 없다. 원심의 이유 설시에 부적절한 점이 있으나 결론을 지지하였다. 담보 목적 신탁이지만 판단 근거는 신탁 구조이므로 holding_reason은 other. -/
def «2014두47099-1» : Facts := { date := 20100611, cause := some .trust, business := some true }

/-- 2017두65524-1 (선고 20180412). 원고가 인증받은 감축실적은 거래되거나 정부에 판매될 수 있어 정부 구매가액만큼의 객관적 재산적 가치가 인정되고, 공단이 지급금을 지급하면서 감축실적을 삭감·보고한 것은 감축실적의 귀속으로서 재화의 공급이다. 원심 판단을 지지하고 원고의 상고를 기각하였다. -/
def «2017두65524-1» : Facts := { date := 20180412, cause := some .sale, business := some true, consideration := some true }

/-- 2016두48362-3 (선고 20180426). 위탁가맹점의 유지보수비 등은 위탁판매수수료 산정 시 차감 항목에 불과한 이익배분 성격이어서 가맹본부가 별도의 재화 또는 용역을 공급하였다거나 그 금액이 대가에 해당한다고 보기 어렵다. 매입세액을 전액 공제받았더라도 전체 매입세액이 달라지지 않는다. 원심이 유지보수·임대 용역과 전기 공급을 인정한 것은 법리오해라며 파기환송하였다. 전기(재화)와 용역이 함께  -/
def «2016두48362-3» : Facts := { date := 20180426, cause := some .other, business := some true, consideration := some false }

/-- 2016두40986-1 (선고 20180628). 분할 사업부문은 독립하여 사업 영위가 가능하고, 분할신설법인이 관련 권리·의무를 포괄승계하였으며(공통 차입금 일부 미승계는 무방), 승계 고정자산을 실제 사용하였고, 분할대가는 전액 주식이었다. 조직형태 변화만 있고 실질적 동일성이 유지되어 과세이연 요건을 충족하므로 재화의 공급으로 보지 않는다는 원심 판단을 지지하고 피고의 상고를 기각하였다. -/
def «2016두40986-1» : Facts := { date := 20080501, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some true }

/-- 2018두33005-3 (선고 20230518). 원고가 멕시코 본사로부터 취득한 테마파크 국내 라이선스를 자회사에 양도한 것은 사업의 포괄적 양도로 볼 수 없고 부가가치세 과세대상인 재화의 공급이라는 원심 판단을 지지하였다. 구체적 이유는 원심 판시에 따른다고만 설시되어 있다. -/
def «2018두33005-3» : Facts := { date := 20230518, cause := some .businessTransfer, business := some true, comprehensive := some false }

/-- 2018두33005-4 (선고 20230518). 상업시설 분양계약의 당사자는 수탁자 한국토지신탁이므로 그 공급에 따른 납세의무는 원칙적으로 수탁자가 부담하고, 원고는 분양수익의 일부로 금원을 취득한 주체일 뿐이다. 위탁자 겸 수익자인 원고에게 납세의무가 있다고 본 원심을 법리오해로 파기환송하였다. holding은 원고의 공급 여부 기준. -/
def «2018두33005-4» : Facts := { date := 20230518, cause := some .trust, business := some true, consideration := some true }

/-- 2025두35626-1 (선고 20260416). 계약당사자의 의사는 꽃의 소유권 이전보다 꽃 장식이 설치된 예식장을 이용하게 하는 데 있었고, 가공계약에도 해당하지 않으므로 꽃 장식 공급은 '화초 및 식물 소매업'이 아닌 '예식장업' 또는 유사 사업으로서 용역의 공급이다. 재화의 공급임을 전제로 한 면세 규정은 적용될 여지가 없다는 원심을 지지하였다. holding은 '재화의 공급' 해당 여부 기준으로  -/
def «2025두35626-1» : Facts := { date := 20260416, cause := some .sale, business := some true, consideration := some true }

theorem «2014두1956-1_ok» : calibrated «2014두1956-1» = supply := by decide
theorem «2014두1956-2_ok» : calibrated «2014두1956-2» = supply := by decide
theorem «2014두1956-4_ok» : calibrated «2014두1956-4» = notSupply := by decide
theorem «2012두22485-1_fail» : calibrated «2012두22485-1» ≠ notSupply := by decide
theorem «2014두13393-1_fail» : calibrated «2014두13393-1» ≠ notSupply := by decide
theorem «2014두6111-1_fail» : calibrated «2014두6111-1» ≠ notSupply := by decide
theorem «2014두47099-1_fail» : calibrated «2014두47099-1» ≠ notSupply := by decide
theorem «2017두65524-1_ok» : calibrated «2017두65524-1» = supply := by decide
theorem «2016두48362-3_ok» : calibrated «2016두48362-3» = notSupply := by decide
theorem «2016두40986-1_ok» : calibrated «2016두40986-1» = notSupply := by decide
theorem «2018두33005-3_ok» : calibrated «2018두33005-3» = supply := by decide
theorem «2018두33005-4_fail» : calibrated «2018두33005-4» ≠ notSupply := by decide
theorem «2025두35626-1_fail» : calibrated «2025두35626-1» ≠ notSupply := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014두1956-1_literal» : literal «2014두1956-1» = supply := by decide
theorem «2014두1956-2_literal» : literal «2014두1956-2» = supply := by decide
theorem «2014두1956-4_literal_fails» : literal «2014두1956-4» ≠ notSupply := by decide
theorem «2012두22485-1_literal_fails» : literal «2012두22485-1» ≠ notSupply := by decide
theorem «2014두13393-1_literal_fails» : literal «2014두13393-1» ≠ notSupply := by decide
theorem «2014두6111-1_literal_fails» : literal «2014두6111-1» ≠ notSupply := by decide
theorem «2014두47099-1_literal_fails» : literal «2014두47099-1» ≠ notSupply := by decide
theorem «2017두65524-1_literal» : literal «2017두65524-1» = supply := by decide
theorem «2016두48362-3_literal» : literal «2016두48362-3» = notSupply := by decide
theorem «2016두40986-1_literal» : literal «2016두40986-1» = notSupply := by decide
theorem «2018두33005-3_literal» : literal «2018두33005-3» = supply := by decide
theorem «2018두33005-4_literal_fails» : literal «2018두33005-4» ≠ notSupply := by decide
theorem «2025두35626-1_literal_fails» : literal «2025두35626-1» ≠ notSupply := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014두1956-1", «2014두1956-1», supply),
  ("2014두1956-2", «2014두1956-2», supply),
  ("2014두1956-4", «2014두1956-4», notSupply),
  ("2012두22485-1", «2012두22485-1», notSupply),
  ("2014두13393-1", «2014두13393-1», notSupply),
  ("2014두6111-1", «2014두6111-1», notSupply),
  ("2014두47099-1", «2014두47099-1», notSupply),
  ("2017두65524-1", «2017두65524-1», supply),
  ("2016두48362-3", «2016두48362-3», notSupply),
  ("2016두40986-1", «2016두40986-1», notSupply),
  ("2018두33005-3", «2018두33005-3», supply),
  ("2018두33005-4", «2018두33005-4», notSupply),
  ("2025두35626-1", «2025두35626-1», notSupply)
]

end VJK.VAT.Supply.Validation
