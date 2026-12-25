import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 1994-10-28 선고 94누4523 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-10-28_94누4523.md` (sha256 `d902ae74b80db519…`).
문장 대장: `docs/pit20/ledger/94누4523.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C94Nu4523

namespace I1

/-!
## 쟁점 94누4523-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s10] 원문: "그 판단 역시 당원의 위 견해에 부합되는 것이어서 정당하며"

이 판결이 스스로 세운 법리로 증명함: business_test
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소재 토지 11필지를 취득하여" -/
  f1 : w.transferred = some .landBuilding

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "수익을 목적으로 한 사업활동" -/
  a1 : w.profitPurpose
  /-- [s10] 원문: "계속성, 반복성을 가지고 행하여진 것" -/
  a2 : w.continuity

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : BusinessIncome w := by
  exact Or.inl ⟨Or.inr (Or.inl hf.f1), ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferred := some .landBuilding
    profitPurpose := True
    continuity := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C94Nu4523
