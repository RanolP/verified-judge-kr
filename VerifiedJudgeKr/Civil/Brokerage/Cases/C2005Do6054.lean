import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2006-09-22 선고 2005도6054 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_2006-09-22_2005도6054.md` (sha256 `9e43059fee5efb3b…`).
문장 대장: `docs/broker33/ledger/2005도6054.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2005Do6054

namespace I1

/-!
## 쟁점 2005도6054-1 — 보정용

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s11] 원문: "피고인이 구법에서 정한 한도를 초과하여 중개수수료를 지급받았다고 단정할 수 없고"

**미증명** (vocab_gap): 사례금 1,700만 원에 토지·임차권의 수수료와 권리금·시설비의 수수료가 섞여 한도 적용을 받는 금액을 특정할 수 없다는 점이 이유인데, 규칙은 이를 feeReceived를 비워 두는 것으로만 나타내므로 부정 결론을 끌어낼 명제로 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "한도를 초과하여 중개수수료를 지급받았다" -/
  f1 : w.charge = some .overFee
  /-- [s11] 원문: "교환계약을 중개하고" -/
  f2 : w.dealRole = some .intermediary
  /-- [s11] 원문: "그 사례 명목으로 1,700만 원을 수령하였다" -/
  f3 : w.feeActuallyReceived = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .overFee
    dealRole := some .intermediary
    feeActuallyReceived := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005도6054-2 — 보정용

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s10] 원문: "중개수수료의 한도액 역시 이러한 거래대상의 중개행위에는 적용되지 아니한다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: goodwill
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "한도를 초과하여 중개수수료를 지급받았다" -/
  f1 : w.charge = some .overFee
  /-- [s11] 원문: "멀티아카페의 임차권 및 권리금, 시설비의 교환계약을 중개하고" -/
  f2 : w.object = some .goodwill

theorem holding (w : World) (hf : Findings w) : ¬ Violation w := by
  simp only [Violation, hf.f1]
  intro h
  exact not_objectOk_of w hf.f2 (by simp [Obj.Covered]) h.2.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .overFee
    object := some .goodwill }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2005Do6054
