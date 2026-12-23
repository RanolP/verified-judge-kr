import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1987-02-24 선고 86누605 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-02-24_86누605.md` (sha256 `4706567dfbc69947…`).
문장 대장: `docs/nts39/ledger/86누605.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C86Nu605

namespace I1

/-!
## 쟁점 86누605-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s14] 원문: "피고의 원고에 대한 이 사건 제2차납세부과처분은 어느모로 보나 위법하다고 판단하고 있는 바, 기록에 의하여 살펴보면 원심의 이와 같은 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "양수당시에 위 소외 회사에 대하여 아직 이 사건 부가가치세가 부과된 바 없으므로" -/
  f1 : ∀ d, w.assessDate = some d → w.transferDate < d

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원고를 소외 회사의 사업시설과 채권, 채무등 일체의 인적, 물적, 권리와 의무를 포괄적으로 양수한 사업양수인으로 보기는 어렵다" -/
  a1 : ¬ w.comprehensive

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable41 w := by
  exact not_liable41_of_not_comprehensive w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessDate := none
    comprehensive := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C86Nu605
