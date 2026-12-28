import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1995-12-08 선고 93누9927 (도시계획사업실시인가처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1995-12-08_93누9927.md` (sha256 `c9a96a2227766b96…`).
문장 대장: `docs/plan48/ledger/93누9927.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C93Nu9927

namespace I1

/-!
## 쟁점 93누9927-1 — 검증용(사후 검증)

법원의 결론: 실시계획 인가가 위법하다
[s19] 원문: "보행자전용도로를 설치하는 도시계획사업 실시계획을 인가한 것은 위법하다 할 것이므로"

**미증명** (rule_gap): 순환: 다툰 점이 실시계획이 선행 도시계획결정에 맞는지 자체라 ¬ planFits를 받으면 순환이다. 도로의 폭과 연장만 정한 구법 결정으로는 부족하고 도로 종류를 정한 변경결정이 앞서야 한다는 법리(s18)와 그 사실(결정이 도로 종류를 정했는지, 변경결정이 있었는지)을 담는 규칙·필드가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "도시계획법(1991. 12. 14. 법률 제4427호로 개정되기 전의 것 이하 "법"이라 한다)" -/
  f1 : w.law = some .old
  /-- [s19] 원문: "보행자전용도로를 설치하는 도시계획사업 실시계획을 인가한 것" -/
  f2 : w.planApproved = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    planApproved := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C93Nu9927
