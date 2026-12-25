import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2017-07-11 선고 2017두36885 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-07-11_2017두36885.md` (sha256 `859091cc28138579…`).
문장 대장: `docs/pit20/ledger/2017두36885.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2017Du36885

namespace I1

/-!
## 쟁점 2017두36885-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s17] 원문: "원심의 위와 같은 판단은 앞에서 본 법리에 기초한 것으로서"

이 판결이 스스로 세운 법리로 증명함: business_test
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "변호사인 원고" -/
  f1 : w.industry = some .professional

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "그 영리목적성을 부인하기 어렵다" -/
  a1 : w.profitPurpose
  /-- [s13] 원문: "계속성과 반복성이 충분히 인정된다" -/
  a2 : w.continuity

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : BusinessIncome w := by
  exact Or.inl ⟨Or.inl (by simp [hf.f1]), ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    industry := some .professional
    profitPurpose := True
    continuity := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2017Du36885
