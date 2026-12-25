import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1989-07-11 선고 88누6320 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-07-11_88누6320.md` (sha256 `1eb7515ead36bd9d…`).
문장 대장: `docs/cit19/ledger/88누6320.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C88Nu6320

namespace I2

/-!
## 쟁점 88누6320-2 — hold-out(사후 검증)

법원의 결론: 손금에 산입한다
[s17] 원문: "명성관광주식회사의 사업과도 직접적인 관련이 있다고 보아야 할 것이다"

**미증명** (rule_gap): 다툼은 광고비가 자기 사업과 직접 관련이 있는가 하나다. 건축허가 전의 준비 중 광고를 관련 있다고 보는 일반 법리는 없고 이 사건 적용뿐이어서, 그 판단을 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "각 일간신문에 콘도미니엄 분양을 위한 광고를 게재하고 지출한 광고비" -/
  f1 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Deduction.Cases.C88Nu6320
