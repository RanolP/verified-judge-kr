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

이 판결이 스스로 세운 법리로 증명함: never_received
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "변호사법 제94조의 몰수와 추징에 대한 법리를 오해하여" -/
  f1 : w.basis = .attorney116
  /-- [s16] 원문: "위 금 150,000,000원은 공소외 1이 피고인을 거치지 아니하고, 또한 피고인의 이름이 아니라 공소외 1 자신의 이름으로 직접 ○○○○교회에 교부한 것임이 뚜렷하고" -/
  f2 : w.flow = some .neverReceived
  /-- [s11] 원문: "공소외 1이 ○○○○교회 또는 피고인에게 제1심이 인정한 금 203,000,000원을 교부한 것은 피고인이 공보처 고위직 공무원들이 취급하는 공소외 1의 사건에 대하여 청탁한다는 명목으로 이루어진 것이라고 인정할 수 있다" -/
  f3 : w.side = some .taker
  /-- [s16] 원문: "사후에 피고인이 ○○○○교회로부터 금 150,000,000원을 건네 받아 보유하게 되었다고 볼 근거가 없다" -/
  f4 : w.laterHeld ≠ some true

theorem holding (w : World) (hf : Findings w) : ¬ Collectible w := by
  simp [Collectible, Attributed, TakerKeeps, hf.f1, hf.f2, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .attorney116
    side := some .taker
    flow := some .neverReceived }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C98Do4313
