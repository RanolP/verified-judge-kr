import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1999-03-09 선고 98도4313 (변호사법위반)

원문: precedent-kr `형사/대법원/대법원_1999-03-09_98도4313.md` (sha256 `5b2dd864a81c23db…`).
문장 대장: `docs/confisc48/ledger/98도4313.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C98Do4313

namespace I1

/-!
## 쟁점 98도4313-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s17] 원문: "헌금 형식으로 교부한 금 150,000,000원 상당액은 이를 추징할 수 없다 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "변호사법 제94조의 몰수와 추징에 대한 법리를 오해하여" -/
  f1 : w.basis = .attorney116
  /-- [s16] 원문: "위 금 150,000,000원은 공소외 1이 피고인을 거치지 아니하고, 또한 피고인의 이름이 아니라 공소외 1 자신의 이름으로 직접 ○○○○교회에 교부한 것임이 뚜렷하고" -/
  f2 : w.flow ≠ some .toDefendant ∧ w.flow ≠ some .spentOwn ∧ w.flow ≠ some .cost ∧ w.flow ≠ some .returnedEquivalent ∧ w.flow ≠ some .wage
  /-- [s16] 원문: "공소외 1이 피고인을 거치지 아니하고" -/
  f3 : w.side ≠ some .giver

theorem holding (w : World) (hf : Findings w) : ¬ Collectible w := by
  intro c
  have h := c.2.2.2.2.1
  obtain ⟨h1, h2, h3, h4, h5⟩ := hf.f2
  have h6 := hf.f3
  cases hs : w.side with
  | none => simp [Attributed, hf.f1, hs] at h
  | some s =>
    cases s with
    | giver => exact h6 hs
    | taker =>
      cases hF : w.flow with
      | none => simp [Attributed, TakerKeeps, hf.f1, hs, hF] at h
      | some x => cases x <;> simp [Attributed, TakerKeeps, hf.f1, hs, hF] at h <;> simp_all

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .attorney116
    side := some .taker }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C98Do4313
