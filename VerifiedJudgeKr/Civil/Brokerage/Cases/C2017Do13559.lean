import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2019-07-11 선고 2017도13559 (공인중개사의업무및부동산거래신고에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2019-07-11_2017도13559.md` (sha256 `7e3dfe31f53be345…`).
문장 대장: `docs/broker33/ledger/2017도13559.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2017Do13559

namespace I1

/-!
## 쟁점 2017도13559-1 — 검증용(사후 검증)

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s23] 원문: "피고인이 구 공인중개사법에서 정한 한도를 초과하여 중개수수료를 받았다고 단정할 수 없다"

**미증명** (vocab_gap): 이 거래는 금전채권의 매매와 근저당권의 이전이 함께 이루어진 것이고, 법원은 근저당권 이전 부분의 수수료는 규율대상으로 보면서 그 금액을 특정할 수 없다고 했다. 목적물 전체를 monetaryClaim으로 적으면 이 부분을 빠뜨리게 되고, 금액을 특정할 수 없다는 사실은 전제로 적을 방법이 없다(feeReceived = none은 받을 수 없다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "한도를 초과하여 중개수수료를 받았다고" -/
  f1 : w.charge = some .overFee
  /-- [s20] 원문: "금전채권 매매계약과 함께 근저당권의 이전을 중개하였고" -/
  f2 : w.dealRole = some .intermediary
  /-- [s20] 원문: "사례비로 5,000만 원을 받았다" -/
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

end VJK.Civil.Brokerage.Cases.C2017Do13559
