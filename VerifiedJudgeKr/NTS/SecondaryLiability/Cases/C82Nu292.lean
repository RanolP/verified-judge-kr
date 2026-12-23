import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1983-03-08 선고 82누292 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-03-08_82누292.md` (sha256 `0baeb139c7783dcb…`).
문장 대장: `docs/nts39/ledger/82누292.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C82Nu292

namespace I1

/-!
## 쟁점 82누292-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s10] 원문: "위 법 제41조 소정의 “사업의 양도, 양수”에 해당하지 않는다고 하여 이 사건 제2차 납세의무자 지정에 따른 과세납부고지처분을 취소하고 있는바, 기록에 의하면 원심의 위와 같은 인정은 옳다 할 것이고"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고가 소외 회사의 사업 그 자체 또는 그 사업에 관한 모든 권리, 의무를 포괄적으로 승계한 것이 아니고" -/
  a1 : ¬ w.comprehensive

theorem holding (w : World) (ha : Assessments w) : ¬ Liable41 w := by
  exact not_liable41_of_not_comprehensive w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C82Nu292
