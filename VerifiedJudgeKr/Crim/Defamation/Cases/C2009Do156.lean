import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2009-06-11 선고 2009도156 (출판물에의한명예훼손)

원문: precedent-kr `형사/대법원/대법원_2009-06-11_2009도156.md` (sha256 `441fd360f5739516…`).
문장 대장: `docs/defamation/ledger/2009도156.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2009Do156

namespace I1

/-!
## 쟁점 2009도156-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s11] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): [판단만으로 닫힘] 비방 목적 부인이 공익 판단만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "공공의 이익을 위한 것으로 봄이 상당하며" -/
  a1 : w.publicInterest
  /-- [s11] 원문: "비방의 목적을 인정할 수 없으므로" -/
  a2 : ¬ w.slanderPurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicInterest := True
    slanderPurpose := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2009Do156
