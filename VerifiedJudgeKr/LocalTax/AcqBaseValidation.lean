import VerifiedJudgeKr.LocalTax.AcqBase

/-!
# 취득세 과세표준 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/acq10/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.AcqBase.Validation

open Verdict

/-- 2014두46935-1 (선고 20180329). 대법원은 취득에 사용할 목적으로 직접 차입한 자금의 이자는 과세표준에 포함되지만, 그 밖의 목적으로 차입한 자금의 이자는 자본화하여 취득가격에 반영하는 등 특별한 사정이 없는 한 취득을 위하여 간접적으로 소요되어 실질적으로 투자된 것으로 볼 수 있어야 합산할 수 있고 그 증명책임은 과세관청에 있다고 하였다. 원고는 이자를 자본화한 바 없고 피고 제출 증거로 -/
def «2014두46935-1» : Facts := { date := 20101231, kind := .scope, acqType := some .onerous, corp := some true, item := some .constructionInterest, relation := some .unclear, included := some true }

/-- 2016두61907-1 (선고 20180329). 원심은 이 부담금들이 도시개발사업으로 조성된 대지에 건축물을 신축하기 위한 준비행위 또는 수반행위에 필수적으로 소요된 비용이고, 조합이 납부하였으나 원고들이 체비지 제공으로 부담한 것이므로 원고들 소유 부지 면적에 해당하는 부분은 필수불가결하게 지급된 간접비용이라고 보아 건축물 신축 과세표준에 포함시킨 처분이 적법하다고 판단하였다. 대법원은 이유 설시에 일 -/
def «2016두61907-1» : Facts := { date := 20101231, kind := .scope, acqType := some .original, corp := some true, item := some .mandatoryCharge, relation := some .necessary, included := some true }

/-- 2016두61907-2 (선고 20180329). 원심은 이 부담금들이 부지의 지목을 변경하기 위해 의무적으로 부담해야 할 비용이고 원고들이 체비지 제공으로 부담한 것이므로 지목변경을 위하여 필수불가결하게 지급된 간접비용이라고 보아 지목변경 과세표준에 포함시킨 처분이 적법하다고 판단하였고, 대법원은 그 결론을 수긍하였다. 원고는 주식회사 외 1인이고 나머지 1인이 법인인지는 판결문에 없다. -/
def «2016두61907-2» : Facts := { date := 20101231, kind := .scope, acqType := some .deemedChange, corp := some true, item := some .mandatoryCharge, relation := some .necessary, included := some true }

/-- 2017두35844-1 (선고 20180329). 원심은 이 부담금들이 도시개발사업으로 조성된 대지에 건축물을 신축하기 위한 수반행위에 소요된 필수적 간접비용이고, 조합이 납부하였으나 원고가 체비지 제공으로 부담한 것이므로 아파트 신축 과세표준에 포함시킨 처분이 적법하다고 판단하였다. 대법원은 간접비용의 범위 및 도시개발사업에 관한 법리오해가 없다고 수긍하였다. 취득일·금액은 판결문에 없다. -/
def «2017두35844-1» : Facts := { date := 20101231, kind := .scope, acqType := some .original, corp := some true, item := some .mandatoryCharge, relation := some .necessary, included := some true }

/-- 2017두35844-2 (선고 20180329). 원심은 이 부담금들이 토지의 지목을 변경하기 위해 의무적으로 부담해야 하는 간접비용이고 원고가 체비지 제공으로 부담한 것이므로 지목변경 과세표준에 포함시킨 처분이 적법하다고 판단하였고, 대법원은 이를 수긍하였다. -/
def «2017두35844-2» : Facts := { date := 20101231, kind := .scope, acqType := some .deemedChange, corp := some true, item := some .mandatoryCharge, relation := some .necessary, included := some true }

/-- 2017두35844-4 (선고 20180329). 원심은 토지 지상에 건축물 공사가 수반되는 경우 해당 토지가 건축물 부속토지로서의 기능을 갖추게 되는 시점에 비로소 지목이 사실상 변경되고, 이 사건 토지는 아파트가 완공됨으로써 주된 용도가 사실상 대지로 변경되었으므로 그 전에 이미 지급되거나 지급원인이 발생한 조경공사비는 지목변경 과세표준에 포함되어야 한다고 판단하였다. 대법원은 지목의 사실상 변경에 관 -/
def «2017두35844-4» : Facts := { date := 20101231, kind := .scope, acqType := some .deemedChange, corp := some true, item := some .landscape, beforeAcq := some true, included := some true }

/-- 2019두45074-1 (선고 20191128). 원고는 교환으로 내준 부동산의 감정평가액 5,743,407,000원을 과세표준으로 신고·납부한 뒤, 취득한 부동산의 감정평가액 3,097,556,000원이 과세표준이라며 경정청구를 하였고 피고가 거부하였다. 대법원은 감정평가 차액은 원고가 상대방에게 증여한 것으로 취득 부동산을 취득하는 데 들었다고 할 수 없어 과세표준은 취득 부동산의 감정평가액 상당이고, -/
def «2019두45074-1» : Facts := { date := 20170725, kind := .scope, acqType := some .exchange, item := some .other, beforeAcq := some true, included := some true }

/-- 2022두42402-1 (선고 20221201). 대법원은 시행령 제18조 제1항 제5호의 ‘취득자 조건 부담액과 채무인수액’은 당사자의 약정에 따른 것만을 의미하는데 체납관리비는 법률의 규정에 따라 승계된 것이어서 제5호에 해당하지 않고, 경매 구분건물과 대가관계에 있다고 보기 어려우며 취득하기 위하여 인수한 채무가 아니라 취득함에 따라 비로소 부담하게 된 채무에 불과하여 제7호의 준하는 비용에도 해당하 -/
def «2022두42402-1» : Facts := { date := 20181231, kind := .scope, acqType := some .onerous, item := some .other, included := some true }

/-- 2025두34052-1 (선고 20260212). 원심은 이 부분이 시행령 제18조 제2항 제1호·제5호의 ‘취득하는 물건의 판매를 위한 광고선전비 등의 판매비용과 그와 관련한 부대비용’ 또는 ‘그에 준하는 비용’으로 봄이 타당하다는 등의 이유로 취득가격에서 제외되어야 한다고 판단하였고, 대법원은 이를 정당하다고 수긍하였다. 총회 관련 비용과 대의원회의비에 관한 판단 내용은 대법원 판결문에 나타나 있지 않 -/
def «2025두34052-1» : Facts := { date := 20191231, kind := .scope, acqType := some .original, item := some .other, relation := some .sale, included := some true }

/-- 2025두34052-2 (선고 20260212). 원심은 원고가 아파트 분양을 위해 신문광고를 하고 광고대행업자를 선정하는 과정에서 지출한 판매비가 시행령 제18조 제2항 제1호·제5호에 따라 취득가격에 포함된다고 볼 수 없다고 판단하였고, 대법원은 이를 수긍하였다. 경정거부처분 취소 사건으로, 원고가 과세표준에서 제외를 구한 항목이다. 재건축 건축물의 취득일·금액은 판결문에 없고, 조합이 법인이라는 기재 -/
def «2025두34052-2» : Facts := { date := 20191231, kind := .scope, acqType := some .original, item := some .advertisingSales, relation := some .sale, included := some true }

/-- 2025두34052-3 (선고 20260212). 원심은 음향시설 및 주방시설이 건축물과 분리할 수 없을 정도로 부착·합체되어 일체로서 효용가치를 이루고 있다고 볼 수 없는 이상 그 설치 비용은 취득가격에 포함되어서는 안 된다고 판단하였고, 대법원은 구 지방세법 제7조 제3항 등에 관한 법리오해가 없다고 수긍하였다. 법원이 건축물과 일체를 이루지 않는 시설이라고 인정하였으므로 cost_relation을 o -/
def «2025두34052-3» : Facts := { date := 20191231, kind := .scope, acqType := some .original, item := some .attachedFixture, relation := some .otherObject, included := some true }

/-- 2025두34052-4 (선고 20260212). 원심은 종전 부동산 취득비용은 재건축 건축물을 취득하기 위해 필수적으로 발생하는 비용으로 봄이 타당하다는 등의 이유로 과세표준에서 제외되어야 한다는 원고 주장을 배척하였고, 대법원은 이를 정당하다고 수긍하였다. 경정거부처분 취소 사건으로, 원고가 과세표준에서 제외를 구한 항목이다. 재건축 건축물의 취득일·금액은 판결문에 없고, 조합이 법인이라는 기재도 없다 -/
def «2025두34052-4» : Facts := { date := 20191231, kind := .scope, acqType := some .original, item := some .other, relation := some .necessary, included := some true }

/-- 2026두30758-1 (선고 20260812). 원심은 피고가 간주취득세 과세표준을 부동산의 취득원가를 기준으로 산정한 것이 타당하고, 원고가 차감을 주장하는 평가충당금은 산정의 적정성을 뒷받침할 객관적 자료가 없어 신빙할 수 없다고 판단하였다. 대법원은 '신고가액이 장부가액보다 우선함이 원칙'이라는 원심의 전제는 적절하지 않다고 하면서도, 신고가액이 과다하게 신고되었다는 주장으로 선해하더라도 평가충당금 -/
def «2026두30758-1» : Facts := { date := 20211231, kind := .method, acqType := some .deemedShareholder, corp := some true, basis := some .corpBookTotal, proof := some .corpBooks }

theorem «2014두46935-1_fail» : calibrated «2014두46935-1» ≠ undetermined := by decide
theorem «2016두61907-1_ok» : calibrated «2016두61907-1» = lawful := by decide
theorem «2016두61907-2_ok» : calibrated «2016두61907-2» = lawful := by decide
theorem «2017두35844-1_ok» : calibrated «2017두35844-1» = lawful := by decide
theorem «2017두35844-2_ok» : calibrated «2017두35844-2» = lawful := by decide
theorem «2017두35844-4_fail» : calibrated «2017두35844-4» ≠ lawful := by decide
theorem «2019두45074-1_fail» : calibrated «2019두45074-1» ≠ unlawful := by decide
theorem «2022두42402-1_fail» : calibrated «2022두42402-1» ≠ unlawful := by decide
theorem «2025두34052-1_ok» : calibrated «2025두34052-1» = unlawful := by decide
theorem «2025두34052-2_ok» : calibrated «2025두34052-2» = unlawful := by decide
theorem «2025두34052-3_ok» : calibrated «2025두34052-3» = unlawful := by decide
theorem «2025두34052-4_ok» : calibrated «2025두34052-4» = lawful := by decide
theorem «2026두30758-1_ok» : calibrated «2026두30758-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014두46935-1_literal_fails» : literal «2014두46935-1» ≠ undetermined := by decide
theorem «2016두61907-1_literal» : literal «2016두61907-1» = lawful := by decide
theorem «2016두61907-2_literal» : literal «2016두61907-2» = lawful := by decide
theorem «2017두35844-1_literal» : literal «2017두35844-1» = lawful := by decide
theorem «2017두35844-2_literal» : literal «2017두35844-2» = lawful := by decide
theorem «2017두35844-4_literal_fails» : literal «2017두35844-4» ≠ lawful := by decide
theorem «2019두45074-1_literal_fails» : literal «2019두45074-1» ≠ unlawful := by decide
theorem «2022두42402-1_literal_fails» : literal «2022두42402-1» ≠ unlawful := by decide
theorem «2025두34052-1_literal» : literal «2025두34052-1» = unlawful := by decide
theorem «2025두34052-2_literal» : literal «2025두34052-2» = unlawful := by decide
theorem «2025두34052-3_literal_fails» : literal «2025두34052-3» ≠ unlawful := by decide
theorem «2025두34052-4_literal» : literal «2025두34052-4» = lawful := by decide
theorem «2026두30758-1_literal» : literal «2026두30758-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014두46935-1", «2014두46935-1», undetermined),
  ("2016두61907-1", «2016두61907-1», lawful),
  ("2016두61907-2", «2016두61907-2», lawful),
  ("2017두35844-1", «2017두35844-1», lawful),
  ("2017두35844-2", «2017두35844-2», lawful),
  ("2017두35844-4", «2017두35844-4», lawful),
  ("2019두45074-1", «2019두45074-1», unlawful),
  ("2022두42402-1", «2022두42402-1», unlawful),
  ("2025두34052-1", «2025두34052-1», unlawful),
  ("2025두34052-2", «2025두34052-2», unlawful),
  ("2025두34052-3", «2025두34052-3», unlawful),
  ("2025두34052-4", «2025두34052-4», lawful),
  ("2026두30758-1", «2026두30758-1», lawful)
]

end VJK.LocalTax.AcqBase.Validation
