import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1998-12-23 선고 97누11812 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-12-23_97누11812.md` (sha256 `7a558092a2c8e89a…`).
문장 대장: `docs/cit28/ledger/97누11812.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C97Nu11812

namespace I2

/-!
## 쟁점 97누11812-2 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s13] 원문: "콜머니 자금은 이러한 수신자금에 해당하지 아니할 뿐만 아니라"

이 판결이 스스로 세운 법리로 증명함: deposit_funds
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "금융기관 상호 간에 이루어지는 초단기 거래자금인 이른바 콜머니 자금" -/
  f1 : w.lender = some .institution

theorem holding (w : World) (hf : Findings w) : ¬ DepositFunds w := by
  intro h
  unfold DepositFunds at h
  rw [hf.f1] at h
  cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lender := some .institution }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Interest.Cases.C97Nu11812
