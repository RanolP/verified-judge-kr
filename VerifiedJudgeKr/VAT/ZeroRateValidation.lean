import VerifiedJudgeKr.VAT.ZeroRate

/-!
# 영세율 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/vat21/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.ZeroRate.Validation

open Verdict

/-- 2014두8766-1 (선고 20160114). 원고는 싱가포르 법인 MLPL에 CS은행 홍콩지점으로부터의 CS채권 인수 중개·알선 및 회수 용역을 제공하고 2010. 3. 19. 미화 85만 달러를 받았다. 원심은 용역 대가가 알선·중개 업무를 중시해 결정되었고 대표이사가 홍콩지점을 방문해 협상했으며 회수업무는 기계적·반복적 단순업무라는 점 등에서 용역의 중요하고 본질적 부분이 국외에서 이루어졌다고 보 -/
def «2014두8766-1» : Facts := { date := 20100630, category := some .overseasService, paidInFx := some true, abroad := some true }

/-- 2016두49679-1 (선고 20170112). 원고는 2009년 제1기~2012년 제2기(2010년 제1기 제외)에 특수용담배를 국내 도매업체들에 수출용으로 판매하면서 수출신고필증만 받고 내국신용장·구매확인서를 받지 않았고, 거래업체들은 일부만 중국으로 수출하고 대부분은 국내 유통했다. 원심은 내국신용장·구매확인서에 의하지 않은 국내업체 공급이므로 영세율 대상이 아니고 수출신고필증 교부로도 달리 볼 수 -/
def «2016두49679-1» : Facts := { date := 20170112, category := some .exportGoods, leftCountry := some false, foreignRecipient := some false, documents := some false }

/-- 2023두58701-1 (선고 20240412). 원심은 통신용역을 공급받은 주한미군인 등이 국내에 주소를 두거나 183일 이상 거주를 통상 필요로 하는 직업을 가진 소득세법상 거주자이고 주한미군지위협정 제14조 제2항은 부가가치세에 적용되지 않는다고 보아 (라)목의 영세율 대상이 아니라고 판단했다. 대법원은 이유 설시에 일부 부적절한 부분이 있으나 영세율을 적용할 수 없다는 결론은 정당하다고 하였다. 통 -/
def «2023두58701-1» : Facts := { date := 20240412, category := some .fxEarning, foreignRecipient := some false, listed := some true }

/-- 2026두30500-1 (선고 20260812). 원심은 이 사건 용역이 국외에서 공급하는 용역으로서 부가가치세법 제22조에 따라 영세율이 적용됨에도 일반세율(10%)로 세금계산서를 발급한 것은 시행령 제70조 제1항 제9호의 '세율을 잘못 적용하여 발급한 경우'이므로 수정세금계산서 발급이 적법하다고 판단했고, 대법원은 본세 부분 상고를 기각했다. 원고(공급받는 자)의 매입세액 공제 부인과 수정신고 취소  -/
def «2026두30500-1» : Facts := { date := 20260812, category := some .overseasService, abroad := some true }

theorem «2014두8766-1_ok» : calibrated «2014두8766-1» = zero := by decide
theorem «2016두49679-1_ok» : calibrated «2016두49679-1» = notZero := by decide
theorem «2023두58701-1_ok» : calibrated «2023두58701-1» = notZero := by decide
theorem «2026두30500-1_ok» : calibrated «2026두30500-1» = zero := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014두8766-1_literal» : literal «2014두8766-1» = zero := by decide
theorem «2016두49679-1_literal» : literal «2016두49679-1» = notZero := by decide
theorem «2023두58701-1_literal» : literal «2023두58701-1» = notZero := by decide
theorem «2026두30500-1_literal» : literal «2026두30500-1» = zero := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014두8766-1", «2014두8766-1», zero),
  ("2016두49679-1", «2016두49679-1», notZero),
  ("2023두58701-1", «2023두58701-1», notZero),
  ("2026두30500-1", «2026두30500-1», zero)
]

end VJK.VAT.ZeroRate.Validation
