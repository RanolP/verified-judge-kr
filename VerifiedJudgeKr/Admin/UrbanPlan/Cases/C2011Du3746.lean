import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2015-03-20 선고 2011두3746 (토지수용재결처분취소등)

원문: precedent-kr `일반행정/대법원/대법원_2015-03-20_2011두3746.md` (sha256 `766dd998b905a70c…`).
문장 대장: `docs/plan48/ledger/2011두3746.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2011Du3746

namespace I1

/-!
## 쟁점 2011두3746-1 — 검증용(사후 검증)

법원의 결론: 실시계획 인가가 위법하다
[s12] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (rule_gap): 순환: 실시계획이 시설의 설치기준에 맞는지가 바로 다툰 점이라 ¬ planFits를 전제로 받지 않았다. 유원지의 개념·기준과 시설의 구성을 옮길 어휘와 규칙이 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2011두3746-2 — 검증용(사후 검증)

법원의 결론: 실시계획 인가가 당연무효다
[s20] 원문: "이 사건 인가처분은 그 하자가 중대·명백하여 당연무효이고"

**미증명** (rule_gap): 순환: 흠이 중대하고 명백한지가 다툰 점이라 planGrave·planClear를 전제로 받지 않았다. 둘을 사실에서 끌어내는 규칙이 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "도시계획시설규칙에 정한 유원지의 구조 및 설치기준에도 부합하지 아니하는" -/
  a1 : ¬ w.planFits

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2011두3746-3 — 검증용(사후 검증)

법원의 결론: 수용할 수 없다
[s20] 원문: "당연무효인 이 사건 인가처분에 기초한 이 사건 수용재결도 무효"

**미증명** (rule_gap): 순환: 인가의 흠이 중대·명백한지는 이 판결이 다툰 점이다(-2). 그 판단을 전제로 받으면 규칙(무효인 인가에 기초한 수용은 할 수 없다)으로 바로 나오지만, 다툰 점의 결론을 받는 것이라 증명으로 세지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "도시계획시설규칙에 정한 유원지의 구조 및 설치기준에도 부합하지 아니하는" -/
  a1 : ¬ w.planFits
  /-- [s20] 원문: "이 사건 인가처분은 그 하자가 중대·명백하여" -/
  a2 : w.planGrave
  /-- [s18] 원문: "이러한 하자는 객관적으로 명백하다" -/
  a3 : w.planClear

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    planGrave := True
    planClear := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.UrbanPlan.Cases.C2011Du3746
