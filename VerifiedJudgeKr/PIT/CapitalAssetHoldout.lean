import VerifiedJudgeKr.PIT.CapitalAsset

/-!
# 양도소득 과세대상 자산 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/pit94/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.CapitalAsset.Holdout

open Verdict

/-- 97누17674-1 (선고 19990921). 원고가 상가건물 신축분양·점포 분양을 계속하는 등 보유 부동산 전반의 사정에 비추어 의정부 임야와 인천 대지의 양도도 부동산매매업에 해당하여 종합소득세 대상이므로, 이를 양도소득세 대상으로 본 원심은 사업소득과 양도소득 구별 법리를 오해하였다며 양도소득세 부과처분 부분을 파기환송하였다(인천 대지 양도일은 1988.12.24.). -/
def «97누17674-1» : Facts := { date := 19881215, asset := some .landBuilding, business := some true }

theorem «97누17674-1_ok» : calibrated «97누17674-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «97누17674-1_literal» : literal «97누17674-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("97누17674-1", «97누17674-1», unlawful)
]

end VJK.PIT.CapitalAsset.Holdout
