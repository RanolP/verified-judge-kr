import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2008-12-11 선고 2008도8917 (모욕(택일적죄명:명예훼손))

원문: precedent-kr `형사/대법원/대법원_2008-12-11_2008도8917.md` (sha256 `dedc146758bb9dc0…`).
문장 대장: `docs/defamation/ledger/2008도8917.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2008Do8917

namespace I1

/-!
## 쟁점 2008도8917-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s19] 원문: "이러한 원심의 판단에는 모욕죄에 관한 법리를 오해한 위법이 있고, 그 위법은 판결에 영향을 미쳤음이 분명하다."

**미증명** (rule_gap): [판단만으로 닫힘] 모욕적 표현인지의 판단 하나로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "경멸적 감정을 표현한 것으로 보기 어렵다" -/
  a1 : ¬ w.insulting

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    insulting := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2008Do8917
