import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2022-04-28 선고 2021도1089 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2022-04-28_2021도1089.md` (sha256 `da1c017386c9b87c…`).
문장 대장: `docs/defamation/ledger/2021도1089.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2021Do1089

namespace I1

/-!
## 쟁점 2021도1089-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s24] 원문: "그런데도 원심은 그 판시와 같은 이유로 이 사건 공소사실을 유죄로 판단하였는바, 이러한 원심의 판단에는 명예훼손죄의 성립에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '명예훼손 내용'·'고의' 판단으로만 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "사회적 가치나 평가를 저하시키는 데 충분한 정도에 이르렀다고 보기는 어렵다" -/
  a1 : ¬ w.defames
  /-- [s23] 원문: "피해자의 명예를 훼손한다는 고의를 가지고 이 사건 발언을 하였다기보다는" -/
  a2 : ¬ w.intent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defames := False
    intent := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2021Do1089
