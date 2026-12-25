import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2026-01-29 선고 2023도8410 (모욕)

원문: precedent-kr `형사/대법원/대법원_2026-01-29_2023도8410.md` (sha256 `068a699462542709…`).
문장 대장: `docs/defamation/ledger/2023도8410.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2023Do8410

namespace I2

/-!
## 쟁점 2023도8410-2 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s21] 원문: "객관적으로 피해자의 외부적 명예를 침해할 만한 모욕행위에 해당한다고 보기 어렵다"

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '모욕' 해당 여부 판단만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "객관적으로 피해자의 외부적 명예를 침해할 만한 모욕행위에 해당한다고 보기 어렵다" -/
  a1 : ¬ w.insulting

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    insulting := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2023Do8410
