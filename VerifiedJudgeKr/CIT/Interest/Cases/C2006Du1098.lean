import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2008-07-10 선고 2006두1098 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-07-10_2006두1098.md` (sha256 `9b2c6ec91442be57…`).
문장 대장: `docs/cit28/ledger/2006두1098.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2006Du1098

namespace I1

/-!
## 쟁점 2006두1098-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s27] 원문: "위와 같은 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: quasi_loan
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "인쇄비 선급금 명목으로 이 사건 선급금 5억 원을 지급한" -/
  f1 : w.pay = .prepayment

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "특수관계에 있는 조광출판인쇄 주식회사" -/
  a1 : w.related
  /-- [s24] 원문: "이 사건 선급금 5억 원은 실질적으로 원고가 위 조광출판인쇄 주식회사에게 장기간 무상으로 대여한 것" -/
  a2 : w.loanSubstance
  /-- [s24] 원문: "원고의 업무와 관련 없이" -/
  a3 : ¬ w.businessRelated

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ProvisionalPayment w := by
  exact ⟨ha.a1, by simp [LendingLike, hf.f1, ha.a2], ha.a3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .prepayment
    related := True
    loanSubstance := True
    businessRelated := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2006Du1098
