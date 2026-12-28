import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2025-08-14 선고 2025두33478 (도시계획시설사업실시계획인가취소)

원문: precedent-kr `일반행정/대법원/대법원_2025-08-14_2025두33478.md` (sha256 `60a0a8b93a98bc60…`).
문장 대장: `docs/plan48/ledger/2025두33478.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2025Du33478

namespace I1

/-!
## 쟁점 2025두33478-1 — 보정용

법원의 결론: 시설결정의 흠을 실시계획 인가의 위법 사유로 삼을 수 없다
[s28] 원문: "독립적인 후행처분인 이 사건 처분에 승계되지 않을 뿐 아니라"

**미증명** (rule_gap): 순환: 시설결정의 흠이 실시계획 인가에 승계되는지를 다툰 사건이고, 시설결정이 당연무효가 아니라는 법원의 판단(assessments)을 받으면 바로 결론이 된다. 무효 여부를 가르는 사실이 없어 그 판단을 풀지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사업에 관한 실시계획을 인가" -/
  f1 : w.planApproved = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "중대·명백한 하자가 존재한다고 볼 만한 자료도 찾을 수 없다" -/
  a1 : ¬ w.decisionVoid

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    planApproved := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2025Du33478
