import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2023-02-02 선고 2022도4719 (모욕[시각적 수단을 사용한 표현행위에 의한 모욕죄 성립 여부])

원문: precedent-kr `형사/대법원/대법원_2023-02-02_2022도4719.md` (sha256 `2990e03d8c556bf4…`).
문장 대장: `docs/defamation/ledger/2022도4719.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2022Do4719

namespace I1

/-!
## 쟁점 2022도4719-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s18] 원문: "따라서 원심의 판단에 상고이유 주장과 같이 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나거나 모욕죄의 성립에 관한 법리를 오해한 잘못이 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '모욕' 해당 여부 판단만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "객관적으로 피해자의 인격적 가치에 대한 사회적 평가를 저하시킬 만한 모욕적 표현을 한 경우에 해당한다고 단정하기는 어렵다" -/
  a1 : ¬ w.insulting

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    insulting := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2022Do4719
