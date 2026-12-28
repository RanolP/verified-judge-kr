import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1986-10-28 선고 86도1083 (뇌물수수)

원문: precedent-kr `형사/대법원/대법원_1986-10-28_86도1083.md` (sha256 `ccdfe52271249c53…`).
문장 대장: `docs/confisc48/ledger/86도1083.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C86Do1083

namespace I1

/-!
## 쟁점 86도1083-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s9] 원문: "수수한 금원상당의 추징을 선고하였음은 정당하다"

**미증명** (no_facts): 받은 금액이 판결문 어디에도 없어 quantifiable = some true의 구절이 없다. 소비와 반환도 "소비하고난 후에 그 금액상당을 반환하였다 하더라도"라는 양보절로만 나와, 이 법원이 인정한 사실인지 상고이유를 가정한 것인지 분명하지 않다(state, flow).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "형법 제134조" -/
  f1 : w.basis = .bribe134
  /-- [s9] 원문: "피고인이 위의 범행에 의하여 수수한 금원" -/
  f2 : w.asset = some .tangible
  /-- [s9] 원문: "피고인이 위의 범행에 의하여 수수한 금원" -/
  f3 : w.link = some .bribeTaken
  /-- [s9] 원문: "피고인이 위의 범행에 의하여 수수한 금원" -/
  f4 : w.side = some .taker
  /-- [s9] 원문: "피고인에 대하여 자격정지 1년형의 선고를 유예하면서" -/
  f5 : w.crimeFact = some .suspended
  /-- [s9] 원문: "피고인에 대하여 자격정지 1년형의 선고를 유예하면서" -/
  f6 : w.mainSuspended = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    asset := some .tangible
    link := some .bribeTaken
    side := some .taker
    crimeFact := some .suspended
    mainSuspended := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C86Do1083
