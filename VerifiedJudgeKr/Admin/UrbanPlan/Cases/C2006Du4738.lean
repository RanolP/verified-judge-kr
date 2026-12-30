import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2007-12-28 선고 2006두4738 (매수거부처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2007-12-28_2006두4738.md` (sha256 `fa2b5703bdf2facf…`).
문장 대장: `docs/plan48/ledger/2006두4738.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2006Du4738

namespace I1

/-!
## 쟁점 2006두4738-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "이러한 원심 판단에는 이 사건 단서규정의 적용범위에 관한 법리를 오해하여 심리를 다하지 않은 위법이 있다"

**미증명** (court_undetermined): 대법원은 정비구역 안의 토지 등 소유자라는 사정만으로 설치의무자가 되지는 않는다고 하고, 정비사업시행자가 구체적으로 확정됐는지 원심이 따져 보지 않았다며 심리미진으로 파기환송했다. 확정된 의무자가 있는지는 결론이 나지 않았다. 10년 미시행은 원고가 청구 이유로 든 것으로만 적혀 있어 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 토지는 국토계획법상 도시계획시설인 공원의 부지이기도 하지만" -/
  f1 : w.law = some .land
  /-- [s10] 원문: "서울특별시장으로부터 권한을 위임받은 피고에게 매수청구한" -/
  f2 : w.toMayor = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    toMayor := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2006Du4738
