import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2014-10-15 선고 2012두5756 (보직해임처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-10-15_2012두5756.md` (sha256 `516c37aa9f9077f5…`).
문장 대장: `docs/admproc21/ledger/2012두5756.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2012Du5756

namespace I1

/-!
## 쟁점 2012두5756-1 — 검증용(사후 검증)

법원의 결론: 행정절차법의 처분 절차가 적용되지 않는다
[s15] 원문: "처분의 근거와 이유 제시 등에 관한 구 행정절차법의 규정이 별도로 적용되지 아니한다고 봄이 상당하다"

**미증명** (rule_gap): 순환: 보직해임이 제3조 제2항 제9호에 따라 제외되는지가 다툰 점이어서 w.unfit, w.equivalent를 받지 않았다. 규칙의 사실 갈래는 처분사유 설명서와 소청 같은 사후 심사(2012두26180)인데, 이 판결이 든 것은 처분 전 보직해임심의위원회의 통보·출석 소명·의결의 서면 통보(s14)여서 그 갈래에 맞지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 보직해임 처분" -/
  f1 : w.act = .benefitWithdrawal
  /-- [s9] 원문: "원고에 대한 이 사건 보직해임 처분" -/
  f2 : w.person = .addressee
  /-- [s9] 원문: "원고는 공군사관학교의 중국어 조교수로서" -/
  f3 : w.subject = .civilService

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ Party w := by
  exact ⟨by simp [Adverse, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .benefitWithdrawal
    subject := .civilService }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2012Du5756
