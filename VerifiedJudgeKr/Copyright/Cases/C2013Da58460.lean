import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2015-06-24 선고 2013다58460 (저작자확인·부당이득반환)

원문: precedent-kr `민사/대법원/대법원_2015-06-24_2013다58460_58477.md` (sha256 `331b9179fe97aff7…`).
문장 대장: `docs/copyright/ledger/2013다58460.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2013Da58460

namespace I1

/-!
## 쟁점 2013다58460-1 — 검증용(사후 검증)

법원의 결론: 공동저작물이 아님(결합저작물)
[s12] 원문: "공동저작물이 아니라고 봄이 타당하다"

이 판결이 스스로 세운 법리로 증명함: separable_contributions
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "가사 부분과 편곡 부분을 각각 분리하여 이용할 수 있으므로" -/
  a1 : ¬ w.contributionsInseparable

theorem holding (w : World) (ha : Assessments w) : NotJointWork w := by
  exact .separable ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    contributionsInseparable := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2013Da58460
