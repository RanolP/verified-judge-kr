import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2021-11-11 선고 2021다220642 (구상금)

원문: precedent-kr `민사/대법원/대법원_2021-11-11_2021다220642.md` (sha256 `5cb2da47949f1b0b…`).
문장 대장: `docs/tort766/ledger/2021다220642.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2021Da220642

namespace I1

/-!
## 쟁점 2021다220642-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s21] 원문: "별지 내역 기재 제1 내지 제6의 각 보험금 지급으로 인한 손해배상청구권은 불법행위를 한 날부터 10년이 도과하여 시효로 소멸하였다"

이 판결이 스스로 세운 법리로 증명함: paid_loss
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "원고의 선택적 청구 중 불법행위로 인한 손해배상청구" -/
  f1 : w.basis = .tort
  /-- [s15] 원문: "원고는 2018. 12. 3. 피고의 기망으로 인하여 피고에게 별지 내역 기재 보험금을 지급하는 손해를 입었다고 주장하면서 보험금 상당의 손해배상청구 또는 부당이득의 반환을 구하는 이 사건 소를 제기하였다" -/
  f2 : w.claimDate = some 20181203
  /-- [s21] 원문: "별지 내역 기재 제1 내지 제6의 각 보험금은 이 사건 소 제기일로부터 역산하였을 때 10년 이전에 지급된 것이어서" -/
  f3 : ∃ p, w.paidLossOn = some p ∧ ∀ c, w.claimDate = some c → addYears p 10 < c

theorem holding (w : World) (hf : Findings w) : RealizedLapsed w := by
  obtain ⟨p, hp, h⟩ := hf.f3
  exact realized_lapsed_of_ten w p 20181203 hf.f1 (.paid hp) hf.f2 (h _ hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20181203
    paidLossOn := some 20080201 }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, ⟨20080201, rfl, ?_⟩⟩
  intro c hc
  simp [model, World.base] at hc
  subst hc
  decide

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021다220642-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s26] 원문: "불법행위로 인한 손해배상채권에 상법상 단기소멸시효를 적용할 것은 아니어서 이 부분 주장이 배척될 경우임이 분명하므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "원고의 선택적 청구 중 불법행위로 인한 손해배상청구" -/
  f1 : w.basis = .tort

theorem holding (w : World) (hf : Findings w) : ¬ CommercialMayApply w := by
  exact fun h => h hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := none }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2021Da220642
