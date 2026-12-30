import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1988-12-06 선고 88도1406 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1988-12-06_88도1406.md` (sha256 `7c2755f9e4f407bf…`).
문장 대장: `docs/badcheck2/ledger/88도1406.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C88Do1406

namespace I1

/-!
## 쟁점 88도1406-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s7] 원문: "피고인에게 일단 발생한 형사책임이 그것으로 인하여 소멸한다고 할 수는 없다("

**미증명** (no_facts): 발행할 때 지급되지 않으리라고 예견했다는 인정·판단 구절이 없다. 나머지 요건(행위 당시 법, 주체, 발행, 기간 안의 제시, 예금부족으로 인한 거절)은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "제시기간내에 은행에 제시되었으나 예금부족으로 지급되지 아니한 사실" -/
  f1 : w.charge = .dishonor
  /-- [s6] 원문: "피고인이 1987.8.31.에 수표액면 금 179,734,880원의 당좌수표를 발행하여" -/
  f2 : w.role = some .issuer
  /-- [s6] 원문: "당좌수표를 발행하여" -/
  f3 : w.act = some .delivered
  /-- [s6] 원문: "1987.8.31.에 수표액면 금 179,734,880원의 당좌수표를 발행하여" -/
  f4 : w.actDate = some 19870831
  /-- [s6] 원문: "제시기간내에 은행에 제시되었으나" -/
  f5 : w.withinPeriod = some true
  /-- [s6] 원문: "예금부족으로 지급되지 아니한 사실" -/
  f6 : w.refusal = some .shortFunds
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.faceDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.amountBlank = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.filledOn = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : InForce w ∧ UnpaidCheck w ∧ RefusedForListedCause w := by
  refine ⟨by simp [InForce, ActSince, hf.f1, hf.f4], ⟨by simp [Drawer, hf.f2], hf.f3, ?_, ?_, ?_⟩, Or.inl hf.f6⟩
  · simp [PresentedInTime, hf.f7, hf.f5]
  · simp [FillExpired, hf.f9]
  · simp [OverAuthority, hf.f8]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .issuer
    act := some .delivered
    actDate := some 19870831
    withinPeriod := some true
    refusal := some .shortFunds }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C88Do1406
