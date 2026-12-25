import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2008-07-10 선고 2008도1433 (모욕)

원문: precedent-kr `형사/대법원/대법원_2008-07-10_2008도1433.md` (sha256 `b1ef9ceee7791107…`).
문장 대장: `docs/defamation/ledger/2008도1433.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2008Do1433

namespace I1

/-!
## 쟁점 2008도1433-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s15] 원문: "이 사건 공소사실을 무죄로 판단한 결론에 있어서는 옳다."

**미증명** (rule_gap): [판단만으로 닫힘] 사회상규 조각 판단 하나로 닫힌다. 게시 경위 사실은 규칙의 다른 요건에서 쓰이지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "모욕적 언사라고 볼 수는 있지만" -/
  a1 : w.insulting
  /-- [s14] 원문: "이러한 행위는 사회상규에 위배되지 않는다고 봄이 상당하다" -/
  a2 : w.socialNormOk

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    insulting := True
    socialNormOk := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2008Do1433
