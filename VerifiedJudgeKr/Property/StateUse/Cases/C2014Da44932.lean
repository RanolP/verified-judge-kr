import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2014-10-30 선고 2014다44932 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2014-10-30_2014다44932.md` (sha256 `f0381149a012f607…`).
문장 대장: `docs/stateprop72/ledger/2014다44932.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2014Da44932

namespace I1

/-!
## 쟁점 2014다44932-1 — 검증용(사후 검증)

법원의 결론: 그 행위로는 시효가 중단되지 않는다
[s15] 원문: "이로써 부당이득반환청구권의 시효가 중단된다고 할 수 없으므로"

이 판결이 스스로 세운 법리로 증명함: surcharge_no_interrupt_civil
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고가 구하는 2005. 2. 8.부터 2005. 4. 12.까지의 기간에 대한 부당이득반환청구권" -/
  f1 : w.claim = some .ownerUnjust
  /-- [s15] 원문: "원고가 변상금 부과·징수권을 행사하였다고 하더라도" -/
  f2 : w.interrupts ≠ [] ∧ ∀ i ∈ w.interrupts, i.right = .surcharge

theorem holding (w : World) (hf : Findings w) : NoInterruption w := by
  refine ⟨hf.f2.1, fun i hi h => ?_⟩
  have h1 := h.1
  rw [hf.f1, hf.f2.2 i hi] at h1
  simp at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := some .ownerUnjust
    interrupts := [⟨.paymentNotice, .surcharge, 20100101, 20100101⟩] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014다44932-2 — 검증용(사후 검증)

법원의 결론: 부당이득액을 법령의 대부료 산출 방법이 아닌 방법으로 정한 것이 그르다
[s19] 원문: "원심은 피고가 반환하여야 하는 부당이득이 조정대부료 상당액이라고 판단하고 이를 기준으로 부당이득금을 산정하였으니, 이러한 원심판결에는 국유재산의 무단점유자가 반환하여야 하는 부당이득의 범위에 관한 법리를 오해하여"

**미증명** (vocab_gap): 원심이 쓴 방법은 조정대부료(국유재산법 제33조 제1항의 감액 조정을 거친 대부료)다. Measure에는 법령이 정한 대부료(statutoryFee)와 시가 임료(marketRent)만 있어 옮길 수 없다. marketRent로 적으면 판결문에 없는 사실이 되고, statutoryFee로 적으면 법원과 반대로 MeasureRight가 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "국유재산의 무단점유자가 반환하여야 하는 부당이득" -/
  f1 : w.claim = some .ownerUnjust

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := some .ownerUnjust }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Property.StateUse.Cases.C2014Da44932
