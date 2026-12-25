import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2017-05-11 선고 2016도19255 (출판물에의한명예훼손(사실의 적시와 의견표현의 구별에 관한 사건))

원문: precedent-kr `형사/대법원/대법원_2017-05-11_2016도19255.md` (sha256 `8fecc0d99bd7128f…`).
문장 대장: `docs/defamation/ledger/2016도19255.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2016Do19255

namespace I1

/-!
## 쟁점 2016도19255-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s16] 원문: "원심의 이유 설시에 다소 미흡한 점은 없지 않으나, 피고인에 대하여 출판물에 의한 명예훼손죄가 성립하지 않는다고 판단한 결론은 정당하고, 거기에 상고이유 주장과 같이 사실의 적시와 의견표현의 구별에 관한 법리를 오해하거나 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나 판결에 영향을 미친 위법이 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '사실 적시/의견' 판단 하나로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "피고인의 주관적 의견에 해당하고" -/
  a1 : ¬ w.factStated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    factStated := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2016Do19255
