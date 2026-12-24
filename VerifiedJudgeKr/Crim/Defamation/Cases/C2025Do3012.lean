import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2026-05-08 선고 2025도3012 (모욕[모욕죄의 구성요건 해당 여부가 문제 된 사건])

원문: precedent-kr `형사/대법원/대법원_2026-05-08_2025도3012.md` (sha256 `212aaf0f7e87c094…`).
문장 대장: `docs/defamation/ledger/2025도3012.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2025Do3012

namespace I1

/-!
## 쟁점 2025도3012-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s23] 원문: "위와 같은 사실과 함께 기록에 의하여 인정되는 피고인과 피해자의 관계, 이 사건 발언에 이르게 된 경위, 전체적인 맥락과 표현 방법 및 의미와 정도 등을 앞서 본 법리에 비추어 살펴보면, 이 사건 발언은 피해자의 반말 사용에 대한 불편한 감정을 다소 거칠게 표현한 것에 불과할 뿐, 객관적으로 피해자의 인격적 가치에 대한 사회적 평가를 저하시킬 만한 모욕행위에 해당한다고 보이지 않는다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '모욕' 해당 여부 판단만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "객관적으로 피해자의 인격적 가치에 대한 사회적 평가를 저하시킬 만한 모욕행위에 해당한다고 보이지 않는다" -/
  a1 : ¬ w.insulting

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    insulting := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2025Do3012
