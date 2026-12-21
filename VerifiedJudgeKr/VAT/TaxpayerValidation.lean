import VerifiedJudgeKr.VAT.Taxpayer

/-!
# 부가가치세 납세의무자(사업자) 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/vat3/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.Taxpayer.Validation

open Verdict

/-- 2012두22485-1 (선고 20170518). 수탁자 케이비부동산신탁이 신탁재산의 관리·처분권한에 기초하여 건물을 처분한 거래행위를 한 것이므로 납세의무자는 원칙적으로 수탁자이다. 위탁자인 원고를 납세의무자로 본 처분은 위법하다는 원심 결론은 (이유설시는 부적절하나) 정당하다고 하여 피고 상고를 기각하였다. 위탁자·수익자를 납세의무자로 본 종전 판례를 변경한 전원합의체 판결. -/
def «2012두22485-1» : Facts := { date := 20090223, premise := some true, trust := some true, securityDisposal := some true, designatedDev := some false, settlorName := some false, trustSet := some 20080630, trustRole := some .settlor }

/-- 2015두48754-2 (선고 20170711). 피고는 매입세액이 부동산임대업이 아닌 원고의 고유목적사업 관련 공익목적 매입세액이라는 이유로 경정청구를 거부하였다. 원심은 재단의 신축비용 부담·이익금 납부가 사용·수익과 대가관계에 있고, 원고가 다수의 행정재산을 지속적으로 임대하여 왔으며 규모·기간에 비추어 계속성·반복성이 있어 부동산임대사업의 일환인 과세거래라고 보아 제2처분이 위법하다고 하였고, 대법 -/
def «2015두48754-2» : Facts := { date := 20080701, premise := some false, continuous := some true }

/-- 2018두33005-3 (선고 20230518). 상업시설 분양계약의 당사자는 수탁자 한국토지신탁이므로 납세의무는 원칙적으로 수탁자가 부담하고, 원고는 분양수익의 일부로 금원을 취득한 주체일 뿐이다. 원고가 상업시설을 공급하였음을 전제로 한 2009년 제1기 부과 부분은 위법하다. 위탁자 겸 수익자에게 납세의무가 있음을 전제로 적법하다고 본 원심을 파기환송(대법원 법리 방향으로 unlawful 기재). e -/
def «2018두33005-3» : Facts := { date := 20090101, premise := some true, trust := some true, securityDisposal := some false, designatedDev := some false, settlorName := some false, trustSet := some 20040319, trustRole := some .settlor }

theorem «2012두22485-1_fail» : calibrated «2012두22485-1» ≠ unlawful := by decide
theorem «2015두48754-2_ok» : calibrated «2015두48754-2» = unlawful := by decide
theorem «2018두33005-3_fail» : calibrated «2018두33005-3» ≠ unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2012두22485-1_literal_fails» : literal «2012두22485-1» ≠ unlawful := by decide
theorem «2015두48754-2_literal» : literal «2015두48754-2» = unlawful := by decide
theorem «2018두33005-3_literal_fails» : literal «2018두33005-3» ≠ unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2012두22485-1", «2012두22485-1», unlawful),
  ("2015두48754-2", «2015두48754-2», unlawful),
  ("2018두33005-3", «2018두33005-3», unlawful)
]

end VJK.VAT.Taxpayer.Validation
