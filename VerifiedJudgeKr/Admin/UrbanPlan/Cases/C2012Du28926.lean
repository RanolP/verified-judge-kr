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

**미증명** (rule_gap): 법률 제6655호 부칙 제18조 제1항(시행 당시 도시계획구역 외의 지역에서 개발행위를 하고 있는 자에 대한 적용 제외)이 규칙에 없다. 시행 전 2002. 12. 31. 농지전용허가를 받은 사실(s12)을 적을 어휘도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 토지의 형질을 변경한 사실" -/
  f1 : w.act = some .landform

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .landform }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2012Du28926
