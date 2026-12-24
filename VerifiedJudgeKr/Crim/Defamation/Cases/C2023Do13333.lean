import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2024-04-16 선고 2023도13333 (상관명예훼손[군형법상 상관명예훼손죄에 대한 위법성조각사유가 문제된 사건])

원문: precedent-kr `형사/대법원/대법원_2024-04-16_2023도13333.md` (sha256 `9d12da7aa14e92b1…`).
문장 대장: `docs/defamation/ledger/2023도13333.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2023Do13333

namespace I1

/-!
## 쟁점 2023도13333-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s18] 원문: "원심의 판단에 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나거나 사실적시 명예훼손의 위법성조각사유인 ‘오로지 공공의 이익에 관한 때’에 관한 법리를 오해한 잘못이 없다."

**미증명** (rule_gap): 군형법 제64조 제3항(상관명예훼손)과 거기에 형법 제310조를 유추적용하는 규칙이 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "진실한 사실로서" -/
  a1 : w.mainPartTrue
  /-- [s17] 원문: "오로지 공공의 이익에 관한 때에 해당하여" -/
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

end VJK.Crim.DefamationLedger.Cases.C2023Do13333
