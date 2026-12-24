import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2007-09-20 선고 2006두1647 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-09-20_2006두1647.md` (sha256 `a62b01102b3c494f…`).
문장 대장: `docs/cit28/ledger/2006두1647.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2006Du1647

namespace I1

/-!
## 쟁점 2006두1647-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s25] 원문: "원심의 위와 같은 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "후순위사채 100억 원 상당(이하 ‘이 사건 후순위사채’라 한다)을 매입한 것" -/
  f1 : w.pay = .securities

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "특수관계자인 엘지종금" -/
  a1 : w.related
  /-- [s25] 원문: "실질적으로 원고가 엘지종금에 자금을 대여한 것" -/
  a2 : w.loanSubstance
  /-- [s25] 원문: "업무와 관련 없이 지급한" -/
  a3 : ¬ w.businessRelated

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ProvisionalPayment w := by
  exact ⟨ha.a1, by simp [LendingLike, hf.f1, ha.a2], ha.a3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .securities
    related := True
    loanSubstance := True
    businessRelated := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2006Du1647
