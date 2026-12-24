import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2014-04-10 선고 2013두20127 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-04-10_2013두20127.md` (sha256 `b0115db732851a58…`).
문장 대장: `docs/cit28/ledger/2013두20127.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2013Du20127

namespace I1

/-!
## 쟁점 2013두20127-1 — 보정용

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s19] 원문: "지급이자를 손금에 불산입한 부분이 위법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: direct_loan_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "계약금과 제1~4차 중도금 합계 15,054,552,500원을 지급" -/
  f1 : w.pay = .price

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "원고가 소외 1 회사에 직접 자금을 대여한 것으로 볼 수 없어" -/
  a1 : ¬ w.loanSubstance

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ LoanTarget w := by
  intro h
  exact ha.a1 (by have := h.1.2.1; simpa [LendingLike, hf.f1] using this)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .price
    loanSubstance := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2013Du20127
