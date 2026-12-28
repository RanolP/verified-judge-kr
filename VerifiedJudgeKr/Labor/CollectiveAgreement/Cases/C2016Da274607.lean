import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2019-07-25 선고 2016다274607 (단체교섭의무부존재확인등)

원문: precedent-kr `민사/대법원/대법원_2019-07-25_2016다274607.md` (sha256 `c42eefa1b0f84991…`).
문장 대장: `docs/cba32/ledger/2016다274607.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2016Da274607

namespace I1

/-!
## 쟁점 2016다274607-1 — 검증용(사후 검증)

법원의 결론: 단일화 절차 없이 기존의 단체교섭을 계속할 수 있다
[s21] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 단체교섭, 증명책임, 소송물에 관한 법리를 오해하거나 판단을 누락하는 등으로 판결에 영향을 미친 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2011. 7. 1. 당시 교섭 중이던 피고" -/
  f1 : ∃ a, w.talksFrom = some a ∧ a ≤ 20110701
  /-- [s14] 원문: "2011. 7. 1. 당시 교섭 중이던 피고" -/
  f2 : ∃ b, w.talksThrough = some b ∧ 20110701 ≤ b

theorem holding (w : World) (hf : Findings w) : TalksKept w := by
  obtain ⟨a, ha1, ha2⟩ := hf.f1
  obtain ⟨b, hb1, hb2⟩ := hf.f2
  exact ⟨a, b, ha1, hb1, ha2, hb2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    talksFrom := some 20110701
    talksThrough := some 20110701 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2016Da274607
