import VerifiedJudgeKr.PIT.Estimate

/-!
# 추계과세 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/pit80/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Estimate.Validation

open Verdict

/-- 2024두49469-1 (선고 20241212). 원심은 시술 횟수에 시술단가표 금액을 적용한 부분이 추계조사방법에 해당하는데, 피고가 실지조사와 추계조사를 혼합하여 수입금액 누락액을 산정하면서 같은 항목을 중복하여 과다 산정하였고 단가표로 확인되지 않는 시술에 임의의 가격을 적용한 경우가 다수여서 합리적이고 타당하다고 보기 어렵다고 판단하였다. 대법원은 추계방법의 합리성·타당성의 증명책임이 과세관청에 있 -/
def «2024두49469-1» : Facts := { tax := some .corporate, byEstimate := some true, mixed := some true, reasonable := some false }

/-- 2024두42963-1 (선고 20260226). 원고들은 오피스텔 분양분을 ‘주거용 건물 개발 및 공급업’(451102) 경비율로 추계신고하였고 피고는 ‘비주거용 건물 개발 및 공급업’(703023) 경비율을 적용하여 증액경정하였다. 원심은 이 사건 오피스텔이 ‘주거용 건물’이므로 피고가 업종별 경비율을 잘못 적용하여 사업소득을 추계한 처분은 위법하다고 판단하였고, 대법원은 이를 정당하다고 하였다. 적용 -/
def «2024두42963-1» : Facts := { date := some 20151231, tax := some .income, byEstimate := some true, perStatute := some false }

/-- 2025두34945-1 (선고 20260226). 원고는 신축분양 수입금액에 ‘주거용 건물 개발 및 공급업’(451102) 기준경비율을 적용한 추계소득으로 신고하였고, 피고는 오피스텔·소매점 부분을 ‘비주거용 건물신축판매’(703021)로 보아 그 기준경비율로 추계소득금액을 재산정하여 경정하였다. 원심은 오피스텔이 ‘주거용 건물’에 해당하므로 다른 업종 경비율을 적용하여 추계한 처분은 세액을 과다 산출하여 -/
def «2025두34945-1» : Facts := { date := some 20171231, tax := some .income, byEstimate := some true, perStatute := some false, method := some .baseExpenseRate }

theorem «2024두49469-1_ok» : calibrated «2024두49469-1» = unlawful := by decide
theorem «2024두42963-1_ok» : calibrated «2024두42963-1» = unlawful := by decide
theorem «2025두34945-1_ok» : calibrated «2025두34945-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2024두49469-1_literal_fails» : literal «2024두49469-1» ≠ unlawful := by decide
theorem «2024두42963-1_literal» : literal «2024두42963-1» = unlawful := by decide
theorem «2025두34945-1_literal» : literal «2025두34945-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2024두49469-1", «2024두49469-1», unlawful),
  ("2024두42963-1", «2024두42963-1», unlawful),
  ("2025두34945-1", «2025두34945-1», unlawful)
]

end VJK.PIT.Estimate.Validation
