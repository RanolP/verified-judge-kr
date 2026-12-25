import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2014-03-27 선고 2011도11226 (명예훼손·전기통신기본법위반)

원문: precedent-kr `형사/대법원/대법원_2014-03-27_2011도11226.md` (sha256 `393321ff4f53533e…`).
문장 대장: `docs/defamation/ledger/2011도11226.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2011Do11226

namespace I2

/-!
## 쟁점 2011도11226-2 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s24] 원문: "그럼에도 원심은 이와 달리 그 판시와 같은 이유로 피고인의 행위가 명예훼손죄에 해당한다고 판단하였으니, 이러한 원심의 판단에는 명예훼손죄의 성립에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '명예훼손적 표현' 판단 하나로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "명예훼손적 표현에 해당한다고 보기 어렵다" -/
  a1 : ¬ w.defames

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defames := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2011Do11226
