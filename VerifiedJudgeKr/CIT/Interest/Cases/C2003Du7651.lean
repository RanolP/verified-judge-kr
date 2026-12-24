import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2006-05-12 선고 2003두7651 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-05-12_2003두7651.md` (sha256 `dee6207743899572…`).
문장 대장: `docs/cit28/ledger/2003두7651.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2003Du7651

namespace I1

/-!
## 쟁점 2003두7651-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s16] 원문: "업무와 관련 없이 지급한 가지급금에 해당한다고 판단한 것은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: delayed_collection, quasi_loan
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "공사미수금의 회수를 지연" -/
  f1 : w.pay = .uncollected

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "특수관계에 있는 일성레저산업 주식회사" -/
  a1 : w.related
  /-- [s16] 원문: "공사미수금의 회수를 지연한 데에 정당한 사유가 있다고 보기 어렵고" -/
  a2 : ¬ w.delayJustified
  /-- [s16] 원문: "원고의 업무와 관련 없이" -/
  a3 : ¬ w.businessRelated

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ProvisionalPayment w := by
  exact ⟨ha.a1, by simp [LendingLike, hf.f1, ha.a2], ha.a3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .uncollected
    related := True
    delayJustified := False
    businessRelated := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2003Du7651
