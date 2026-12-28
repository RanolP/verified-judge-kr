import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2014-10-27 선고 2012두11959 (사업시행자의지정취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-10-27_2012두11959.md` (sha256 `46ef5fb3a3289363…`).
문장 대장: `docs/plan48/ledger/2012두11959.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2012Du11959

namespace I1

/-!
## 쟁점 2012두11959-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s24] 원문: "필요한 심리를 다하지 아니함으로써 판결 결과에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 지정 처분에 위법·부당한 흠이 있는지를 원심이 심리했어야 한다고만 하고 파기환송했다(s23·s24). 지정 신청서 첨부서류(시행령 제96조 제5항)와 직권취소의 이익 비교는 규칙에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "국토계획법’이라 한다) 제86조에 따라 원고를" -/
  f1 : w.law = some .land
  /-- [s8] 원문: "사업시행자로 지정하는 내용의 이 사건 사업시행자 지정처분을 한 사실" -/
  f2 : w.designated = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    designated := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2012Du11959
