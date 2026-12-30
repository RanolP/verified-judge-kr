import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2022-10-27 선고 2022두46312 (도시계획시설사업시행자지정및실시계획인가고시무효확인)

원문: precedent-kr `일반행정/대법원/대법원_2022-10-27_2022두46312.md` (sha256 `e0e8d78b39203a89…`).
문장 대장: `docs/plan48/ledger/2022두46312.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2022Du46312

namespace I1

/-!
## 쟁점 2022두46312-1 — 보정용

법원의 결론: 실시계획 인가가 당연무효는 아니다
[s29] 원문: "이익형량에 일부 미진한 점이 있다 하더라도 그 하자가 객관적으로 명백하다고 볼 수 없다"

**미증명** (rule_gap): 순환: 다툰 점이 실시계획인가의 이익형량 흠이 중대·명백한지인데, 결론을 내려면 그 흠이 명백하지 않다는 대법원의 결론(¬ planClear)을 그대로 받아야 한다. 이익형량의 흠을 판단하는 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "건설부장관은 1971. 4. 7. 건설부 고시 제193호로" -/
  f1 : w.decidedOn = some 19710407
  /-- [s11] 원문: "도시계획시설사업(해운대·송정·동백·동래해운대 공원 보상사업)의 시행자 지정 및 실시계획인가를 고시하였다" -/
  f2 : w.planNoticed = some true
  /-- [s11] 원문: "2020. 4. 15. 부산광역시 고시 제2020-124호로" -/
  f3 : w.planNoticedOn = some 20200415

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decidedOn := some 19710407
    planNoticed := some true
    planNoticedOn := some 20200415 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2022Du46312
