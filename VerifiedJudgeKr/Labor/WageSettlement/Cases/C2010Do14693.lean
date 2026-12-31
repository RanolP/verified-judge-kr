import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2011-10-27 선고 2010도14693 (근로기준법위반(인정된죄명:근로자퇴직급여보장법위반))

원문: precedent-kr `형사/대법원/대법원_2011-10-27_2010도14693.md` (sha256 `3bd2dbbbeb96e1f7…`).
문장 대장: `docs/wage36/ledger/2010도14693.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2010Do14693

namespace I1

/-!
## 쟁점 2010도14693-1 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s13] 원문: "위반죄의 고의가 있었다고 단정할 수 없다"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "피고인이 이 사건 퇴직금의 지급의무의 존부에 관하여 다툴 만한 근거가 있다고 볼 수 있고" -/
  a1 : w.disputable

theorem holding (w : World) (ha : Assessments w) : Exempt w := by
  exact exempt_of_noIntent w (Or.inl ha.a1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disputable := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2010Do14693
