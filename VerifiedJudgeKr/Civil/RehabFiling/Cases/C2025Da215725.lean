import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2026-07-09 선고 2025다215725 (공사대금)

원문: precedent-kr `민사/대법원/대법원_2026-07-09_2025다215725.md` (sha256 `af542232aefbf95d…`).
문장 대장: `docs/rehab152/ledger/2025다215725.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2025Da215725

namespace I1

/-!
## 쟁점 2025다215725-1 — 보정용

법원의 결론: 채권 확정 절차가 적법하다
[s19] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): (1) 순환: 유일한 다툼이 흠의 치유 여부인데 그 핵심인 harsh(절차에 지장이 없고 실권이 가혹함)는 이 법원의 결론을 그대로 받은 평가이고, 이를 뒷받침하는 사실을 판결문이 따로 적지 않았다. (2) 회생절차 개시 당시 소송이 계속 중이었다(suitPending)는 구절이 없다("소송 계속 중 개최된 특별조사기일"뿐이다). 치유의 다른 요건(미리 한 신청, 상대방이 적법을 전제로 변론)은 사실로 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "채무자 회생 및 파산에 관한 법률" -/
  f1 : w.act = .drba
  /-- [s18] 원문: "관리인인 피고만 소송 계속 중 개최된 특별조사기일에서 원고가 추후보완신고한 회생채권에 대하여 이의하였고" -/
  f2 : w.objected = some true
  /-- [s18] 원문: "미리 한 소송수계신청" -/
  f3 : w.route = some .takeover
  /-- [s18] 원문: "특별조사기일 전에 미리 한 소송수계신청" -/
  f4 : w.routeInWindow = some false
  /-- [s18] 원문: "피고도 그 수계신청이 적법함을 전제로 변론하는 등" -/
  f5 : w.opponentRelied = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.routeOn = none
  /-- [s18] 원문: "특별조사기일 전에 미리 한 소송수계신청" -/
  f7 : w.routeBeforeExam = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.examEnd = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "회생절차에 지장을 초래하지 않는 반면 이를 실권시키는 것이 가혹하다고 할 것이므로" -/
  a1 : w.harsh

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ InWindow w := by
  simp [InWindow, hf.f4, hf.f6]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba
    objected := some true
    route := some .takeover
    routeInWindow := some false
    opponentRelied := some true
    harsh := True
    routeOn := none
    routeBeforeExam := some true
    examEnd := none }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2025Da215725
