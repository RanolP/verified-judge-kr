import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2017-10-26 선고 2017두51310 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-10-26_2017두51310.md` (sha256 `ba38435ce0abded2…`).
문장 대장: `docs/cit19/ledger/2017두51310.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2017Du51310

namespace I1

/-!
## 쟁점 2017두51310-1 — 검증용(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s16] 원문: "원고가 동종 업체들에게 지출한 이 사건 지급금은 독점규제 및 공정거래에 관한 법률 제19조 제1항 제8호에 위반하여 다른 사업자와 공동으로 부당하게 입찰에서의 자유로운 경쟁을 제한하기 위하여 지출된 담합금에 해당하므로 그 지출 자체가 사회질서에 반하는 것으로서 법인세법 제19조 제2항에서 말하는 ‘일반적으로 용인되는 통상적인 비용이나 수익과 직접 관련된 비용’에 해당한다고 볼 수 없고, 따라서 이를 손금에 산입할 수 없다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: bid_rigging
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "낙찰예정 업체가 나머지 업체들에게 공사대금의 일부를 담합사례금으로 분배하는 대신" -/
  f1 : w.bidRiggingPayoff = true

theorem holding (w : World) (hf : Findings w) : NotDeductible w := by
  exact .bidRigging hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bidRiggingPayoff := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2017Du51310
