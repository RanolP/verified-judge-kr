import VerifiedJudgeKr.VAT.Exempt

/-!
# 면세 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/vat26/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.Exempt.Validation

open Verdict

/-- 2012두28636-1 (선고 20150129). 쇠고기는 시행령 제28조 제1항 제7호·시행규칙 별표 1의 수육류로서 미가공식료품이다. 고객이 1층 정육매장에서 쇠고기를 구입·계산함으로써 재화 공급은 종료되었고 원고가 2층 식당에서 쇠고기 자체를 조리하여 제공하지도 않았으므로, 단일 사업자가 함께 운영했다는 사정만으로 음식점 용역을 제공한 것으로 볼 수 없다고 한 원심을 지지하고 실질과세 원칙 위반 주장 -/
def «2012두28636-1» : Facts := { date := 20091231, category := some .food, inScope := some true, separate := some false }

/-- 2016두57472-1 (선고 20170413). 제2종 박물관으로 등록된 사립박물관은 평생교육법 제2조 제2호 (다)목의 평생교육기관이고 도지사 등의 지도·감독을 받으므로 시행령 제30조의 '그 밖의 비영리단체'에 해당하며, 유리만들기 체험학습은 문화예술교육 내지 시민참여교육으로서 면세 교육용역이다. 교육시설관련법에 따라 등록·설립된 것이 아니라는 이유만으로 면세를 부정한 원심을 파기환송했다(2012년  -/
def «2016두57472-1» : Facts := { date := 20121231, category := some .education, inScope := some true, licensed := some true }

/-- 2015두48754-2 (선고 20170711). 지자체가 시설 관리를 위탁하고 단체가 자기 명의·계산으로 제3자에게 공급하는 경우 지자체는 제12조 제1항 제17호의 면세사업이 아니라 그 단체에 부동산임대용역을 공급한 것이고, 시행령 제38조 제3호는 지자체의 부동산임대업을 면세범위에서 제외한다. 의료재단의 신축비 부담과 이익금 30% 납부는 사용·수익과 실질적·경제적 대가관계에 있고 계속·반복성도 있어 -/
def «2015두48754-2» : Facts := { date := 20100630, category := some .public, inScope := some false }

/-- 2024두66181-1 (선고 20250612). 계약은 예술창작품을 관계 법령에 맞게 선정하고 관계관청 심의를 통과하여 제작·설치까지 마쳐 건물 준공이 이루어지게 하는 종합적인 용역 공급으로서, 예술창작품 부분과 심의통과 부분이 각기 구분되는 독자성을 가진다고 보기 어려우므로 부가가치세법 제14조 제1항, 제26조 제2항에 따른 면세 거래가 아니라는 원심을 지지했다. 면세 대상 및 부수 용역 법리오해 주 -/
def «2024두66181-1» : Facts := { date := 20250612, category := some .culture, inScope := some false, incidental := some false, separate := some false }

/-- 2023두45507-1 (선고 20260115). 원고가 외국인관광객에게 세액에서 수수료를 공제한 금액을 환급하고 다음 달 25일경 면세판매자로부터 정산받은 것은 신용 제공이 아니라 수임인으로서 필요비를 먼저 지출했다가 정산받는 과정에 불과하고, 당사자 의사도 금전 대부가 아니며 수수료는 사무처리 대가이다. 금전대부의 필수적 개념요소가 결여되어 금전대부업 및 유사 용역이 아니므로, 고시상 '이자비용' 문언 -/
def «2023두45507-1» : Facts := { date := 20260115, category := some .finance, inScope := some false }

/-- 2025두35626-1 (선고 20260416). 당사자 의사는 꽃의 소유권 이전보다 꽃 장식이 설치된 예식장을 이용하게 하는 데 있었고, 생화는 재사용할 수 없어 설치 인력·비용을 고객이 부담하는 것이며 가공계약도 아니므로, 꽃 장식 공급은 '화초 및 식물 소매업'이 아닌 '예식장업' 또는 유사 사업의 용역 공급이다. 재화 공급을 전제로 한 제26조 제1항 제1호, 구 시행령 제34조 제3항은 적용될 여 -/
def «2025두35626-1» : Facts := { date := 20181231, category := some .food, inScope := some false }

/-- 2025두35626-2 (선고 20260416). 설령 꽃의 소유권이 고객에게 이전된다고 보더라도, 별개 사업장의 꽃 장식 공급은 본점 사업장의 결혼예식용역 공급과 독립적으로 이루어진 것이 아니고 계약 내용에 실제 편입되어 계약 체결·대금 수수가 일괄적으로 이루어졌으므로 결혼예식용역 공급에 부수하여 그에 포함된다는 원심을 지지했다. 원고가 원용한 2001두4849 판결은 사안이 달라 적절하지 않다고 했다. -/
def «2025두35626-2» : Facts := { date := 20181231, category := some .food, incidental := some false, separate := some false, inScope := some false }

/-- 2026두30111-1 (선고 20260716). 면세 의료보건 용역은 의료법에 따른 의사 등이 공급의 주체가 되어 의료법 규정에 따라 제공하는 용역을 의미한다. 비의료인 소외인이 2008. 6.경부터 운영권을 양수해 의사를 고용하여 실질적으로 개설·운영한 요양병원의 용역은 면세 대상이 아니라는 원심을 지지하고, 요양급여비용 지급결정의 공정력 주장도 배척했다(2011년 제1기~2018년 제1기). -/
def «2026두30111-1» : Facts := { date := 20180630, category := some .medical, inScope := some false, licensed := some false }

theorem «2012두28636-1_ok» : calibrated «2012두28636-1» = exempt := by decide
theorem «2016두57472-1_ok» : calibrated «2016두57472-1» = exempt := by decide
theorem «2015두48754-2_ok» : calibrated «2015두48754-2» = taxable := by decide
theorem «2024두66181-1_ok» : calibrated «2024두66181-1» = taxable := by decide
theorem «2023두45507-1_ok» : calibrated «2023두45507-1» = taxable := by decide
theorem «2025두35626-1_ok» : calibrated «2025두35626-1» = taxable := by decide
theorem «2025두35626-2_ok» : calibrated «2025두35626-2» = taxable := by decide
theorem «2026두30111-1_ok» : calibrated «2026두30111-1» = taxable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2012두28636-1_literal» : literal «2012두28636-1» = exempt := by decide
theorem «2016두57472-1_literal» : literal «2016두57472-1» = exempt := by decide
theorem «2015두48754-2_literal» : literal «2015두48754-2» = taxable := by decide
theorem «2024두66181-1_literal» : literal «2024두66181-1» = taxable := by decide
theorem «2023두45507-1_literal» : literal «2023두45507-1» = taxable := by decide
theorem «2025두35626-1_literal» : literal «2025두35626-1» = taxable := by decide
theorem «2025두35626-2_literal» : literal «2025두35626-2» = taxable := by decide
theorem «2026두30111-1_literal» : literal «2026두30111-1» = taxable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2012두28636-1", «2012두28636-1», exempt),
  ("2016두57472-1", «2016두57472-1», exempt),
  ("2015두48754-2", «2015두48754-2», taxable),
  ("2024두66181-1", «2024두66181-1», taxable),
  ("2023두45507-1", «2023두45507-1», taxable),
  ("2025두35626-1", «2025두35626-1», taxable),
  ("2025두35626-2", «2025두35626-2», taxable),
  ("2026두30111-1", «2026두30111-1», taxable)
]

end VJK.VAT.Exempt.Validation
