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

이 판결이 스스로 세운 법리로 증명함: road_kind_first
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "도시계획법(1991. 12. 14. 법률 제4427호로 개정되기 전의 것 이하 "법"이라 한다)" -/
  f1 : w.law = some .old
  /-- [s13] 원문: "도시계획법(1991. 12. 14. 법률 제4427호로 개정되기 전의 것 이하 "법"이라 한다)" -/
  f2 : w.lawBefore = some 4427
  /-- [s13] 원문: "이 사건 도시계획으로 결정된 도로는 폭 8m, 연장 432m" -/
  f3 : w.facility = some .road
  /-- [s19] 원문: "사전에 도시계획변경결정을 하지 아니한 채 도로의 폭과 연장만을 결정하여 둔 구법상의 도시계획결정에 기하여" -/
  f4 : w.roadKindDecided = some false
  /-- [s19] 원문: "보행자전용도로를 설치하는 도시계획사업 실시계획을 인가한 것" -/
  f5 : w.planApproved = some true

theorem holding (w : World) (hf : Findings w) : PlanUnlawful w := by
  exact Or.inr (Or.inl (Or.inr (Or.inl ⟨hf.f1, ⟨4427, hf.f2, by decide⟩, hf.f3, hf.f4⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    lawBefore := some 4427
    facility := some .road
    roadKindDecided := some false
    planApproved := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C93Nu9927
