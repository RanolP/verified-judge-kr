import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2017-07-18 선고 2016두49938 (군계획시설사업분할실시계획인가처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2017-07-18_2016두49938.md` (sha256 `5651c39d201cc515…`).
문장 대장: `docs/plan48/ledger/2016두49938.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2016Du49938

namespace I1

/-!
## 쟁점 2016두49938-1 — 검증용(사후 검증)

법원의 결론: 시설결정의 흠을 실시계획 인가의 위법 사유로 삼을 수 없다
[s24] 원문: "후행처분인 이 사건 처분에 승계된다고 볼 수 없다"

**미증명** (rule_gap): 순환: 시설결정의 흠이 실시계획 인가에 승계되는지를 다툰 사건이고, 시설결정이 당연무효가 아니라는 법원의 판단(assessments)을 받으면 바로 결론이 된다. 무효 여부를 가르는 사실이 없어 그 판단을 풀지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "분할 실시계획을 인가" -/
  f1 : w.planApproved = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "설령 그러한 하자가 인정된다고 하더라도 당연무효에 해당한다고 볼 수 없으므로" -/
  a1 : ¬ w.decisionVoid

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    planApproved := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016두49938-2 — 검증용(사후 검증)

법원의 결론: 실시계획 인가가 위법하지 않다
[s32] 원문: "이 사건 처분에 관한 원심의 이러한 판단은 정당하다"

**미증명** (rule_gap): 실시계획 인가 단계에서 심사할 범위(이익형량을 다시 하지 않는다)는 규칙에 없다. 시행자 지정의 흠이 없다는 판단 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "분할 실시계획을 인가" -/
  f1 : w.planApproved = some true
  /-- [s22] 원문: "2012. 12. 26." -/
  f2 : w.planOn = some 20121226
  /-- [s22] 원문: "사업시행자로 광주광역시 교육청을 지정하고" -/
  f3 : w.designated = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "설령 그러한 하자가 인정된다고 하더라도 당연무효에 해당한다고 볼 수 없으므로" -/
  a1 : ¬ w.decisionVoid

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    planApproved := some true
    planOn := some 20121226
    designated := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.UrbanPlan.Cases.C2016Du49938
