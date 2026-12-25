import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 1988-09-27 선고 87누407 (원천소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-09-27_87누407.md` (sha256 `a3210c796aebb16b…`).
문장 대장: `docs/pit127/ledger/87누407.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C87Nu407

namespace I1

/-!
## 쟁점 87누407-1 — hold-out(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s22] 원문: "원고의 원천징수의무를 부정하고 피고의 이 사건 부과처분을 취소하였음은 정당하고"

이 판결이 스스로 세운 법리로 증명함: provisional_execution
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "서울민사지방법원에 퇴직금등 청구소송을 제기하여" -/
  f1 : w.disputeInCourt = true
  /-- [s22] 원문: "이에 불복하여 항소를 제기하는 한편 같은달 10. 위 판결에서 지급을 명한 금액을 전액 위 소외인에게 지급하였는데" -/
  f2 : w.paidAfterAppealUnderProvisionalExecution = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "이는 가집행의 모면을 위하여 지급된 것으로" -/
  a1 : ¬ w.voluntaryPayment

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotIncomePayment w := by
  exact ⟨hf.f1, hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disputeInCourt := true
    paidAfterAppealUnderProvisionalExecution := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Withholding.Cases.C87Nu407
