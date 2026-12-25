import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1985-10-22 선고 84누513 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-10-22_84누513.md` (sha256 `823778190fd3cadf…`).
문장 대장: `docs/nts39/ledger/84누513.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C84Nu513

namespace I1

/-!
## 쟁점 84누513-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s8] 원문: "원고회사가 위 소외 회사의 사업을 포괄적으로 양수한 사업양수인이라 볼 수 없다고 판단하고 있는 바, 원심의 이와 같은 사실인정과 판단은 정당하고"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "소외 회사의 건설공제조합 출자증권, 토목건축업 이외의 사업에 관한 권리, 이미 발생한 제세공과금, 기성공사에 대한 하자책임 및 그 이외의 일체의 채권, 채무등은 인수하지 아니한 사실을 확정하고, 위 대상목적물을 양수한 것만으로는 원고회사가 위 소외 회사의 사업을 포괄적으로 양수한 사업양수인이라 볼 수 없다고 판단" -/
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

end VJK.NTS.SecondaryLiability.Cases.C84Nu513
