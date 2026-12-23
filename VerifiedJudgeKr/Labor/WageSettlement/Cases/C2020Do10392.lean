import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2023-04-27 선고 2020도10392 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2023-04-27_2020도10392.md` (sha256 `b89050298694cbbc…`).
문장 대장: `docs/wage36/ledger/2020도10392.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2020Do10392

namespace I1

/-!
## 쟁점 2020도10392-1 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s9] 원문: "원심이 피고인을 근로기준법에서 정한 사용자로 보아 유죄로 인정한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제36조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "의료법인 ○○의료재단의 사업경영에 관한 책임과 권한을 실질적으로 행사한 피고인" -/
  a1 : w.manages

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Employer w := by
  have _ := hf.f1
  exact Or.inr (Or.inl (Or.inr ha.a1))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    manages := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2020Do10392
