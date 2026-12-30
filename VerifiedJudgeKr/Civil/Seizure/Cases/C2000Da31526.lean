import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2000-10-06 선고 2000다31526 (전부금)

원문: precedent-kr `민사/대법원/대법원_2000-10-06_2000다31526.md` (sha256 `98cc00f0f7934e66…`).
문장 대장: `docs/seiz246/ledger/2000다31526.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2000Da31526

namespace I1

/-!
## 쟁점 2000다31526-1 — 검증용(사후 검증)

법원의 결론: 전부명령은 효력이 있다(판결이 판단한 무효 사유가 서지 않는다)
[s10] 원문: "이 사건 전부명령의 효력에는 아무런 영향을 미칠 수 없다고 하여 이를 배척하고 있는바, 위에서 본 법리와 기록에 비추어 살펴보면 원심의 위와 같은 사실인정과 판단은 모두 정당하다"

**미증명** (no_facts): 법원은 다른 채권가압류의 존재를 인정하지 않고 "설사 … 있었다고 하여도" 전부명령의 효력에 영향이 없다고 가정해 판단했다. 다른 집행에 관한 인정사실이 없어 NoOverlap이 요구하는 집행 목록을 옮길 수 없고, 그래서 Stands가 서지 않는다. 본문 요건과, 송달 뒤의 집행은 어떤 것이든 송달 당시 살아 있는 압류가 아니라는 것(법원의 가정 판단)은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "압류 및 전부명령을 받아, 그 결정이 1995. 1. 23. 피고에게 송달되고" -/
  f1 : w.order = some .transfer
  /-- [s10] 원문: "그 결정이 1995. 1. 23. 피고에게 송달되고" -/
  f2 : w.servedOn = some 19950123
  /-- [s10] 원문: "그 무렵 확정되었으며" -/
  f3 : w.final = some true
  /-- [s10] 원문: "위 매매계약이 해제되는 경우 소외 회사가 피고에 대하여 가지는 매매대금 반환청구권 중 청구금액 금 250,000,000원 상당에 관하여 압류 및 전부명령을 받아" -/
  f4 : w.claim = some .conditional
  /-- [s10] 원문: "매매계약 해제 당시에는 압류의 경합이 발생하여 이 사건 전부명령은 무효로 되었다는 주장에 대하여" -/
  f5 : w.objections = [.overlap]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.rectified = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Perfected w ∧ ∀ r : Rival, r.timing = some .after → r.live w = some false := by
  refine ⟨⟨hf.f1, Or.inl ⟨19950123, by simp [serviceDate, hf.f6, hf.f2]⟩, Or.inl hf.f3, Or.inr (Or.inl hf.f4)⟩, ?_⟩
  intro r hr
  simp [Rival.live, Rival.arrived, hr]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    servedOn := some 19950123
    final := some true
    claim := some .conditional
    objections := [.overlap] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2000Da31526
