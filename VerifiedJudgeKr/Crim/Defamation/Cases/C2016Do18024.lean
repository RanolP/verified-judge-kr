import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2017-04-26 선고 2016도18024 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2017-04-26_2016도18024.md` (sha256 `8ec4ba89bfdb9fcc…`).
문장 대장: `docs/defamation/ledger/2016도18024.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2016Do18024

namespace I1

/-!
## 쟁점 2016도18024-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s23] 원문: "그리고 원심판결 이유와 기록에 의하여 알 수 있는 사실관계 등을 관련 법리에 비추어 살펴보면, 원심이 이 사건 호소문의 내용은 진실이거나 진실이라고 믿을 만한 상당한 근거가 있고, 이를 배포한 행위가 공공의 이익에 관한 것이라고 하여 형법 제310조에 따라 위법성이 조각된다고 인정한 것은 정당하다."

**미증명** (rule_gap): [판단만으로 닫힘] 제310조 조각 판단(진실 또는 상당한 이유, 공익)만으로 닫힌다. 선택적 판단은 선언(∨) 그대로 옮겼다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "진실이거나 진실이라고 믿을 만한 상당한 근거가 있고" -/
  a2 : w.mainPartTrue ∨ w.beliefReason
  /-- [s23] 원문: "공공의 이익에 관한 것이라고 하여" -/
  a1 : w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicInterest := True
    mainPartTrue := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2016Do18024
