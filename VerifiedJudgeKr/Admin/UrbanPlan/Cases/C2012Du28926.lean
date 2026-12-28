import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2015-07-23 선고 2012두28926 (토지수용보상금증액)

원문: precedent-kr `일반행정/대법원/대법원_2015-07-23_2012두28926.md` (sha256 `a8c06e05c1184399…`).
문장 대장: `docs/plan48/ledger/2012두28926.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2012Du28926

namespace I1

/-!
## 쟁점 2012두28926-1 — 검증용(사후 검증)

법원의 결론: 허가를 받아야 하는 행위가 아니다
[s13] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): 이 토지가 2003. 1. 1. 당시 옛 도시계획구역 밖이었다는 구절이 없다(부칙 제18조 제1항의 요건). 농업진흥지역 안이라는 인정(s12)에서 미루어 짐작하지 않았다. 시행 전에 농지전용허가를 받은 사실만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 토지의 형질을 변경한 사실" -/
  f1 : w.act = some .landform
  /-- [s12] 원문: "2002. 12. 31. 양주군수로부터 농업진흥지역 안에 있는 이 사건 토지에 관하여 구 농지법(2002. 12. 18. 법률 제6793호로 개정되어 2003. 1. 1. 시행되기 전의 것) 제36조에 의한 농지전용허가를 받은 사실" -/
  f2 : w.licensedBy2003 = some true
  /-- [s12] 원문: "국토계획법 시행일(2003. 1. 1.) 후인 2003. 3. 19." -/
  f3 : w.law = some .land

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .landform
    licensedBy2003 := some true
    law := some .land }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2012Du28926
