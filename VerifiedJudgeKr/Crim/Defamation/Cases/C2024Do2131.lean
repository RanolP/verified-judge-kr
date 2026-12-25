import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2024-05-09 선고 2024도2131 (모욕)

원문: precedent-kr `형사/대법원/대법원_2024-05-09_2024도2131.md` (sha256 `f7b72d752a411311…`).
문장 대장: `docs/defamation/ledger/2024도2131.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2024Do2131

namespace I1

/-!
## 쟁점 2024도2131-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s13] 원문: "객관적으로 피해자의 인격적 가치에 대한 사회적 평가를 저하시킬 만한 모욕적 언사에 해당한다고 보기는 어렵다"

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '모욕' 해당 여부 판단만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "객관적으로 피해자의 인격적 가치에 대한 사회적 평가를 저하시킬 만한 모욕적 언사에 해당한다고 보기는 어렵다" -/
  a1 : ¬ w.insulting

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    insulting := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2024Do2131
