import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1984-02-28 선고 83도2783 (뇌물수수)

원문: precedent-kr `형사/대법원/대법원_1984-02-28_83도2783.md` (sha256 `0694b0c9841b666f…`).
문장 대장: `docs/confisc48/ledger/83도2783.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C83Do2783

namespace I1

/-!
## 쟁점 83도2783-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s13] 원문: "이 점을 간과한 채 추징을 명한 제1심판결을 그대로 유지한 원심판결은"

이 판결이 스스로 세운 법리로 증명함: returned_same
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "형법 제134조 후단에 의하여 피고인으로부터 그 가액을 추징한다는 취지로 판시하고 있는바" -/
  f1 : w.basis = .bribe134
  /-- [s10] 원문: "피고인에 대한 그 판시와 같은 뇌물수수 범죄사실이 적법히 인정되므로" -/
  f2 : w.side = some .taker
  /-- [s20] 원문: "이 사건 뇌물을 제공자에게 반환한 점" -/
  f3 : w.flow = some .returnedSame ∨ w.flow = some .returnedEquivalent
  /-- [s12] 원문: "피고인이 수수한 위 금원을 소비하였다고 볼 아무런 자료를 발견할 수 없다" -/
  f4 : w.flow ≠ some .returnedEquivalent

theorem holding (w : World) (hf : Findings w) : ¬ Collectible w := by
  have h : w.flow = some .returnedSame := hf.f3.resolve_right hf.f4
  simp [Collectible, Attributed, TakerKeeps, hf.f1, hf.f2, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    side := some .taker
    flow := some .returnedSame }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C83Do2783
