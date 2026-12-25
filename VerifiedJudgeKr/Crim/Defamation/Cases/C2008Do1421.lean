import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2008-06-12 선고 2008도1421 (명예훼손·농업협동조합법위반)

원문: precedent-kr `형사/대법원/대법원_2008-06-12_2008도1421.md` (sha256 `933a26d3366ca73b…`).
문장 대장: `docs/defamation/ledger/2008도1421.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2008Do1421

namespace I1

/-!
## 쟁점 2008도1421-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s34] 원문: "이 점을 지적하는 취지의 피고인들의 상고 논지는 이유가 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 허위 증명 부족·의견 판단만으로 닫힌다. 조합원 1,510명 발송은 공소사실 요지에만 있다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "적시된 사실이 허위라는 점을 인정하기에 부족" -/
  a1 : ¬ w.falsityProven
  /-- [s32] 원문: "그 중요한 부분에 있어서 객관적인 사실에 부합할 여지가 많다" -/
  a2 : w.mainPartTrue
  /-- [s32] 원문: "피고인들의 순수한 의견 표명에 불과" -/
  a3 : ¬ w.factStated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    falsityProven := False
    mainPartTrue := True
    factStated := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2008Do1421
