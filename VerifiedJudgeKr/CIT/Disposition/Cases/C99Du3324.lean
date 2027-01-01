import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2001-09-14 선고 99두3324 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-09-14_99두3324.md` (sha256 `3915697e6f923155…`).
문장 대장: `docs/cit67/ledger/99두3324.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C99Du3324

namespace I2

/-!
## 쟁점 99두3324-2 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s15] 원문: "위 금원은 소외인의 근로소득에 해당되어 원고들에게 원천징수의무가 성립한다고 할 것이고"

이 판결이 스스로 세운 법리로 증명함: actual_attribution, recovery_irrelevant
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고들의 대주주이자 실질적인 경영자인 소외인" -/
  f1 : w.position = some .unregisteredManager
  /-- [s15] 원문: "실질적인 경영자인 소외인" -/
  f2 : w.performed = some true
  /-- [s15] 원문: "그 판시와 같은 금원을 횡령하여 그에게 귀속시킨 사실" -/
  f3 : w.gain = some .misappropriated

theorem holding (w : World) (hf : Findings w) : ¬ ActualExempt w → ActualChargeable w := by
  refine fun h => ⟨Or.inr (Or.inr (Or.inr (Or.inr ⟨hf.f1, hf.f2⟩))), Or.inr ⟨hf.f3, ?_⟩, h⟩
  simp [EmployeeRetention, RealManager, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .unregisteredManager
    performed := some true
    gain := some .misappropriated }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 99두3324-3 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s19] 원문: "같은 취지의 원심판결은 정당하고"

이 판결이 스스로 세운 법리로 증명함: manager_misappropriation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고들의 대주주이자 실질적인 경영자인 소외인" -/
  f1 : w.position = some .unregisteredManager
  /-- [s15] 원문: "실질적인 경영자인 소외인" -/
  f2 : w.performed = some true
  /-- [s15] 원문: "그 판시와 같은 금원을 횡령하여 그에게 귀속시킨 사실" -/
  f3 : w.gain = some .misappropriated
  /-- [s11] 원문: "익금에 산입한 후 소외인에게 상여로 귀속된 것으로 의제하는 한편" -/
  f4 : w.disposed = some .bonus
  /-- [s11] 원문: "개정 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제32조 제5항" -/
  f5 : w.lawBefore = some 5581

theorem holding (w : World) (hf : Findings w) : w.specialShown ≠ some true → Chargeable w ∧ ¬ Voided w := by
  refine fun hs => ⟨Or.inr ⟨?_, Or.inl ⟨hf.f4, Or.inl ⟨?_, ?_⟩⟩⟩, fun ⟨_, n, hn, h⟩ => by rw [hf.f5, Option.some.injEq] at hn; omega⟩
  · simp [Outflowed, EmployeeRetention, RealManager, Insider, hf.f1, hf.f2, hf.f3, hs]
  · simp [Insider, hf.f1, hf.f2]
  · simp [Received, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .unregisteredManager
    performed := some true
    gain := some .misappropriated
    disposed := some .bonus
    lawBefore := some 5581 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Disposition.Cases.C99Du3324
