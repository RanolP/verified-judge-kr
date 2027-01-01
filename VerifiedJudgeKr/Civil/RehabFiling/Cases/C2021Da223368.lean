import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2023-03-16 선고 2021다223368 (대여금)

원문: precedent-kr `민사/대법원/대법원_2023-03-16_2021다223368.md` (sha256 `b0257d740d7f9dc6…`).
문장 대장: `docs/rehab152/ledger/2021다223368.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2021Da223368

namespace I1

/-!
## 쟁점 2021다223368-1 — 보정용

법원의 결론: 실권되지 않았다
[s11] 원문: "원고의 대여금채권이 회생계획의 인가결정에 의하여 실권 또는 면책되지 않았다고 판단하였다"

**미증명** (no_facts): 관리인이 채권을 알았거나 쉽게 알 수 있었다(trusteeKnew)는 구절이 없다. 판결은 "기재할 의무를 이행하지 않았"다고만 하고, 관리인의 인식은 법리 문장(s9)에만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고가 자신의 회생절차에서" -/
  f1 : w.act = .drba
  /-- [s11] 원문: "회생채권자 목록에 원고의 대여금채권을 기재할 의무를 이행하지 않았고" -/
  f2 : w.listed = some false
  /-- [s11] 원문: "원고가 위 회생절차를 알지 못하여 채권신고를 하지 못하였다" -/
  f3 : w.unaware = some true
  /-- [s11] 원문: "원고의 대여금채권이" -/
  f4 : w.cause = some .contract
  /-- [s11] 원문: "회생계획의 인가결정에 의하여" -/
  f5 : w.confirmed = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.trusteeKnew → DueProcess w := by
  intro hk
  exact ⟨hf.f1, hf.f3, Or.inl hk, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba
    listed := some false
    unaware := some true
    cause := some .contract
    confirmed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2021Da223368
