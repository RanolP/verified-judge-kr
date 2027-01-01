import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2008-11-13 선고 2007두19317 (도시계획시설사업실시계획인가고시처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2008-11-13_2007두19317.md` (sha256 `8f4b4da95da6e04b…`).
문장 대장: `docs/plan48/ledger/2007두19317.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2007Du19317

namespace I1

/-!
## 쟁점 2007두19317-1 — 검증용(사후 검증)

법원의 결론: 실시계획 인가가 위법하지 않다
[s31] 원문: "이 사건 처분 이전에 환경영향평가가 이루어지지 않았다고 하더라도 이 사건 처분이 위법하다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: eia_by_plan_scale
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "국토계획법 제88조" -/
  f1 : w.law = some .land
  /-- [s27] 원문: "2005. 11. 25." -/
  f2 : w.planOn = some 20051125
  /-- [s30] 원문: "위 실시계획상의 사업규모는 이 사건 제1도로의 신설사업이 833m이고, 이 사건 제2도로의 신설사업이 207m인바" -/
  f3 : w.planRoads = some [833, 207]
  /-- [s29] 원문: "실시계획을 인가함과 동시에" -/
  f4 : w.planApproved = some true
  /-- [s29] 원문: "실시계획을 인가하고 이를 고시하는 이 사건 처분을 한 사실" -/
  f5 : w.planNoticed = some true

theorem holding (w : World) (hf : Findings w) : RoadEiaNotDue w := by
  exact ⟨hf.f1, ⟨20051125, hf.f2, by decide⟩, [833, 207], hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    planOn := some 20051125
    planRoads := some [833, 207]
    planApproved := some true
    planNoticed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2007Du19317
