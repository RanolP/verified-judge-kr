import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2021-09-30 선고 2016도8040 (저작권법위반방조)

원문: precedent-kr `형사/대법원/대법원_2021-09-30_2016도8040.md` (sha256 `d55fa48973cdfa8b…`).
문장 대장: `docs/copyright/ledger/2016도8040.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2016Do8040

namespace I1

/-!
## 쟁점 2016도8040-1 — 검증용(사후 검증)

법원의 결론: 링크에 의한 방조 성립
[s15] 원문: "공중송신권 침해의 방조에 해당한다"

이 판결이 스스로 세운 법리로 증명함: link_aiding
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "공중송신권 침해행위가 계속되는 중에 그러한 범행을 알면서도" -/
  f2 : w.knewInfringementWhileLinking
  /-- [s13] 원문: "링크를 공중에게 계속적으로 제공하면서 배너 광고를 통해 수익을 얻는" -/
  f3 : w.postedInfringingLinksForProfit

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "공중송신권 침해행위가 계속되는 중에" -/
  a1 : w.principalInfringementOngoing

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : AidingByLink w := by
  exact .commercialLinking ha.a1 hf.f2 hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    principalInfringementOngoing := True
    knewInfringementWhileLinking := True
    postedInfringingLinksForProfit := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2016Do8040
