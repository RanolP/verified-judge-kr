import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2008-11-13 선고 2008도6342 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2008-11-13_2008도6342.md` (sha256 `c0d8a9683fa14c51…`).
문장 대장: `docs/defamation/ledger/2008도6342.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2008Do6342

namespace I1

/-!
## 쟁점 2008도6342-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s20] 원문: "그럼에도 불구하고, 원심이 그 판시와 같은 이유만으로 피고인의 행위가 공공의 이익에 관한 것에 해당하지 아니한다고 판단하여 피고인을 명예훼손죄로 처벌한 것은 명예훼손죄에 있어서 위법성의 조각에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 제310조는 '공공의 이익'과 '진실' 판단만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "진실을 공표한 경우에 해당" -/
  a1 : w.mainPartTrue
  /-- [s19] 원문: "공공의 이익에 관한 것이라 할 것이고" -/
  a2 : w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mainPartTrue := True
    publicInterest := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2008Do6342
