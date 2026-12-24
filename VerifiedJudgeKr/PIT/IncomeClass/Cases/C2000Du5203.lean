import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2001-04-24 선고 2000두5203 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-04-24_2000두5203.md` (sha256 `670db52d0640de47…`).
문장 대장: `docs/pit20/ledger/2000두5203.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2000Du5203

namespace I1

/-!
## 쟁점 2000두5203-1 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s9] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: business_test
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "연기자 겸 광고모델로서의 원고의 활동" -/
  f1 : w.industry = some .entertainment

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고의 활동 그 자체가 수익을 올릴 목적으로 이루어져 온 것" -/
  a1 : w.profitPurpose
  /-- [s8] 원문: "사업활동으로 볼 수 있을 정도의 계속성과 반복성도 갖추고 있다고 판단" -/
  a2 : w.continuity

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : BusinessIncome w := by
  exact Or.inl ⟨Or.inl (by simp [hf.f1]), ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    industry := some .entertainment
    profitPurpose := True
    continuity := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2000Du5203
