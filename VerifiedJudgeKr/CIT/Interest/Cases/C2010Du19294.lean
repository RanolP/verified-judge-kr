import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2012-11-29 선고 2010두19294 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-11-29_2010두19294.md` (sha256 `e0721502e04a8c41…`).
문장 대장: `docs/cit28/ledger/2010두19294.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2010Du19294

namespace I1

/-!
## 쟁점 2010두19294-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s14] 원문: "이 부분 원심의 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 같은 날 이를 전부 인수한 사실" -/
  f1 : w.pay = .securities

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "특수관계에 있는 대성산업" -/
  a1 : w.related
  /-- [s10] 원문: "특수관계에 있는 대성산업에 자금을 대여한 것" -/
  a2 : w.loanSubstance
  /-- [s10] 원문: "원고가 자산운용의 목적이 아니라 실질 사주인 소외 4로 하여금 원고의 경영권을 확보할 수 있도록 하기 위하여" -/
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

end VJK.CIT.Interest.Cases.C2010Du19294
