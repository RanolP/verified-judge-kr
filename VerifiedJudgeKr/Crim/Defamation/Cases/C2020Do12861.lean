import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2021-09-16 선고 2020도12861 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2021-09-16_2020도12861.md` (sha256 `056766a20d2cc192…`).
문장 대장: `docs/defamation/ledger/2020도12861.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2020Do12861

namespace I1

/-!
## 쟁점 2020도12861-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s55] 원문: "이러한 원심의 판단에는 명예훼손죄의 성립에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있고, 이를 지적하는 취지의 피고인의 상고이유 주장은 이유 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '사실 적시/의견' 판단 하나로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "명예를 훼손할 만한 구체적인 사실의 적시라고 보기 어렵다" -/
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
## 쟁점 2020도12861-2 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s57] 원문: "원심판결 이유를 관련 법리와 기록에 비추어 살펴보면, 이 사건 인사불이익 발언 부분에 대한 원심의 판단에 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나거나 명예훼손죄에서의 사실의 적시에 관한 법리를 오해한 잘못이 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 원심의 '구체적 사실의 적시 아님' 판단 수긍만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s57] 원문: "명예훼손죄에서의 사실의 적시에 관한 법리를 오해한 잘못이 없다" -/
  a1 : ¬ w.factStated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    factStated := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2020Do12861
