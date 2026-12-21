import VerifiedJudgeKr.Admin.TaxAction

/-!
# 조세소송의 대상 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/adm19/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Admin.TaxAction.Validation

open Verdict

/-- 2016두60898-1 (선고 20200227). 직권 판단. 피고가 2015. 5. 18.과 2015. 6. 11. 기한 후 신고 내용대로 내부적으로 결정하였으나 원고에게 통지하지 않았고, 소송상 답변서·준비서면에서 밝힌 것이나 가산세감면 신청 거부 통지는 그 결정의 공식적 통지가 아니므로, 외부적 성립을 인정할 다른 사정이 없는 한 항고소송의 대상이 되는 처분이 존재한다고 보기 어렵다고 하였다. 이를  -/
def «2016두60898-1» : Facts := { date := 20200227, act := some .assessment, actExists := some false, dutyArises := some true }

/-- 2018두57490-1 (선고 20200409). 직권으로 취소된 부분의 무효확인·취소를 구하는 것은 이미 소멸하고 없는 처분에 관하여 과거의 법률관계의 효력을 다투는 것으로 소의 이익이 없어 부적법하다고 하였다. 이 부분 주위적 청구를 인용한 원심을 파기하고 자판하여 소를 각하하였다(판결 전체로는 일부 파기자판·일부 파기환송·나머지 상고기각). -/
def «2018두57490-1» : Facts := { date := 20110322, act := some .assessment, laterDecrease := some true, partCancelled := some true }

/-- 2018두57490-2 (선고 20200409). 직권 판단. 6차 경정은 지체상금 과소계상 2,431,933,071원 증액과 임시투자세액 추가공제 2,163,309,945원 감액이 함께 이루어져 268,623,126원만 증액된 것이어서, 초과 부분은 관념적으로 산출한 세액에 불과하고 실제 부과한 적이 없으며 이미 불복기간이 경과한 세액이므로, 존재하지 아니하는 처분에 관한 것이거나 불가쟁력이 발생한 세액 -/
def «2018두57490-2» : Facts := { date := 20120302, act := some .increase, actExists := some false }

/-- 2018두57490-3 (선고 20200409). 2012. 3. 2.자 부과처분에 대하여는 그 처분에 의하여 증액된 268,623,126원의 한도 내에서 취소를 구할 수 있다고 하고, 이 부분을 '본안판단의 대상'으로 삼아 귀속시기에 관한 심리미진을 이유로 원심을 파기환송하였다. -/
def «2018두57490-3» : Facts := { date := 20120302, act := some .increase, actExists := some true }

/-- 2018두57490-4 (선고 20200409). 이 부분은 존재하지 아니하는 처분에 관한 것일 뿐만 아니라 이미 불가쟁력이 발생하여 확정된 세액의 취소를 구하는 것으로 부적법하다고 본 원심 판단을 정당하다고 하여 원고의 상고이유를 배척하였다. 대법원 자신의 상세한 이유 설시는 없다. -/
def «2018두57490-4» : Facts := { date := 20120302, act := some .increase, actExists := some false }

/-- 2019두50946-1 (선고 20220210). 원고들은 2016. 6. 29. 경정청구를 하였고 피고는 아무런 통지를 하지 않았다(거부 회신일 없음). 원심은 사용료가 원고 라이센싱 지피 명의 계좌로 지급된 이상 원고 코포레이션에는 별도의 경정청구권이 없다는 이유로 그 소를 각하하였으나, 대법원은 소득의 실질귀속자는 구 국세기본법 제45조의2 제1항, 제4항 제3호에 따라 경정을 청구할 수 있다고 하여 -/
def «2019두50946-1» : Facts := { date := 20220210, act := some .refusal, basis := some .statute }

/-- 2019두48905-1 (선고 20221201). 직권 판단. 이 사건 시행규칙은 덤핑물품·공급자·관세율을 정한 조세법령으로서 그것만으로 덤핑방지관세 납부의무가 성립하지 않고, 세관장의 부과처분 등 별도의 집행행위가 있어야 권리의무에 영향을 미치며, 납부할 자는 수입 화주이지 수출자인 원고가 아니어서 원고의 권리의무에 직접적 변동을 초래하지 않으므로 항고소송의 대상이 될 수 없다고 하였다. 본안판단하여 청 -/
def «2019두48905-1» : Facts := { date := 20150819, act := some .other, dutyArises := some false }

/-- 2020두46073-1 (선고 20230629). 피고들의 전산시스템에는 1996. 6. 15.부터 2000. 6. 10.까지 각 부과처분이 있었던 것으로 입력되어 있다(처분이 여럿이어서 event_date는 null). 대법원은 각 처분이 부존재한다고 보기 어렵고 납세고지서 송달에 중대·명백한 하자가 있다고 보기 어렵다고 본 원심 판단을 정당하다고 하고 본안(무효사유)의 판단으로 나아갔다. 처분의 부존재 -/
def «2020두46073-1» : Facts := { date := 20230629, act := some .assessment, actExists := some true }

/-- 2022두65160-1 (선고 20241031). 신고 확정 후 과세관청이 직권으로 일부 항목 증액과 다른 항목 감액을 동시에 하여 전체 세액이 감소한 경정은 납세자에게 불이익하지 않으므로 그 감액경정처분의 취소·무효확인을 구할 소의 이익이 없다는 법리 아래, 이 부분 소가 제소기간 경과 또는 소의 이익이 없어 부적법하다고 본 원심의 결론을 정당하다고 하였다(원심은 제소기간 경과 또는 쟁점 부분만 분리하여 -/
def «2022두65160-1» : Facts := { date := 20241031, act := some .decrease }

/-- 2022두65160-2 (선고 20241031). 이 사건 경정처분은 원고에게 유리한 감액경정결정이어서 다툴 소의 이익이 없고, 증액경정결정에 해당하는 같은 기간의 후속 처분만이 항고소송의 심판대상이 되며 제소기간도 준수하였다고 한 다음, 후속 처분 중 당초 처분 세액을 초과하는 부분은 불이익변경금지원칙에 위배되어 위법하다고 하여 이 부분 소를 각하한 원심을 파기하고 자판하여 취소하였다. 후속 처분일은 판 -/
def «2022두65160-2» : Facts := { date := 20241031, act := some .increase, actExists := some true }

/-- 2022두65160-3 (선고 20241031). 인용 부분을 제외한 나머지 주위적·예비적 청구는 감액경정결정 중 일부 증액된 부분만을 분리하여 다투는 것으로 취소나 무효확인을 구할 소의 이익을 인정할 수 없다고 하여, 이 부분 소를 부적법하다고 본 원심 결론을 지지하였다. -/
def «2022두65160-3» : Facts := { date := 20241031, act := some .decrease }

/-- 2023두46777-1 (선고 20250213). 행정심판청구가 부적법하지 않은데도 각하한 재결은 원처분에 없는 고유한 하자가 있어 취소소송의 대상이 되고, 이는 조세심판원 결정에도 적용된다고 하였다. 이 사건 재결에 고유한 하자가 있다고 볼 여지가 있는데도 재결이 적법하다고 본 원심을 파기환송하였다. 파기환송 판결로서 고유한 하자의 존부는 환송 후 심리에 맡겨졌고, holding은 대법원 법리 방향으로  -/
def «2023두46777-1» : Facts := { date := 20250213, act := some .other }

theorem «2016두60898-1_ok» : calibrated «2016두60898-1» = unlawful := by decide
theorem «2018두57490-1_ok» : calibrated «2018두57490-1» = unlawful := by decide
theorem «2018두57490-2_ok» : calibrated «2018두57490-2» = unlawful := by decide
theorem «2018두57490-3_ok» : calibrated «2018두57490-3» = lawful := by decide
theorem «2018두57490-4_ok» : calibrated «2018두57490-4» = unlawful := by decide
theorem «2019두50946-1_fail» : calibrated «2019두50946-1» ≠ undetermined := by decide
theorem «2019두48905-1_fail» : calibrated «2019두48905-1» ≠ unlawful := by decide
theorem «2020두46073-1_ok» : calibrated «2020두46073-1» = lawful := by decide
theorem «2022두65160-1_ok» : calibrated «2022두65160-1» = unlawful := by decide
theorem «2022두65160-2_ok» : calibrated «2022두65160-2» = lawful := by decide
theorem «2022두65160-3_ok» : calibrated «2022두65160-3» = unlawful := by decide
theorem «2023두46777-1_fail» : calibrated «2023두46777-1» ≠ lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2016두60898-1_literal» : literal «2016두60898-1» = unlawful := by decide
theorem «2018두57490-1_literal_fails» : literal «2018두57490-1» ≠ unlawful := by decide
theorem «2018두57490-2_literal» : literal «2018두57490-2» = unlawful := by decide
theorem «2018두57490-3_literal» : literal «2018두57490-3» = lawful := by decide
theorem «2018두57490-4_literal» : literal «2018두57490-4» = unlawful := by decide
theorem «2019두50946-1_literal_fails» : literal «2019두50946-1» ≠ undetermined := by decide
theorem «2019두48905-1_literal_fails» : literal «2019두48905-1» ≠ unlawful := by decide
theorem «2020두46073-1_literal» : literal «2020두46073-1» = lawful := by decide
theorem «2022두65160-1_literal_fails» : literal «2022두65160-1» ≠ unlawful := by decide
theorem «2022두65160-2_literal» : literal «2022두65160-2» = lawful := by decide
theorem «2022두65160-3_literal_fails» : literal «2022두65160-3» ≠ unlawful := by decide
theorem «2023두46777-1_literal» : literal «2023두46777-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2016두60898-1", «2016두60898-1», unlawful),
  ("2018두57490-1", «2018두57490-1», unlawful),
  ("2018두57490-2", «2018두57490-2», unlawful),
  ("2018두57490-3", «2018두57490-3», lawful),
  ("2018두57490-4", «2018두57490-4», unlawful),
  ("2019두50946-1", «2019두50946-1», undetermined),
  ("2019두48905-1", «2019두48905-1», unlawful),
  ("2020두46073-1", «2020두46073-1», lawful),
  ("2022두65160-1", «2022두65160-1», unlawful),
  ("2022두65160-2", «2022두65160-2», lawful),
  ("2022두65160-3", «2022두65160-3», unlawful),
  ("2023두46777-1", «2023두46777-1», lawful)
]

end VJK.Admin.TaxAction.Validation
