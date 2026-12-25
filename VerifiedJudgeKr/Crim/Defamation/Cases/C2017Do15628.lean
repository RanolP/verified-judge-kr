import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2017-12-05 선고 2017도15628 (출판물에의한명예훼손)

원문: precedent-kr `형사/대법원/대법원_2017-12-05_2017도15628.md` (sha256 `8fa5497e3cec0314…`).
문장 대장: `docs/defamation/ledger/2017도15628.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2017Do15628

namespace I1

/-!
## 쟁점 2017도15628-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s38] 원문: "그럼에도 원심은 그 판시와 같은 이유만으로 문제 된 표현이 사실의 적시에 해당한다고 전제하여 이 사건 공소사실을 유죄로 판단하였으니, 원심판단에는 명예훼손죄에서의 사실의 적시와 의견표현의 구별에 관한 법리 등을 오해하고 필요한 심리를 다하지 아니하여 판결에 영향을 미친 잘못이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '사실 적시/의견' 판단 하나로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s36] 원문: "사실의 적시에 해당한다고 보기 어렵다" -/
  a1 : ¬ w.factStated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    factStated := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2017Do15628
