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

법원의 결론: 변상금의 부과·징수권을 행사한 것으로는 시효가 중단되지 않는다
[s15] 원문: "이로써 부당이득반환청구권의 시효가 중단된다고 할 수 없으므로"

**미증명** (no_facts): 변상금 부과를 말하는 구절이 "행사하였다고 하더라도"라는 가정이고, 부과가 있었다는 인정과 날짜가 없다. 변상금에 관한 어떤 중단 사유도 이 부당이득채권의 시효를 끊지 못한다는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고가 구하는 2005. 2. 8.부터 2005. 4. 12.까지의 기간에 대한 부당이득반환청구권" -/
  f1 : w.claim = some .ownerUnjust

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ i : Interrupt, i.right = .surcharge → ¬ Interrupts w i := by
  intro i hr h
  have h1 := h.1
  rw [hf.f1, hr] at h1
  simp at h1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := some .ownerUnjust }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014다44932-2 — 검증용(사후 검증)

법원의 결론: 부당이득액을 법령의 대부료 산출 방법이 아닌 방법으로 정한 것이 그르다
[s19] 원문: "원심은 피고가 반환하여야 하는 부당이득이 조정대부료 상당액이라고 판단하고 이를 기준으로 부당이득금을 산정하였으니, 이러한 원심판결에는 국유재산의 무단점유자가 반환하여야 하는 부당이득의 범위에 관한 법리를 오해하여"

이 판결이 스스로 세운 법리로 증명함: unjust_measure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "국유재산의 무단점유자가 반환하여야 하는 부당이득" -/
  f1 : w.claim = some .ownerUnjust
  /-- [s19] 원문: "국유재산의 무단점유자가 반환하여야 하는 부당이득" -/
  f2 : w.regime = .state
  /-- [s19] 원문: "원심은 피고가 반환하여야 하는 부당이득이 조정대부료 상당액이라고 판단" -/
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

end I2

end VJK.Property.StateUse.Cases.C2014Da44932
