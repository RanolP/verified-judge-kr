import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1992-07-28 선고 92도700 (관세법위반)

원문: precedent-kr `형사/대법원/대법원_1992-07-28_92도700.md` (sha256 `ec2267851b2034ba…`).
문장 대장: `docs/confisc48/ledger/92도700.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C92Do700

namespace I1

/-!
## 쟁점 92도700-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s30] 원문: "그 바이올린의 시가를 추징한 것은 추징의 법리를 오해하여 판결에 영향을 미친 위법을 범한 것이라 할 것이고"

이 판결이 스스로 세운 법리로 증명함: adjunct_uncharged
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "원심이 공소가 제기된 바 없는 위 1983. 1. 30.자 바이올린 밀반입의 사실을 인정하여" -/
  a1 : w.crimeFact = some .uncharged

theorem holding (w : World) (ha : Assessments w) : ¬ Collectible w := by
  apply not_collectible_of_nexus
  simp [NexusOk, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    crimeFact := some .uncharged }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C92Do700
