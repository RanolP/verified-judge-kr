import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2022-05-13 선고 2020도15642 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2022-05-13_2020도15642.md` (sha256 `5901beeeafabae11…`).
문장 대장: `docs/defamation/ledger/2020도15642.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2020Do15642

namespace I1

/-!
## 쟁점 2020도15642-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s39] 원문: "원심판결에는 명예훼손죄에서 사실의 적시와 의견표현의 구별에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '사실 적시'·'명예훼손 내용' 판단으로만 닫힌다. 7~8명 식사 모임 발언 사실은 그 결론에서 쓰이지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "구체적인 사실의 적시에 해당하지 않고" -/
  a1 : ¬ w.factStated
  /-- [s34] 원문: "사회적 가치나 평가를 떨어뜨린다고 볼 수 없다" -/
  a2 : ¬ w.defames

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    factStated := False
    defames := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2020Do15642
