import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2016-07-29 선고 2014도16517 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2016-07-29_2014도16517.md` (sha256 `46b4991e132a4948…`).
문장 대장: `docs/copyright/ledger/2014도16517.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2014Do16517

namespace I1

/-!
## 쟁점 2014도16517-1 — 검증용(사후 검증)

법원의 결론: 공동저작 항변 배척
[s26] 원문: "피해자와 위 작가들의 공동저작물로 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: prior_author_intent
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "자신의 창작으로 하나의 완결된 저작물을 만들려는 의사가 있을 뿐이어서" -/
  a1 : w.priorAuthorMeantOwnCompleteWork

theorem holding (w : World) (ha : Assessments w) : NotJointWork w := by
  exact .noJointIntent ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorAuthorMeantOwnCompleteWork := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014도16517-2 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s30] 원문: "같은 취지의 원심판단은 정당하고"

**미증명** (rule_gap): 고의와 정당한 이유다. [s29]의 제반 사정 종합 판단이고 사정의 내용이 일반 요건으로 정해져 있지 않다.
-/

end I2

end VJK.Copyright.Ledger.Cases.C2014Do16517
