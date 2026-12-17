import VerifiedJudgeKr.PIT.IncomeClass

/-!
# 소득 구분 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/pit20/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.IncomeClass.Holdout

open Verdict

/-- 80누496-2 (선고 19831213). [법원 구분 employment] 운영위원은 비상근 임원으로 일반급료 없이 회의 출석일수와 무관하게 매월 일정액을 수당·거마비로 받았고, 퇴직금·퇴직공로금도 재직 중 근로와 대가성 없이 지급받았으므로 그 실질은 모두 상여금 성질의 급여라는 원심(손금 부인)을 지지. 퇴직금 명목 지급액도 퇴직소득이 아닌 상여 성질 급여로 본 것. 참조조문은 소득세법 제21조 -/
def «80누496-2» : Facts := { date := 19831213, assessed := .employment }

/-- 83누230-2 (선고 19851126). [법원 구분 employment] 피고는 초과지급액을 소득세법 제21조 제1항 제1호 (라)의 퇴직으로 인하여 받는 소득으로서 퇴직소득에 속하지 아니하는 갑종근로소득으로 보아 퇴직급여충당금 손금추인을 일부 부인. 대법원은 이 금액이 퇴직소득이 아닌 갑종근로소득이어서 퇴직급여충당금 부인액의 손금추인 사유가 될 수 없다는 점은 수긍(판결요지). -/
def «83누230-2» : Facts := { date := 19790131, assessed := .employment, statutory := some true }

/-- 85누700-1 (선고 19860211). [법원 구분 None] 원고는 1980·1981년 매수한 토지 지분 2건을 1982. 3. 서울특별시에 협의수용당함. 피고는 부동산매매업 사업소득으로 과세. 원심은 두 차례 수용만으로는 부동산매매업을 영위한 것으로 볼 수 없다고 판단했고, 대법원은 이를 정당하다며 피고 상고 기각. 올바른 소득구분(양도소득 등)은 판결문에 명시되지 않음. -/
def «85누700-1» : Facts := { date := 19821231, assessed := .business, continuous := some false }

/-- 88누8753-2 (선고 19890328). [법원 구분 None] 원고는 1977. 5.경 임대 목적으로 건물 6동을 신축하여 6년여 방실별로 임대하다가 1983. 6. 매도했을 뿐 매매업 사업자등록이나 영업을 한 일이 없으므로 주택신축판매업을 영위했다고 볼 수 없다는 원심을 지지하여 피고 상고 기각. 올바른 소득구분은 판결문에 명시되지 않음. -/
def «88누8753-2» : Facts := { date := 19831231, assessed := .business, continuous := some false }

/-- 89누1520-1 (선고 19891114). [법원 구분 business] 당사자 쌍방이 이자소득으로 인정했으나 원심은 직권으로 사업소득이라고 인정했고 대법원은 이를 수긍. 사업소득은 손익통산, 사업장별 수입금액 신고의무·조사결정제도, 필요경비 인정 등에서 이자소득과 달라 과세표준이 다르므로, 이자소득 과세처분은 전부 취소해야 하고 법원이 사업소득 세액을 결정해 초과부분만 취소할 수 없다며 피고 상고 -/
def «89누1520-1» : Facts := { date := 19891114, assessed := .interest }

/-- 90누5481-1 (선고 19900925). [법원 구분 business] 원고가 성남시 태평동에서만 6회에 걸쳐 자기 토지 위에 건물을 신축하거나 매수하여 매도해 왔으므로 이 사건 부동산 양도는 부가가치세법 및 소득세법상 부동산매매업에 해당한다는 원심을 지지하고, 입증책임 전도 주장도 배척하여 원고 상고 기각. -/
def «90누5481-1» : Facts := { date := 19900925, assessed := .business, continuous := some true }

/-- 90누6682-1 (선고 19910226). [법원 구분 business] 원심은 1977~1987년 70여 필 매수, 1985년 10필·1987년 22필 매도(대부분 보유기간 1년 내외), 매매수입이 임대소득보다 훨씬 큰 점, 보유 토지 경작은 처분 대비 부차적 사용수익이고 매수자금이 매매 반복으로 마련된 점 등을 들어 전매차익 목적의 계속·반복된 사업활동으로서 단순한 양도소득이 아닌 사업소득이라고 -/
def «90누6682-1» : Facts := { date := 19910226, assessed := .business, continuous := some true }

/-- 90누9773-1 (선고 19910614). [법원 구분 business] 피고는 원고 은행이 금융기관에 지급한 양도성예금증서 이자를 이자소득으로 보아 지급조서 미제출가산세 부과. 대법원은 소득세법 제17조 제1항 제3호, 제20조 제1항 제8호, 시행령 제36조 제1호·제39조에 따라 금융업 영위 내국법인의 소득이면 사업소득이므로 지급조서 제출의무가 없고, 시행령이 이를 원천징수 대상으로 규정했다고 -/
def «90누9773-1» : Facts := { date := 19910614, assessed := .interest, statutory := some true }

/-- 91누384-1 (선고 19911224). [법원 구분 business] 원고 은행이 1987·1988 사업연도에 금융기관들에 지급한 양도성정기예금증서 이자에 대해 피고는 원천징수불이행가산세(이자소득세)와 지급조서미제출가산세 부과. 전원합의체는 법인세법이 소득세법을 인용해 소득을 구분할 때 개념은 소득세법에 따르고, 금융업 영위 내국법인의 금융업 소득은 이자소득이 아닌 사업소득이므로 원천징수·지급조 -/
def «91누384-1» : Facts := { date := 19911224, assessed := .interest, statutory := some true }

/-- 92누6631-1 (선고 19920901). [법원 구분 business] 원고는 1988. 6. 27.~1989. 2. 16. 20여 명의 중개인에게 소개료 합계 97,661,990원 지급. 피고는 이를 중개인들의 기타소득으로 보아 원고에게 원천징수분 소득세 부과. 원심은 중개인들이 사무실을 두고 계속적으로 부동산중개업을 영위(일부 사업자등록)하므로 소개료는 사업소득이고, 사업소득세 납부 여부와 무 -/
def «92누6631-1» : Facts := { date := 19920901, assessed := .otherIncome, continuous := some true }

/-- 92누14380-1 (선고 19930527). [법원 구분 business] 피고는 8억 원을 1988년 귀속 사업소득 총수입금액에 합산. 대법원은 필름이 출판업에 제공되는 것이고 복제 판매가 책자 대량 공급과 실질적으로 같으므로 출판업무 관련 수입금액으로 사업소득이며, 원고가 계속 출판할 수 있고 상대방도 자기 이름으로 출판·수정할 수 있어 저작권 일부 양도나 출판권 설정이 아니라는 원심을 지지하여  -/
def «92누14380-1» : Facts := { date := 19881231, assessed := .business }

/-- 94누4523-1 (선고 19941028). [법원 구분 business] 원고는 양도소득세를 자진신고했으나 피고는 부동산매매업 사업소득으로 종합소득세 부과. 원심은 보유기간이 짧게는 1년 2개월·대부분 2년 남짓, 양도대금 총액 1,474,411,600원 등 거래 태양·횟수·규모에 비추어 수익 목적의 계속·반복적 사업활동이라고 판단했고 대법원은 이를 지지. -/
def «94누4523-1» : Facts := { date := 19941028, assessed := .business, continuous := some true }

/-- 94누11170-1 (선고 19950303). [법원 구분 business] 원고는 1988~1990년 2회 토지 취득 후 건물 2동을 신축해 3~5개월 남짓 보유 후 총 10억 5,000만 원에 판매했고 1983~1990년 20여 차례 부동산 취득·양도. 원심이 계속성·반복성을 인정해 사업소득으로 본 것은 옳다고 봄. 부가가치세법 시행규칙 제1조의 판매횟수는 예시에 불과하다고 함. -/
def «94누11170-1» : Facts := { date := 19950303, assessed := .business, continuous := some true }

/-- 94누14025-1 (선고 19951107). [법원 구분 business] 원고는 1987. 12. 21. 취득한 토지를 1991. 5. 30. 협의수용으로 취득가액의 8.8배에 양도(양도차익 3,157,545,500원). 1969~1991년 62건 취득, 1980~1992년 135건 양도(수용·협의취득 17건 포함) 등 대규모 거래를 계속·반복했으므로 전매이익 목적으로 취득해 부동산매매업의 일환으로 -/
def «94누14025-1» : Facts := { date := 19911231, assessed := .business, continuous := some true }

/-- 96누16315-1 (선고 19970905). [법원 구분 other_income] 수탁보증인의 구상권은 위임에 근거한 계약상 권리이므로 그 지연손해금은 구 소득세법 제25조 제1항 제9호·시행령 제49조 제3항의 위약금·배상금(기타소득)에 해당한다는 원심을 지지하여 원고 상고 기각. -/
def «96누16315-1» : Facts := { date := 19970905, assessed := .otherIncome, listedOther := some true }

/-- 96누16315-2 (선고 19970905). [법원 구분 None] 법정이자는 이자의 일종으로 채무불이행 손해배상과 성격이 달라 위약금·배상금이 아니라는 원심을 지지. 피고가 상고심에서 새로 주장한 '비영업대금의 이익'(이자소득)도 법정이자가 대여금으로 인한 것이 아니어서 해당하지 않는다고 하여 피고 상고 기각. 법정이자의 올바른 소득구분은 적극적으로 판단하지 않음. -/
def «96누16315-2» : Facts := { date := 19970905, assessed := .otherIncome, listedOther := some false }

/-- 96누19024-1 (선고 19971226). [법원 구분 None] 구법상 자유직업소득은 사업소득(구 소득세법 제20조 제1항 제10호)이며, 피고 처분은 외판원 소득이 자유직업소득(원천징수 대상)임을 전제로 한 것으로 보임(판결문은 처분 내용을 직접 적지 않음). 원심은 외판원들이 출고가격에 공급받아 독자적으로 가격을 정해 자기 계산과 책임으로 판매하는 부가가치세법상 독립 사업자이고 표준소득율표상  -/
def «96누19024-1» : Facts := { date := 19971226, assessed := .business }

/-- 97누19151-1 (선고 19990525). [법원 구분 employment] 원고 법인은 1992 사업연도 매출 29,883,675원(매입 21,340,909원)을 누락했고 누락 매출 전액이 대표이사에게 지급됨. 원심은 매입액 상당은 대응경비로 지출되어 대표이사 소득으로 볼 수 없다며 갑종근로소득세 징수처분을 유지할 수 없다고 판단. 대법원은 특별한 사정(법인이 입증)이 없는 한 대응경비 포함 매출 -/
def «97누19151-1» : Facts := { date := 19921231, assessed := .employment, employmentRel := some true }

/-- 97누17674-1 (선고 19990921). [법원 구분 business] 피고는 이 부분에 양도소득세 354,735,720원·방위세 부과. 원심은 양도소득세 대상이라고 판단. 대법원은 원고가 1978년부터 상가건물 신축분양사업을 하며 1987~1991년 점포를 계속 분양하고 위 토지들을 취득해 거액에 양도한 점 등 보유 부동산 전반의 사정에 비추어 부동산매매업에 해당하여 종합소득세 대상이라며 이 부 -/
def «97누17674-1» : Facts := { date := 19881231, assessed := .capitalGain, continuous := some true }

theorem «80누496-2_ok» : calibrated «80누496-2» = lawful := by decide
theorem «83누230-2_ok» : calibrated «83누230-2» = lawful := by decide
theorem «85누700-1_ok» : calibrated «85누700-1» = unlawful := by decide
theorem «88누8753-2_ok» : calibrated «88누8753-2» = unlawful := by decide
theorem «89누1520-1_fail» : calibrated «89누1520-1» ≠ unlawful := by decide
theorem «90누5481-1_ok» : calibrated «90누5481-1» = lawful := by decide
theorem «90누6682-1_ok» : calibrated «90누6682-1» = lawful := by decide
theorem «90누9773-1_fail» : calibrated «90누9773-1» ≠ unlawful := by decide
theorem «91누384-1_fail» : calibrated «91누384-1» ≠ unlawful := by decide
theorem «92누6631-1_ok» : calibrated «92누6631-1» = unlawful := by decide
theorem «92누14380-1_ok» : calibrated «92누14380-1» = lawful := by decide
theorem «94누4523-1_ok» : calibrated «94누4523-1» = lawful := by decide
theorem «94누11170-1_ok» : calibrated «94누11170-1» = lawful := by decide
theorem «94누14025-1_ok» : calibrated «94누14025-1» = lawful := by decide
theorem «96누16315-1_ok» : calibrated «96누16315-1» = lawful := by decide
theorem «96누16315-2_ok» : calibrated «96누16315-2» = unlawful := by decide
theorem «96누19024-1_fail» : calibrated «96누19024-1» ≠ unlawful := by decide
theorem «97누19151-1_ok» : calibrated «97누19151-1» = lawful := by decide
theorem «97누17674-1_ok» : calibrated «97누17674-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «80누496-2_literal» : literal «80누496-2» = lawful := by decide
theorem «83누230-2_literal» : literal «83누230-2» = lawful := by decide
theorem «85누700-1_literal» : literal «85누700-1» = unlawful := by decide
theorem «88누8753-2_literal» : literal «88누8753-2» = unlawful := by decide
theorem «89누1520-1_literal_fails» : literal «89누1520-1» ≠ unlawful := by decide
theorem «90누5481-1_literal» : literal «90누5481-1» = lawful := by decide
theorem «90누6682-1_literal» : literal «90누6682-1» = lawful := by decide
theorem «90누9773-1_literal_fails» : literal «90누9773-1» ≠ unlawful := by decide
theorem «91누384-1_literal_fails» : literal «91누384-1» ≠ unlawful := by decide
theorem «92누6631-1_literal» : literal «92누6631-1» = unlawful := by decide
theorem «92누14380-1_literal» : literal «92누14380-1» = lawful := by decide
theorem «94누4523-1_literal» : literal «94누4523-1» = lawful := by decide
theorem «94누11170-1_literal» : literal «94누11170-1» = lawful := by decide
theorem «94누14025-1_literal» : literal «94누14025-1» = lawful := by decide
theorem «96누16315-1_literal» : literal «96누16315-1» = lawful := by decide
theorem «96누16315-2_literal» : literal «96누16315-2» = unlawful := by decide
theorem «96누19024-1_literal_fails» : literal «96누19024-1» ≠ unlawful := by decide
theorem «97누19151-1_literal» : literal «97누19151-1» = lawful := by decide
theorem «97누17674-1_literal» : literal «97누17674-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("80누496-2", «80누496-2», lawful),
  ("83누230-2", «83누230-2», lawful),
  ("85누700-1", «85누700-1», unlawful),
  ("88누8753-2", «88누8753-2», unlawful),
  ("89누1520-1", «89누1520-1», unlawful),
  ("90누5481-1", «90누5481-1», lawful),
  ("90누6682-1", «90누6682-1», lawful),
  ("90누9773-1", «90누9773-1», unlawful),
  ("91누384-1", «91누384-1», unlawful),
  ("92누6631-1", «92누6631-1», unlawful),
  ("92누14380-1", «92누14380-1», lawful),
  ("94누4523-1", «94누4523-1», lawful),
  ("94누11170-1", «94누11170-1», lawful),
  ("94누14025-1", «94누14025-1», lawful),
  ("96누16315-1", «96누16315-1», lawful),
  ("96누16315-2", «96누16315-2», unlawful),
  ("96누19024-1", «96누19024-1», unlawful),
  ("97누19151-1", «97누19151-1», lawful),
  ("97누17674-1", «97누17674-1», unlawful)
]

end VJK.PIT.IncomeClass.Holdout
