import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2012-07-26 선고 2010두382 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-07-26_2010두382.md` (sha256 `2275e3210fd614a8…`).
문장 대장: `docs/cit67/ledger/2010두382.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2010Du382

namespace I1

/-!
## 쟁점 2010두382-1 — 보정용

법원의 결론: 처분(과세)을 위법하다고 보았다
[s9] 원문: "이 사건 비용 상당액이 사외로 유출된 것으로 볼 수는 없다"

이 판결이 스스로 세운 법리로 증명함: matching_debt
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "테라닉스에 대한 같은 금액 상당의 미지급금 등 채무가 명목상으로만 계상되어 있는 사실" -/
  f1 : w.booking = some .fakeExpenseWithDebt

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "가공경비로 처리되어 손금산입되었다는 사유만으로 그 상당액이 사외로 유출되었다고 보고" -/
  a1 : ¬ w.otherOutflowShown

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DebtRetention w := by
  exact ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booking := some .fakeExpenseWithDebt }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C2010Du382
