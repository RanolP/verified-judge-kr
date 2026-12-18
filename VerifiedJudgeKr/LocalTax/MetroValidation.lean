import VerifiedJudgeKr.LocalTax.Metro

/-!
# 대도시 법인 중과 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/metro13/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.Metro.Validation

open Verdict

/-- 2012두13511-1 (선고 20150326). 원고는 2011. 1. 18. 대도시인 성남시에서 설립되고 2011. 3. 31. 대도시인 서울 강동구 부동산을 경매로 취득했다. 설립 이후 5년 이내 취득은 용도를 불문하고 중과대상이므로 본점 등 용도로 직접 사용할 목적이 아니라는 주장과 입법목적 불부합 주장을 배척한 원심을 지지했다. -/
def «2012두13511-1» : Facts := { date := 20110331, tax := some .acquisition, trigger := some .establishment, inMetro := some true, recognized := some true, within5y := some true }

/-- 2019두39918-1 (선고 20190910). 원고는 2012. 10. 24. 서울 송파구를 본점으로 설립되어 2013. 4. 10. 수원시 권선구 토지를 취득했다. 원고의 도·소매업은 유통산업이고, 제3자에게 임대한 매장 부분도 유통산업에 제공되는 매장이므로 대규모점포 해당 여부·개설등록 여부와 상관없이 직접 사용으로 보아 중과에서 제외되어야 한다. 대규모점포 등이 아니어서 임대가 허용되는 매장이 아 -/
def «2019두39918-1» : Facts := { date := 20130410, tax := some .acquisition, trigger := some .establishment, inMetro := some true, recognized := some true, within5y := some true, excludedIndustry := some true, directUse := some true }

/-- 2019두39918-2 (선고 20190910). 2013. 12. 30. 신축 취득한 건물 중 212.3㎡를 2014. 2. 6.부터 2015. 10. 9.까지 판매점·미용원·음식점 등으로 임대했으나, 그 부분도 유통산업에 제공되는 매장으로서 직접 사용으로 간주되어 중과 제외된다. 원심의 중과 적법 판단을 파기환송했다. -/
def «2019두39918-2» : Facts := { date := 20131230, tax := some .acquisition, trigger := some .establishment, inMetro := some true, recognized := some true, within5y := some true, excludedIndustry := some true, directUse := some true }

theorem «2012두13511-1_ok» : calibrated «2012두13511-1» = heavy := by decide
theorem «2019두39918-1_ok» : calibrated «2019두39918-1» = notHeavy := by decide
theorem «2019두39918-2_ok» : calibrated «2019두39918-2» = notHeavy := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2012두13511-1_literal» : literal «2012두13511-1» = heavy := by decide
theorem «2019두39918-1_literal» : literal «2019두39918-1» = notHeavy := by decide
theorem «2019두39918-2_literal» : literal «2019두39918-2» = notHeavy := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2012두13511-1", «2012두13511-1», heavy),
  ("2019두39918-1", «2019두39918-1», notHeavy),
  ("2019두39918-2", «2019두39918-2», notHeavy)
]

end VJK.LocalTax.Metro.Validation
