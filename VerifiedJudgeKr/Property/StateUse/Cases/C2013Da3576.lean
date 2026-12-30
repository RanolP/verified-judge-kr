import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2014-09-04 선고 2013다3576 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2014-09-04_2013다3576.md` (sha256 `ff049c2f3f46765e…`).
문장 대장: `docs/stateprop72/ledger/2013다3576.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2013Da3576

namespace I1

/-!
## 쟁점 2013다3576-1 — 검증용(사후 검증)

법원의 결론: 변상금의 부과·징수권을 행사한 것으로는 시효가 중단되지 않는다
[s18] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: surcharge_no_interrupt_civil
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고의 피고에 대한 부당이득반환청구권" -/
  f1 : w.claim = some .ownerUnjust
  /-- [s17] 원문: "원고가 2007. 2. 28.과 2007. 5. 18.에 피고에게 이 사건 각 부동산을 무단으로 점유·사용하고 있음을 이유로 국유재산법에 근거하여 변상금 부과처분을 하였더라도" -/
  f2 : (⟨.paymentNotice, .surcharge, 20070228, none⟩ : Interrupt) ∈ w.interrupts ∧ (⟨.paymentNotice, .surcharge, 20070518, none⟩ : Interrupt) ∈ w.interrupts

theorem holding (w : World) (hf : Findings w) : NoInterruption w := by
  refine ⟨⟨_, hf.f2.1, rfl⟩, fun i hr h => ?_⟩
  have h1 := h.1
  rw [hf.f1, hr] at h1
  simp at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := some .ownerUnjust
    interrupts := [⟨.paymentNotice, .surcharge, 20070228, none⟩, ⟨.paymentNotice, .surcharge, 20070518, none⟩] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2013Da3576
