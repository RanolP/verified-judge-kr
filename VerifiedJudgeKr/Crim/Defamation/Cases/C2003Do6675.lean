import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2004-02-13 선고 2003도6675 (출판물에의한명예훼손)

원문: precedent-kr `형사/대법원/대법원_2004-02-13_2003도6675.md` (sha256 `6601d314e9eda789…`).
문장 대장: `docs/defamation/ledger/2003도6675.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2003Do6675

namespace I1

/-!
## 쟁점 2003도6675-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s7] 원문: "기록과 위의 법리에 의하여 살펴보면, 이러한 원심의 조치는 옳은 것으로 수긍이 가고, 거기에 필요한 심리를 다하지 아니한 채 채증법칙을 어겨 사실을 오인하거나 출판물에 의한 명예훼손죄에 관한 법리를 오해한 위법 등이 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 허위 아님은 '중요 부분 합치'·'허위 증거 없음' 판단만으로 닫힌다. 제1항 죄에 대해서는 법원이 판단하지 않았다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "이 사건 기사의 중요한 부분은 객관적 사실과 합치되고" -/
  a1 : w.mainPartTrue
  /-- [s7] 원문: "달리 이 사건 기사의 내용이 허위의 사실임을 인정할 증거가 없다" -/
  a2 : ¬ w.falsityProven

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mainPartTrue := True
    falsityProven := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2003Do6675
