import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1971-06-22 선고 71누13 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1971-06-22_71누13.md` (sha256 `fa72d04ace17083f…`).
문장 대장: `docs/cit19/ledger/71누13.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C71Nu13

namespace I1

/-!
## 쟁점 71누13-1 — hold-out(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s9] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: unfixed
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고가 손금으로 계상한 위 매립비는 미확정금액" -/
  a1 : w.unfixedAmount

theorem holding (w : World) (ha : Assessments w) : NotDeductible w := by
  exact .unfixed ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unfixedAmount := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C71Nu13
