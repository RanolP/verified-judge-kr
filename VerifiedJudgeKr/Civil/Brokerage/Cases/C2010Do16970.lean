import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2011-05-13 선고 2010도16970 (공인중개사의업무및부동산거래신고에관한법률위반·정보통신망이용촉진및정보보호등에관한법률위반·상해·폭행)

원문: precedent-kr `형사/대법원/대법원_2011-05-13_2010도16970.md` (sha256 `0ea50d3af1cff8f5…`).
문장 대장: `docs/broker33/ledger/2010도16970.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2010Do16970

namespace I1

/-!
## 쟁점 2010도16970-1 — 보정용

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s11] 원문: "이러한 원심의 판단에는 공인중개사의 업무 및 부동산 거래신고에 관한 법률 위반죄에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있으므로, 이 부분 상고이유의 주장은 이유 있다"

이 판결이 스스로 세운 법리로 증명함: fee_must_be_paid
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "제48조 제1호, 제9조 제1항을 적용하여" -/
  f1 : w.charge = some .unregistered
  /-- [s10] 원문: "보수를 현실적으로 받지 아니한 상태에서 부동산매매를 알선하기만 한 사실을 인정하면서도" -/
  f2 : w.feeActuallyReceived = some false

theorem holding (w : World) (hf : Findings w) : ¬ Violation w := by
  exact not_violation_of_unpaid w hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .unregistered
    feeActuallyReceived := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2010Do16970
