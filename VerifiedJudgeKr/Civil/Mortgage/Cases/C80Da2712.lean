import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1981-11-10 선고 80다2712 (가등기말소등기)

원문: precedent-kr `민사/대법원/대법원_1981-11-10_80다2712.md` (sha256 `2be29cd4a2bd33ca…`).
문장 대장: `docs/mort360/ledger/80다2712.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C80Da2712

namespace I1

/-!
## 쟁점 80다2712-1 — hold-out(사후 검증)

법원의 결론: 근저당권의 소멸(말소)을 구할 수 없다
[s14] 원문: "채무자 겸 근저당권설정자인 원고로서는 피담보채권에 미달하는 위 금액의 변제공탁으로는 이 사건 근저당권설정등기나 가등기의 피담보채권이 소멸되었다 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: pay_all
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "채무자 겸 근저당권설정자인 원고" -/
  f1 : w.party = some .debtorSettlor
  /-- [s13] 원문: "당시 피고는 위 동업으로 인하여 합계 금 12,449,222원의 손해를 입은 사실" -/
  f2 : w.debt = some 12449222
  /-- [s13] 원문: "금 4,764,810원 만을 변제공탁한 사실" -/
  f3 : w.paid = some (.amount 4764810)
  /-- [s13] 원문: "채권최고액 금 4,000,000원의 근저당권설정등기" -/
  f4 : w.kind = some .keun
  /-- [s13] 원문: "채권최고액 금 4,000,000원" -/
  f5 : w.maxAmount = some 4000000

theorem holding (w : World) (hf : Findings w) : ¬ Discharged w := by
  exact not_discharged_of_short (q := .debtorSettlor) (p := 4764810) (d := 12449222) hf.f1 (by simp [LimitedToMax]) hf.f3 hf.f2 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    party := some .debtorSettlor
    debt := some 12449222
    paid := some (.amount 4764810)
    maxAmount := some 4000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C80Da2712
