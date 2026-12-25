import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2013-01-10 선고 2012도13189 (모욕)

원문: precedent-kr `형사/대법원/대법원_2013-01-10_2012도13189.md` (sha256 `bb746881015dc635…`).
문장 대장: `docs/defamation/ledger/2012도13189.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2012Do13189

namespace I1

/-!
## 쟁점 2012도13189-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s13] 원문: "그렇다면 원심이 그 판시와 같은 이유를 들어 피고인들에 대한 이 사건 예비적 공소사실을 유죄로 인정한 것에는 집단표시에 의한 모욕죄에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있고, 이를 지적하는 상고이유의 주장은 이유 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 피해자 특정('희석')·고의 부정 판단만으로 닫힌다. 회원 수 3만 6천여 명·익명 활동은 인정되나 이를 특정 부정으로 잇는 규칙이 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "피해자 개인의 사회적 평가에 영향을 미칠 정도에 이르지 않았다고 볼 여지가 충분" -/
  a1 : ¬ w.identified
  /-- [s12] 원문: "모욕한다는 고의가 있었다고 보기도 어렵다" -/
  a2 : ¬ w.intent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    identified := False
    intent := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2012Do13189
