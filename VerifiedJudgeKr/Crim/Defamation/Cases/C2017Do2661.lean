import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2018-11-29 선고 2017도2661 (모욕)

원문: precedent-kr `형사/대법원/대법원_2018-11-29_2017도2661.md` (sha256 `a96940351952ce13…`).
문장 대장: `docs/defamation/ledger/2017도2661.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2017Do2661

namespace I1

/-!
## 쟁점 2017도2661-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s22] 원문: "그럼에도 원심은 그 판시와 같은 이유만을 들어 피고인 2의 위와 같은 발언이 형법 제311조의 모욕에 해당한다고 단정하고 말았으니, 이러한 원심판단에는 형법상 모욕의 의미에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 모욕적 표현인지의 판단 하나로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "모욕적 언사에 해당한다고 보기는 어렵다" -/
  a1 : ¬ w.insulting

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    insulting := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2017Do2661
