import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2011-09-02 선고 2010도17237 (명예훼손·업무방해)

원문: precedent-kr `형사/대법원/대법원_2011-09-02_2010도17237.md` (sha256 `7cd49f7b5240e6e1…`).
문장 대장: `docs/defamation/ledger/2010도17237.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2010Do17237

namespace I1

/-!
## 쟁점 2010도17237-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s22] 원문: "원심이 이 부분 방송보도의 내용을 비판 내지 의견 제시로 보아 명예훼손죄에서 말하는 사실의 적시에 해당하지 아니한다고 판단한 것은 정당한 것으로 수긍이 가고, 거기에 상고이유에서 주장하는 바와 같이 명예훼손죄에서의 사실적시에 관한 법리를 오해하거나 논리와 경험칙을 위반하여 자유심증주의의 한계를 벗어나 판결에 영향을 미친 위법이 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '사실 적시/의견' 판단 하나로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "사실의 적시에 해당하지 아니한다고 판단한 것은 정당" -/
  a1 : ¬ w.factStated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    factStated := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010도17237-2 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s28] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '범의' 부정 판단만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "명예훼손에 관한 범의를 인정할 증거가 없다" -/
  a1 : ¬ w.intent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    intent := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2010Do17237
