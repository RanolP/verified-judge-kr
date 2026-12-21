import VerifiedJudgeKr.VAT.Taxpayer

/-!
# 부가가치세 납세의무자(사업자) hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/vat3/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.Taxpayer.Holdout

open Verdict

/-- 82누546-1 (선고 19830727). 원고가 고철을 수집하여 인천제철에 납품 매도하면서 납품명의만 타인 명의를 빌렸으므로 거래는 실질상·사실상 원고에게 귀속되고, 실질과세의 원칙상 원고에게 납부의무가 있다고 본 원심을 정당하다고 하였다. -/
def «82누546-1» : Facts := { date := 19830727, dateIsJudgment := true, premise := some true, actor := some .self }

/-- 83누712-1 (선고 19840529). 원고(특수공법인)와 해산한 소외 사단법인 농지개량조합연합회는 사업목적·조직운영이 같더라도 별개의 법인이다. 1977. 7. 1.부터 1978. 5. 12.까지의 거래는 소외 사단법인이 사업주체가 되어 공급한 것이므로 그 납세의무자가 원고가 될 수 없다고 본 원심을 정당하다고 하였다. 타인의 계산 여부가 아니라 공급 주체가 별개 법인이라는 이유이므로 acto -/
def «83누712-1» : Facts := { date := 19770701, premise := some true }

/-- 84누414-1 (선고 19841113). 원고 등 10명이 공동으로 자금을 출자하여 건물 1동을 취득하고 여러 상가점포로 구분 분양한 것이고, 이는 공동으로 출자하여 한 것이어서 개인별로 나누어 볼 것이 아니므로 건물분양판매업에 해당한다고 본 원심을 정당하다고 하였다. 등기는 각 출자자 명의로 보존·이전되었다(단체 명의 거래라는 인정은 없고 '공동으로 출자하여 한 것'이라는 인정만 있음). 단체의 -/
def «84누414-1» : Facts := { date := 19841113, dateIsJudgment := true, premise := some true, groupEntity := some false, actor := some .group }

/-- 84누629-1 (선고 19841226). 원고는 정미소업·중장비사업 수입으로 재산 가치보존·증식 목적으로 지금을 매입해 두었다가 사업 실패 후 어떠한 사업조직을 갖추고 계속 반복할 의사 없이 단순히 현금을 마련하고자 미도금속 경영자에게 판매를 위탁하여 전량 매도하였다. 사업상 독립하여 재화를 공급한 것이 아니어서 납세의무가 없다고 본 원심을 정당하다고 하여 피고 상고를 기각하였다. 매도 시기는 ' -/
def «84누629-1» : Facts := { date := 19810401, premise := some true, form := some false, continuous := some false, actor := some .self }

/-- 86누216-1 (선고 19860909). 원고가 1982. 6. 1. 대지를 매입하고 대금 중 일부의 지급방법으로 매도인에게 주택 1동을 건축하여 준 것은 일시적인 것에 불과하여 사업자에 해당하지 않는다고 본 원심을 정당하다고 하였다. 1과세기간에 2동을 신축한 셈이더라도 1동은 자신의 주택이어서 사업형태를 갖추고 계속 반복적 의사로 공급한 것으로 보기 어렵다고 하였다. 주택 공급일은 판결문에 없 -/
def «86누216-1» : Facts := { date := 19860909, dateIsJudgment := true, premise := some true, form := some false, continuous := some false }

/-- 86누493-1 (선고 19860923). 모가 원고들이 상속받은 대지 위에 원고들 명의로 건물을 짓고 자녀들의 생계유지를 위하여 모 명의로 정비사업허가를 받아 경영하였다. 원고들의 모에 대한 대지·건물 임대용역의 공급은 사업상의 목적이 아니라 가족 구성원으로서 가계를 관리·유지하기 위한 목적에서 이루어진 것이어서 사업상 독립적으로 용역을 공급하는 자에 해당하지 않는다고 본 원심을 수긍하였다. 사업 -/
def «86누493-1» : Facts := { date := 19860923, dateIsJudgment := true, premise := some true, profit := some false }

/-- 86누622-1 (선고 19870120). 사업자에는 당해 공급 자체를 사업으로 하는 자뿐 아니라 자기 사업의 범위 내에서 이와 관련 또는 부수하여 공급하는 자도 포함된다. 점포 분양은 원고가 영위하는 사업의 범위 내에서 관련·부수하여 이루어진 재화의 공급이므로 원고에게 납세의무가 있다는 취지의 원심을 정당하다고 하여 원고 상고를 기각하였다. 처분은 환급거부처분이며 판결문에 처분사유의 상세는 없으나 -/
def «86누622-1» : Facts := { date := 19840201, premise := some true }

/-- 86누489-1 (선고 19870324). 원고와 남편이 각자의 사업과 관계없이 재산증식 목적으로 1984. 5. 11. 성업공사로부터 공장 토지·건물·기계류를 매수하였다가 그중 기계를 1984. 5. 31. 매도하였다. 원고가 비록 사업자라 하더라도 이 기계 양도는 그 사업과 관련 없이 이루어진 것이어서 납세의무가 없다고 본 원심을 정당하다고 하였다. 원고가 (아동복제조업의) 사업자임은 인정되었고 -/
def «86누489-1» : Facts := { date := 19840531, premise := some true }

/-- 86누876-1 (선고 19870526). 원고가 토지를 매수하여 택지로 조성·분할하고, 미분양 택지에 건물 5동을 신축하면서 1필지는 원고, 4필지는 소외인들 명의로 등기와 건축허가를 받았으나 실질적으로 원고가 자기사업으로 신축하였고 '명성단독주택 3차 분양'이라 표방하여 광고·매도하였다. 부동산매매를 사업목적으로 나타내어 판매하였거나 1과세기간 중 2회 이상 판매하여 부동산매매업 사업자에 해당한 -/
def «86누876-1» : Facts := { date := 19870526, dateIsJudgment := true, premise := some true, continuous := some true, actor := some .self }

/-- 86누915-1 (선고 19870825). 원고는 소유 목적으로 건물을 신축해 일부는 처에게 여관업을 하게 하고 일부는 임대하다가 자금압박으로 1층 부분만 1981.6.2.~1982.2.26. 임차인들에게 양도하였고, 나머지 층은 그대로 소유하며 다른 부동산매매를 한 사실이 없다. 사실상의 부동산매매업자도 아니고 부동산매매를 사업목적으로 나타내어 판매한 것도 아니며 1과세기간 중 1회 이상 취득·2 -/
def «86누915-1» : Facts := { date := 19810602, premise := some true, continuous := some false }

/-- 88누5754-1 (선고 19890214). 원고는 광업권을 취득한 뒤 1984.11.29. 소외 회사에 양도할 때까지 석회석채광업을 경영한 사실이 없고 채광계획 인가·산림훼손허가신청 등 준비절차도 한 일이 없다. 원고가 대표이사인 소외 회사가 광업권을 양수하여 채광업을 경영하였더라도 원고 개인을 사업자로 볼 수 없다고 하여 과세처분을 위법하다고 본 원심을 정당하다고 하고 피고 상고를 기각. -/
def «88누5754-1» : Facts := { date := 19841129, premise := some true, form := some false }

/-- 88누11339-1 (선고 19890725). 원심은 건물건축과 관련 없는 기계장치 매도는 일회성·우연성에 그쳐 사업상 독립하여 재화를 공급한 경우가 아니라고 보아 처분을 위법하다고 하였다. 대법원은 부동산임대 및 주택건축판매를 사업목적으로 하는 원고가 주택 건축·판매 목적으로 매수한 것 중 택지조성에 불필요한 기계장치를 분리 매도한 것은 원고가 영위하는 사업의 범위 내에서 이와 관련 또는 부수하여 이 -/
def «88누11339-1» : Facts := { date := 19840521, premise := some true, form := some true }

/-- 89누2646-1 (선고 19900227). 원심은 원고가 1984.5.1. 도급계약을 체결하고(같은 날 건설회사 명의를 빌려 노임도급계약 체결) 1984.5.27.~12.6. 대금 117,300,000원을 수령한 사실만으로 건설업 사업자라고 보았다. 대법원은 건축사무소 사무장으로 근무하는 자라는 사실만으로는 사업형태를 갖추고 계속적·반복적 의사로 건설용역을 공급하는 사업자라고 단정하기에 미흡하고,  -/
def «89누2646-1» : Facts := { date := 19840501, premise := some true, actor := some .self }

/-- 89누6952-1 (선고 19900424). 원고는 3년 이내 건축 제한이 있는 분양 토지에 별다른 재산·직업 없이 생계 방편으로 건물을 지어 임대하기로 하고 사채를 얻어 신축하였으나 채무변제를 위해 부득이 대지와 건물을 매각하였다. 이러한 취득·신축·매매 경위에 비추어 원고가 사업형태를 갖추고 계속적·반복적 의사로 매도한 것이 아니라고 한 원심 판단을 수긍하고 피고 상고를 기각. -/
def «89누6952-1» : Facts := { date := 19900424, dateIsJudgment := true, premise := some true, form := some false, continuous := some false }

/-- 90누1311-1 (선고 19900522). 원고가 1983.8.25.~1988.11.18. 약 5년간 10회에 걸쳐 10개 부동산을 신축 취득하여 그중 7개를 양도하였고 보유기간이 20일~9개월의 단기간인 점, 규모 등에 비추어 수익을 목적으로 한 사업활동으로 볼 수 있을 정도의 계속성과 반복성이 있다고 보아 부가가치세·종합소득세 부과처분을 적법하다고 한 원심을 수긍하고 이 부분 원고 상고를 기각. -/
def «90누1311-1» : Facts := { date := 19900522, dateIsJudgment := true, premise := some true, continuous := some true, profit := some true }

/-- 90누1311-2 (선고 19900522). 원심은 공유건물(7번) 양도에 따른 부가가치세 전부를 원고에게 부과한 처분을 적법하다고 하였다. 대법원은 소외 1은 단 1회 1/2 지분을 처분한 것에 불과하여 부동산매매업자로 볼 수 없고, 사업자인 원고와 공동으로 처분하였다는 사정만으로 부동산매매업자가 되는 것도 아니므로 원고를 공유물·공동사업에 관한 연대납세의무자로 볼 수 없어 소외 1 지분 부분에 한 -/
def «90누1311-2» : Facts := { date := 19880701, premise := some true, continuous := some false }

/-- 90누6958-1 (선고 19910222). 납세의무자는 사업상 독립적으로 재화·용역을 공급하는 사업자이고 공급받는 자는 담세자일 뿐이므로, 세금계산서 교부의 어려움 등 거래징수를 하지 못한 이유나 책임소재에 따라 납세의무자가 달라지지 않는다. 원심이 공급 상대방을 보험회사로 인정한 것은 잘못(피보험자)이나 사업자인 원고에게 납부의무가 있다는 결론에는 영향이 없다고 하여 원고 상고를 기각. 납세의무자 -/
def «90누6958-1» : Facts := { date := 19910222, dateIsJudgment := true, premise := some true, form := some true }

/-- 90누7388-1 (선고 19910409). 원고는 1987.6.20.과 9.15. 두 차례 광학렌즈 및 부품, 기계장치를 대금 27억 원과 384,282,175원에 매도하였다. 원심은 물품이 상당한 전문지식을 요하고 양이 트럭 4,5대분으로 많으며 대금이 다액인 점에 비추어, 별도의 사업장을 경영하는 등 사업형태를 갖추고 있지 않고 매도 횟수가 2회에 불과하더라도 사업상 독립적으로 재화를 공급하는  -/
def «90누7388-1» : Facts := { date := 19870620, premise := some true, form := some false }

/-- 90누10209-1 (선고 19910423). 사업자가 공급받는 자로부터 실제로 거래징수를 하였는지, 거래징수를 하지 못한 데 대한 책임 유무, 징수 가능성 등을 따져 납세의무 유무를 가릴 것이 아니라고 하였다. 원심이 공급받은 자를 보험회사로 인정한 것은 잘못(보험계약자·피보험자)이나 원고의 납세의무 존부·범위가 달라지지 않으므로 부과처분이 적법하다는 원심 결론은 정당하다고 하여 원고 상고를 기각.  -/
def «90누10209-1» : Facts := { date := 19910423, dateIsJudgment := true, premise := some true }

/-- 90누9155-2 (선고 19910423). 원심은 1986.2.26.~1988.3.18. 주택 5동 신축 판매 중 목록 1,2 거래는 소득세법기본통칙(1과세기간 내 1동 이상 신축·2동 이상 판매) 등에 비추어 사업성이 없다고 보아 그에 대한 부가가치세 등 부과처분을 취소하였다. 대법원은 5동의 신축양도행위는 모두 수익을 목적으로 한 것으로 계속성과 반복성이 있는 사업활동으로 보기에 충분하고 처음  -/
def «90누9155-2» : Facts := { date := 19860701, premise := some true, continuous := some true, profit := some true }

/-- 90누8442-1 (선고 19910528). 원심은 원고가 건설회사 명의만을 빌려 소외 회사와 노무도급계약을 체결하고 용역을 제공하고 대가를 받은 사실을 인정하면서도, 원고가 사업형태를 갖추고 계속적·반복적 의사로 재화·용역을 공급하는 사업자에 해당한다고 볼 자료가 없다고 하여 과세처분을 위법하다고 하였다. 대법원은 시간적 경과가 요구되는 단 한 번의 용역을 공급할 의사로 용역을 제공하는 경우까지 계 -/
def «90누8442-1» : Facts := { date := 19910528, dateIsJudgment := true, premise := some true, form := some false, continuous := some false, actor := some .self }

/-- 92누5225-1 (선고 19920724). 원심은 건물 규모가 크고(지하 1층 지상 5층, 연면적 1,156.76㎡) 준공검사 후 1주일 정도 만에 양도한 점을 들어 매매 의사로 신축·매도한 것으로 추정하여 처분을 적법하다고 하였다. 대법원은 원고들이 사채 등으로 신축하여 일부는 거주하고 나머지는 임대하다가 자금사정으로 부득이 전체를 1인에게 양도한 것이고, 단 1회 양도하였을 뿐 다른 부동산 매매 -/
def «92누5225-1» : Facts := { date := 19891019, premise := some true, form := some false, continuous := some false }

/-- 93누1053-1 (선고 19930511). 원고는 대지와 지상건물을 취득한 후 3개월여 만에 건물을 철거하고 지하 1층 지상 4층 근린생활시설 및 주택을 신축한 다음 1개월여 만에 대지와 함께 양도하였고, 그 전에도 1982년부터 약 6년 동안 7회에 걸쳐 같은 방식의 거래를 하였으며 이후에도 유사한 거래를 하였다. 원고는 부동산매매업의 일환으로 양도하였다고 본 원심을 정당하다고 하여 원고 상고를  -/
def «93누1053-1» : Facts := { date := 19930511, dateIsJudgment := true, premise := some true, continuous := some true }

/-- 94누8969-1 (선고 19941209). 주택 6동의 신축양도가 명의상으로는 물론 실질에 있어서도 원고에 의하여 이루어진 것이라고 본 원심을 수긍하였다. 택지를 6필지로 분할하여 주택 6동을 신축한 다음 1989년과 1990년에 걸쳐 모두 처분한 것은 당초부터 수익을 목적으로 계속적·반복적으로 행하여진 것으로 인정하기에 충분하다고 하고, 건설업 면허나 허가를 받아 경영하였을 것을 요하지 않는다고  -/
def «94누8969-1» : Facts := { date := 19890101, premise := some true, continuous := some true, profit := some true, actor := some .self }

/-- 94누11712-1 (선고 19941223). 원고는 1990.11.22. 소유 토지 약 15,000여 평을 임대하여 1991.12.30.까지 토사석을 채취하게 하는 계약을 체결하고 계약금 8천만 원, 1991.1.5. 잔금 1억 원을 수령하였다. 임대 목적, 1년 이상의 기간, 넓은 면적, 비교적 고액인 대가에 비추어, 원고가 부동산임대를 위한 별도의 사업장을 경영하는 등 사업형태를 갖추고 있지 않고 -/
def «94누11712-1» : Facts := { date := 19901122, premise := some true, form := some false }

/-- 97누14927-1 (선고 19990709). 원고는 문화교류·친목 등을 목적으로 설립된 비영리 사단법인으로 식당·수영장·운동시설·사우나를 갖추고 회원 및 회원이 동반한 비회원에게 사용하게 하면서 가입비·기여금·최저부담금·월회비·식대를 받았다. 대법원은 용역을 공급받는 상대방이 주로 회원들이더라도 원고는 자기계산 및 자기책임하에 용역을 공급한 것이므로 사업상 독립하여 용역을 공급하는 자에 해당하고, 설 -/
def «97누14927-1» : Facts := { date := 19990709, dateIsJudgment := true, premise := some true, form := some true, independent := some true, profit := some false, actor := some .self }

theorem «82누546-1_ok» : calibrated «82누546-1» = lawful := by decide
theorem «83누712-1_fail» : calibrated «83누712-1» ≠ unlawful := by decide
theorem «84누414-1_fail» : calibrated «84누414-1» ≠ lawful := by decide
theorem «84누629-1_ok» : calibrated «84누629-1» = unlawful := by decide
theorem «86누216-1_ok» : calibrated «86누216-1» = unlawful := by decide
theorem «86누493-1_fail» : calibrated «86누493-1» ≠ unlawful := by decide
theorem «86누622-1_fail» : calibrated «86누622-1» ≠ lawful := by decide
theorem «86누489-1_fail» : calibrated «86누489-1» ≠ unlawful := by decide
theorem «86누876-1_ok» : calibrated «86누876-1» = lawful := by decide
theorem «86누915-1_ok» : calibrated «86누915-1» = unlawful := by decide
theorem «88누5754-1_ok» : calibrated «88누5754-1» = unlawful := by decide
theorem «88누11339-1_ok» : calibrated «88누11339-1» = lawful := by decide
theorem «89누2646-1_fail» : calibrated «89누2646-1» ≠ undetermined := by decide
theorem «89누6952-1_ok» : calibrated «89누6952-1» = unlawful := by decide
theorem «90누1311-1_ok» : calibrated «90누1311-1» = lawful := by decide
theorem «90누1311-2_ok» : calibrated «90누1311-2» = unlawful := by decide
theorem «90누6958-1_ok» : calibrated «90누6958-1» = lawful := by decide
theorem «90누7388-1_fail» : calibrated «90누7388-1» ≠ lawful := by decide
theorem «90누10209-1_fail» : calibrated «90누10209-1» ≠ lawful := by decide
theorem «90누9155-2_ok» : calibrated «90누9155-2» = lawful := by decide
theorem «90누8442-1_ok» : calibrated «90누8442-1» = unlawful := by decide
theorem «92누5225-1_ok» : calibrated «92누5225-1» = unlawful := by decide
theorem «93누1053-1_ok» : calibrated «93누1053-1» = lawful := by decide
theorem «94누8969-1_ok» : calibrated «94누8969-1» = lawful := by decide
theorem «94누11712-1_fail» : calibrated «94누11712-1» ≠ lawful := by decide
theorem «97누14927-1_ok» : calibrated «97누14927-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «82누546-1_literal» : literal «82누546-1» = lawful := by decide
theorem «83누712-1_literal_fails» : literal «83누712-1» ≠ unlawful := by decide
theorem «84누414-1_literal_fails» : literal «84누414-1» ≠ lawful := by decide
theorem «84누629-1_literal» : literal «84누629-1» = unlawful := by decide
theorem «86누216-1_literal» : literal «86누216-1» = unlawful := by decide
theorem «86누493-1_literal_fails» : literal «86누493-1» ≠ unlawful := by decide
theorem «86누622-1_literal_fails» : literal «86누622-1» ≠ lawful := by decide
theorem «86누489-1_literal_fails» : literal «86누489-1» ≠ unlawful := by decide
theorem «86누876-1_literal» : literal «86누876-1» = lawful := by decide
theorem «86누915-1_literal» : literal «86누915-1» = unlawful := by decide
theorem «88누5754-1_literal» : literal «88누5754-1» = unlawful := by decide
theorem «88누11339-1_literal» : literal «88누11339-1» = lawful := by decide
theorem «89누2646-1_literal_fails» : literal «89누2646-1» ≠ undetermined := by decide
theorem «89누6952-1_literal» : literal «89누6952-1» = unlawful := by decide
theorem «90누1311-1_literal» : literal «90누1311-1» = lawful := by decide
theorem «90누1311-2_literal» : literal «90누1311-2» = unlawful := by decide
theorem «90누6958-1_literal» : literal «90누6958-1» = lawful := by decide
theorem «90누7388-1_literal_fails» : literal «90누7388-1» ≠ lawful := by decide
theorem «90누10209-1_literal_fails» : literal «90누10209-1» ≠ lawful := by decide
theorem «90누9155-2_literal» : literal «90누9155-2» = lawful := by decide
theorem «90누8442-1_literal» : literal «90누8442-1» = unlawful := by decide
theorem «92누5225-1_literal» : literal «92누5225-1» = unlawful := by decide
theorem «93누1053-1_literal» : literal «93누1053-1» = lawful := by decide
theorem «94누8969-1_literal» : literal «94누8969-1» = lawful := by decide
theorem «94누11712-1_literal_fails» : literal «94누11712-1» ≠ lawful := by decide
theorem «97누14927-1_literal» : literal «97누14927-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("82누546-1", «82누546-1», lawful),
  ("83누712-1", «83누712-1», unlawful),
  ("84누414-1", «84누414-1», lawful),
  ("84누629-1", «84누629-1», unlawful),
  ("86누216-1", «86누216-1», unlawful),
  ("86누493-1", «86누493-1», unlawful),
  ("86누622-1", «86누622-1», lawful),
  ("86누489-1", «86누489-1», unlawful),
  ("86누876-1", «86누876-1», lawful),
  ("86누915-1", «86누915-1», unlawful),
  ("88누5754-1", «88누5754-1», unlawful),
  ("88누11339-1", «88누11339-1», lawful),
  ("89누2646-1", «89누2646-1», undetermined),
  ("89누6952-1", «89누6952-1», unlawful),
  ("90누1311-1", «90누1311-1», lawful),
  ("90누1311-2", «90누1311-2», unlawful),
  ("90누6958-1", «90누6958-1», lawful),
  ("90누7388-1", «90누7388-1», lawful),
  ("90누10209-1", «90누10209-1», lawful),
  ("90누9155-2", «90누9155-2», lawful),
  ("90누8442-1", «90누8442-1», unlawful),
  ("92누5225-1", «92누5225-1», unlawful),
  ("93누1053-1", «93누1053-1», lawful),
  ("94누8969-1", «94누8969-1», lawful),
  ("94누11712-1", «94누11712-1», lawful),
  ("97누14927-1", «97누14927-1», lawful)
]

end VJK.VAT.Taxpayer.Holdout
