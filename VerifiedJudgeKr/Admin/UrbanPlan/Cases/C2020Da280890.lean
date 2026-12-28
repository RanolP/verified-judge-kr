import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2021-04-29 선고 2020다280890 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2021-04-29_2020다280890.md` (sha256 `c06e83cb089d94e2…`).
문장 대장: `docs/plan48/ledger/2020다280890.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2020Da280890

namespace I1

/-!
## 쟁점 2020다280890-1 — 검증용(사후 검증)

법원의 결론: 도시계획시설사업의 시행자가 아니다
[s40] 원문: "피고를 사업시행자로 지정한 이 사건 인가처분이 무효이므로 이 사건 계약 체결 당시 사업시행자의 지위에 있지 아니하였던 피고"

**미증명** (no_facts): 순환: 지정이 당연무효인지가 다툰 점이라 그 판단을 전제로 받지 않았다. 규칙은 당연무효인 지정을 받은 자를 시행자로 보지 않지만, 무효를 끌어낼 소유·동의 비율이나 흠의 명백성에 관한 사실이 이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "구 국토계획법’이라 한다) 제86조 및 제88조에 따라" -/
  f1 : w.law = some .land
  /-- [s10] 원문: "피고를 사업시행자로 지정하고 실시계획을 인가ㆍ고시하였다" -/
  f2 : w.designated = some true
  /-- [s10] 원문: "피고를 사업시행자로 지정하고 실시계획을 인가ㆍ고시하였다" -/
  f3 : w.planApproved = some true
  /-- [s10] 원문: "피고를 사업시행자로 지정하고 실시계획을 인가ㆍ고시하였다" -/
  f4 : w.planNoticed = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    designated := some true
    planApproved := some true
    planNoticed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2020Da280890
