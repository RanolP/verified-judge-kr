import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2017-07-11 선고 2015도13909 (최저임금법위반·근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2017-07-11_2015도13909.md` (sha256 `99c9a6f0c7427926…`).
문장 대장: `docs/wage36/ledger/2015도13909.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2015Do13909

namespace I2

/-!
## 쟁점 2015도13909-2 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s27] 원문: "이 사건 공소사실을 모두 무죄로 판단한 원심의 판단을 충분히 수긍할 수 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제36조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "금품 미지급에 대한 고의를 인정하기 어렵다" -/
  a1 : NoIntent w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  have _ := hf.f1
  exact exempt_of_noIntent w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .lsa
    disputable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [NoIntent, model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C2015Do13909
