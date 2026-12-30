import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2013-07-12 선고 2012두21796 (도시계획시설사업실시계획인가처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-07-12_2012두21796.md` (sha256 `7f9540c8cef6ffe2…`).
문장 대장: `docs/plan48/ledger/2012두21796.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2012Du21796

namespace I1

/-!
## 쟁점 2012두21796-1 — 검증용(사후 검증)

법원의 결론: 시설결정의 흠을 실시계획 인가의 위법 사유로 삼을 수 없다
[s11] 원문: "이 사건 도시계획시설사업 실시계획 변경인가처분에 어떠한 영향을 미친다고 볼 수 없다"

**미증명** (rule_gap): 주된 근거인 헌법불합치 정의조항의 잠정 적용(s10~s12)이 규칙에 없다. "당연무효가 아닌 이상"은 가정적 판단 안의 근거 없는 평가이고, 이를 전제(assessments)로 쓰면 순환이다: ¬ DefectCarries가 바로 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 취소를 구하는 이 사건 도시계획시설사업 실시계획 변경인가처분" -/
  f1 : w.planApproved = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "위 선행처분이 당연무효가 아닌 이상" -/
  a1 : ¬ w.decisionVoid

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    planApproved := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2012Du21796
