import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2002-09-24 선고 2002도3666 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2002-09-24_2002도3666.md` (sha256 `af6d4110b2cac91c…`).
문장 대장: `docs/wage36/ledger/2002도3666.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2002Do3666

namespace I1

/-!
## 쟁점 2002도3666-1 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s7] 원문: "무죄를 선고한 제1심판결을 유지한 것은 옳고"

이 판결이 스스로 세운 법리로 증명함: unavoidable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "상여금을 지급하기 위하여 최선의 노력을 다하였으나" -/
  a1 : w.bestEfforts
  /-- [s7] 원문: "경영부진으로 인한 자금사정 등으로 지급기일 안에 상여금을 지급할 수 없었던 피할 수 없는 사정이 인정된다" -/
  a2 : w.impossible

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  have _ := hf.f1
  exact exempt_of_excused w ⟨ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bestEfforts := True
    impossible := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2002Do3666
