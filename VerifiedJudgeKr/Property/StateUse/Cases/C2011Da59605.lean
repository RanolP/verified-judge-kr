import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2014-10-15 선고 2011다59605 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2014-10-15_2011다59605.md` (sha256 `ff41abd6b7eab703…`).
문장 대장: `docs/stateprop72/ledger/2011다59605.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2011Da59605

namespace I1

/-!
## 쟁점 2011다59605-1 — 검증용(사후 검증)

법원의 결론: 부당이득액을 법령의 대부료 산출 방법이 아닌 방법으로 정한 것이 그르다
[s12] 원문: "이러한 원심판결에는 국유재산의 무단점유자가 반환하여야 하는 부당이득의 범위에 관한 대법원의 판례에 상반되는 판단을 한 잘못이 있다"

이 판결이 스스로 세운 법리로 증명함: unjust_measure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "국유재산의 무단점유자가 반환하여야 하는 부당이득" -/
  f1 : w.claim = some .ownerUnjust
  /-- [s12] 원문: "국유재산의 무단점유자가 반환하여야 하는 부당이득" -/
  f2 : w.regime = .state
  /-- [s12] 원문: "원심은 피고가 반환하여야 하는 부당이득이 조정대부료 상당액이라고 판단" -/
  f3 : w.measure = some .adjustedFee

theorem holding (w : World) (hf : Findings w) : MeasureWrong w := by
  exact ⟨hf.f2, hf.f1, Or.inl hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := some .ownerUnjust
    measure := some .adjustedFee }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2011Da59605
