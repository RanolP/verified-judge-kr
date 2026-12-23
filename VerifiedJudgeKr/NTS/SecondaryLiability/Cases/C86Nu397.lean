import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1986-10-28 선고 86누397 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-10-28_86누397.md` (sha256 `48030dd5d5114961…`).
문장 대장: `docs/nts39/ledger/86누397.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C86Nu397

namespace I1

/-!
## 쟁점 86누397-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s11] 원문: "원심의 위 사실인정 및 판단은 정당하고"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "포괄적으로 그 사업에 관한 모든 권리의무를 승계한 자에 해당하지 않는다고 판단하고 있는바, 기록에 의하여 살펴보면 원심의 위 사실인정 및 판단은 정당하고" -/
  a1 : ¬ w.comprehensive

theorem holding (w : World) (ha : Assessments w) : ¬ Liable41 w := by
  exact not_liable41_of_not_comprehensive w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    comprehensive := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C86Nu397
