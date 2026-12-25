import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2023-10-26 선고 2017도18697 (명예훼손[‘제국의 위안부’ 명예훼손 사건])

원문: precedent-kr `형사/대법원/대법원_2023-10-26_2017도18697.md` (sha256 `7c1e20412c2da74d…`).
문장 대장: `docs/defamation/ledger/2017도18697.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2017Do18697

namespace I1

/-!
## 쟁점 2017도18697-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s72] 원문: "이러한 판단에는 형법 제307조 제2항에서 정한 명예훼손죄의 사실 적시에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '사실 적시/의견' 판단(학문적 표현)으로 닫힌다. 학문적 표현·집단 희석 법리에 해당하는 규칙은 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s42] 원문: "명예훼손죄로 처벌할 만한 ‘사실의 적시’로 보기 어렵다" -/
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
## 쟁점 2017도18697-2 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s75] 원문: "원심판결 이유를 관련 법리와 기록에 비추어 살펴보면, 범죄일람표 순번 1, 2, 3, 4, 6, 8, 9, 12, 13, 14, 15, 17, 18, 19, 21, 22, 24, 25, 28, 29, 31, 32, 33, 35 기재 표현에 관한 원심판단에 명예훼손죄에서의 사실 적시에 관한 법리를 오해한 잘못이 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 원심의 '사실 적시 아님' 판단 수긍만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s75] 원문: "명예훼손죄에서의 사실 적시에 관한 법리를 오해한 잘못이 없다" -/
  a1 : ¬ w.factStated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    factStated := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2017Do18697
