import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2002-01-11 선고 2000두3726 (근로소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-01-11_2000두3726.md` (sha256 `9fa35262e2b70612…`).
문장 대장: `docs/pit127/ledger/2000두3726.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2000Du3726

namespace I1

/-!
## 쟁점 2000두3726-1 — 보정용

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s9] 원문: "이로써 그 매출누락액은 벌써 사외로 유출되어 소외인에게 귀속된 것으로 보아야 할 것"

이 판결이 스스로 세운 법리로 증명함: omitted_sales
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 고철매출 사실을 장부에 누락시킨 채" -/
  f1 : w.salesOmitted = true
  /-- [s9] 원문: "이를 소외인으로부터의 가수금으로 회계처리를 하여" -/
  f2 : w.bookedAsLoanFromRep = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이를 장차 반제할 채무를 부담하는 것으로서" -/
  a1 : w.repayableDebt

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OutflowToRepresentative w := by
  exact ⟨hf.f1, hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    salesOmitted := true
    bookedAsLoanFromRep := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Withholding.Cases.C2000Du3726
