import VerifiedJudgeKr.VAT.ZeroRate

/-!
# 영세율 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/vat21/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.ZeroRate.Holdout

open Verdict

/-- 83누409-1 (선고 19831227). 원심은 대금결제방법 부분이 훈시·예시규정에 불과하므로 주한 외국대사관에 대한 공급사실이 증명되는 이상 외국환은행을 경유하지 않고 대금을 직접 받았어도 영세율이 적용된다고 보았다. 대법원은 수출 이외의 경우에는 실제 외화획득이 이루어진 경우만 보장하여 영세율을 적용하는 것이므로 대금결제방법 요건은 훈시규정이 아니고 위임범위 일탈도 아니라며 원심을 파기환송했다 -/
def «83누409-1» : Facts := { date := 19831227, category := some .fxEarning, foreignRecipient := some true, paidInFx := some false, listed := some true }

/-- 84누148-1 (선고 19840925). 대법원은 내국신용장 개설 전에 그 개설을 전제로 공급하고 그 후 내국신용장이 개설된 재화도 영세율 대상이라는 법리를 선언하고 원고의 재화를 '영세율 해당 재화'로 지칭했다. 다만 결론(처분 적법)은 쟁점 2에서 정해졌다. -/
def «84누148-1» : Facts := { date := 19840925, category := some .exportGoods, leftCountry := some true }

/-- 84누571-1 (선고 19850226). 원심은 국내사업장이 있더라도 그것이 배제된 채 외국법인과 직접계약에 의하여 용역을 공급한 경우 영세율 대상이라고 판단했다. 대법원은 원심이 위 규정을 소비지과세원칙에 합치하는 규정처럼 풀이한 표현은 부적절하나 결론은 정당하고, 세금계산서 교부가능 여부에 관한 원심 판시는 결론을 좌우하지 않는다며 상고를 기각했다. -/
def «84누571-1» : Facts := { date := 19850226, category := some .fxEarning, foreignRecipient := some true, listed := some true }

/-- 83누569-1 (선고 19850312). 대법원은 내국신용장 개설 전 공급분도 영세율 대상이라는 법리를 선언하고 원고 공급분을 '영세율 해당 재화'로 지칭했다. 다만 결론(처분 적법)은 쟁점 2에서 정해졌다. -/
def «83누569-1» : Facts := { date := 19810630, category := some .exportGoods, leftCountry := some true }

/-- 84누648-1 (선고 19850312). 원심은 국내사업장이 배제된 채 외국법인과 직접계약에 의하여 용역을 공급한 경우 영세율 대상이라고 판단했다. 대법원은 표현상 부적절한 부분이 있으나 결론은 정당하다고 하여 피고의 상고를 기각했다(84누571 참조). -/
def «84누648-1» : Facts := { date := 19850312, category := some .fxEarning, foreignRecipient := some true, listed := some true }

/-- 84누529-1 (선고 19850326). 원심은 원고들의 국내 직접거래를 영세율 적용대상으로 보았고, 대법원은 같은 해석에 따른 원심을 정당하다고 하여 피고의 상고를 기각했다. 세금계산서 교부가능 여부에 관한 원심 판시는 결론을 좌우하지 않는다고 하였다. -/
def «84누529-1» : Facts := { date := 19850326, category := some .fxEarning, foreignRecipient := some true, listed := some true }

/-- 85누133-1 (선고 19850611). 원고는 1980~1982년 일본 스미도모 쇼지를 위해 중개알선 용역을 공급하고 외화로 직접 송금받았으며, 스미도모 쇼지는 1967. 1. 25. 서울지점을 설치했다. 원심은 국내사업장이 있는 외국법인에 대한 공급이므로 영세율을 적용할 수 없다고 판단했으나, 대법원은 직접계약에 의해 국내사업장을 거치지 않은 공급이면 영세율이 적용된다는 법리에 비추어 원심이  -/
def «85누133-1» : Facts := { date := 19850611, category := some .fxEarning, foreignRecipient := some true, paidInFx := some true, listed := some true }

/-- 85누248-1 (선고 19850924). 원심은 원고가 국내사업장이 있는 외국법인과의 직접계약에 의하여 국내사업장을 거치지 않고 용역을 공급하고 외국법인으로부터 직접 외화를 획득한 사실을 인정하고 영세율 대상이라고 판단했으며, 대법원은 사실인정과 판단을 모두 지지했다. -/
def «85누248-1» : Facts := { date := 19850924, category := some .fxEarning, foreignRecipient := some true, paidInFx := some true, listed := some true }

/-- 85누140-1 (선고 19851008). 원고들은 1980~1982년 일본 스미도모쇼지·이도츄쇼지를 위해 중개알선 용역을 공급하고 외화로 직접 송금받았으며, 두 회사는 1967년 서울지점을 설치했다. 원심은 국내사업장이 있는 외국법인에 대한 공급이어서 영세율을 적용할 수 없다고 판단했으나, 대법원은 직접계약에 의해 국내사업장을 거치지 않은 공급이면 영세율이 적용된다며 파기환송했다. -/
def «85누140-1» : Facts := { date := 19851008, category := some .fxEarning, foreignRecipient := some true, paidInFx := some true, listed := some true }

/-- 85누369-1 (선고 19851126). 원심은 원고가 국내사업장을 갖고 있는 외국법인 본사와 직접 물품매도확약서 발행 용역을 제공하고 그 대가를 외국환은행을 통해 취득한 사실을 다툼 없는 사실로 확정하고 영세율 대상이라고 판단했으며, 대법원은 이를 지지했다. -/
def «85누369-1» : Facts := { date := 19851126, category := some .fxEarning, foreignRecipient := some true, paidInFx := some true, listed := some true }

/-- 85누539-1 (선고 19860128). 원심은 외국법인이 국내사업장을 가지고 있다는 이유만으로 영세율 적용을 배제한 부과처분을 위법하다고 판단했고, 대법원은 이를 지지했다. 외국법인의 국내사업장 존재 및 원고가 그 국내사업장을 통하여 거래했는지는 피고의 입증책임이라고 하였다. -/
def «85누539-1» : Facts := { date := 19860128, category := some .fxEarning, foreignRecipient := some true, paidInFx := some true, listed := some true }

/-- 85누484-1 (선고 19861111). 원심은 외국법인이 국내사업장을 가지고 있다는 이유만으로 영세율 적용을 배제한 부과처분을 위법하다고 판단했고, 대법원은 이를 지지했다. 국내사업장 존재와 그를 통한 거래 여부는 피고의 입증책임이라고 하였다. -/
def «85누484-1» : Facts := { date := 19861111, category := some .fxEarning, foreignRecipient := some true, paidInFx := some true, listed := some true }

/-- 84누294-3 (선고 19870428). 원심은 내국신용장 개설 전에 그 개설을 전제로 공급하고 그 후 내국신용장이 개설된 재화도 수출하는 재화에 포함된다는 취지에서 위 물품에 영세율을 적용해야 한다고 판단했고, 대법원은 피고의 상고를 기각했다. -/
def «84누294-3» : Facts := { date := 19870428, category := some .exportGoods, leftCountry := some true }

/-- 88누2182-1 (선고 19881220). 세방산업은 무역거래법상 수출업자로 등록된 자로서 다른 종합무역상사에 내국신용장에 의하여 재화를 공급했고, 원고는 세방산업과의 도급계약으로 그 재화를 임가공했다. 대법원은 시행령 제26조 제1항 제2호의 수출업자는 내국물품을 외국으로 직접 반출하는 수출업자에 한정되므로 원고의 임가공용역은 영세율 대상이 아니고, 원고가 세방산업이 내국신용장으로 공급하는 재화임 -/
def «88누2182-1» : Facts := { date := 19881220, category := some .fxEarning, foreignRecipient := some false, listed := some false }

theorem «83누409-1_ok» : calibrated «83누409-1» = notZero := by decide
theorem «84누148-1_ok» : calibrated «84누148-1» = zero := by decide
theorem «84누571-1_ok» : calibrated «84누571-1» = zero := by decide
theorem «83누569-1_ok» : calibrated «83누569-1» = zero := by decide
theorem «84누648-1_ok» : calibrated «84누648-1» = zero := by decide
theorem «84누529-1_ok» : calibrated «84누529-1» = zero := by decide
theorem «85누133-1_ok» : calibrated «85누133-1» = zero := by decide
theorem «85누248-1_ok» : calibrated «85누248-1» = zero := by decide
theorem «85누140-1_ok» : calibrated «85누140-1» = zero := by decide
theorem «85누369-1_ok» : calibrated «85누369-1» = zero := by decide
theorem «85누539-1_ok» : calibrated «85누539-1» = zero := by decide
theorem «85누484-1_ok» : calibrated «85누484-1» = zero := by decide
theorem «84누294-3_ok» : calibrated «84누294-3» = zero := by decide
theorem «88누2182-1_ok» : calibrated «88누2182-1» = notZero := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «83누409-1_literal» : literal «83누409-1» = notZero := by decide
theorem «84누148-1_literal» : literal «84누148-1» = zero := by decide
theorem «84누571-1_literal» : literal «84누571-1» = zero := by decide
theorem «83누569-1_literal» : literal «83누569-1» = zero := by decide
theorem «84누648-1_literal» : literal «84누648-1» = zero := by decide
theorem «84누529-1_literal» : literal «84누529-1» = zero := by decide
theorem «85누133-1_literal» : literal «85누133-1» = zero := by decide
theorem «85누248-1_literal» : literal «85누248-1» = zero := by decide
theorem «85누140-1_literal» : literal «85누140-1» = zero := by decide
theorem «85누369-1_literal» : literal «85누369-1» = zero := by decide
theorem «85누539-1_literal» : literal «85누539-1» = zero := by decide
theorem «85누484-1_literal» : literal «85누484-1» = zero := by decide
theorem «84누294-3_literal» : literal «84누294-3» = zero := by decide
theorem «88누2182-1_literal» : literal «88누2182-1» = notZero := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("83누409-1", «83누409-1», notZero),
  ("84누148-1", «84누148-1», zero),
  ("84누571-1", «84누571-1», zero),
  ("83누569-1", «83누569-1», zero),
  ("84누648-1", «84누648-1», zero),
  ("84누529-1", «84누529-1», zero),
  ("85누133-1", «85누133-1», zero),
  ("85누248-1", «85누248-1», zero),
  ("85누140-1", «85누140-1», zero),
  ("85누369-1", «85누369-1», zero),
  ("85누539-1", «85누539-1», zero),
  ("85누484-1", «85누484-1», zero),
  ("84누294-3", «84누294-3», zero),
  ("88누2182-1", «88누2182-1», notZero)
]

end VJK.VAT.ZeroRate.Holdout
