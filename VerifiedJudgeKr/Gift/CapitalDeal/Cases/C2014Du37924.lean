import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2015-10-15 선고 2014두37924 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-10-15_2014두37924.md` (sha256 `6f252a995d7ca3a4…`).
문장 대장: `docs/gift38/ledger/2014두37924.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2014Du37924

namespace I1

/-!
## 쟁점 2014두37924-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s23] 원문: "이 사건 각 처분은 증여세 과세의 한계를 벗어난 것으로서 위법"

이 판결이 스스로 세운 법리로 증명함: complete_limit, loan_limit, loan_not_service
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "제42조 제1항 제2호 등을 적용하여 증여세" -/
  f1 : w.basis = some .useService
  /-- [s22] 원문: "합계 239,000,000원을 무상으로 대여받은 사실" -/
  f2 : w.moneyLoanFree = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "특수관계에 있지 아니한 소외인" -/
  a1 : ¬ w.related

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w ∧ ¬ GeneralClauseOk w := by
  refine ⟨fun h => ?_, fun h => h.2.1 ⟨hf.f2, ha.a1⟩⟩
  have := h.serviceNotLoan hf.f1
  rw [hf.f2] at this
  exact Bool.noConfusion this

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .useService
    moneyLoanFree := true
    related := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2014Du37924
