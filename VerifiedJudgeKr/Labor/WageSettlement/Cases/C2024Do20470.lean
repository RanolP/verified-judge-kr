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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제36조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s59] 원문: "이 사건 직원들은 모두 이 사건 조합의 근로자이고" -/
  a1 : w.worker
  /-- [s58] 원문: "실질적으로는 이 사건 조합을 사실상 경영하여 온 사업 경영 담당자에 해당한다고 볼 수 있으므로" -/
  a2 : w.manages

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Employer w := by
  have _ := hf.f1
  have _ := ha.a1
  exact Or.inr (Or.inl (Or.inr ha.a2))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    worker := True
    manages := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2024Do20470
