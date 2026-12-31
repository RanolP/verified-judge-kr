import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2026-01-29 선고 2024도20470 (자격모용사문서작성·자격모용작성사문서행사·협동조합기본법위반·근로기준법위반·모욕)

원문: precedent-kr `형사/대법원/대법원_2026-01-29_2024도20470.md` (sha256 `3a15610f359b25a1…`).
문장 대장: `docs/wage36/ledger/2024도20470.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2024Do20470

namespace I1

/-!
## 쟁점 2024도20470-1 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s58] 원문: "근로기준법상 사용자에 해당한다"

이 판결이 스스로 세운 법리로 증명함: actual_manager
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제36조" -/
  f1 : w.charge = .lsa
  /-- [s54] 원문: "운영에 관한 중요 사항의 의사결정은 피고인이 주도하였다" -/
  f2 : w.runsBusiness = true
  /-- [s55] 원문: "주요 근로조건의 내용도 피고인이 큰 틀과 기준을 정하여 지시하면" -/
  f3 : w.setsLabor = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s59] 원문: "이 사건 직원들은 모두 이 사건 조합의 근로자이고" -/
  a1 : w.worker

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Employer w := by
  have _ := hf.f1
  have _ := ha.a1
  exact Or.inr (Or.inl (Or.inr (Or.inl ⟨hf.f2, hf.f3⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    worker := True
    runsBusiness := true
    setsLabor := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2024Do20470
