import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1988-03-22 선고 87누737 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-03-22_87누737.md` (sha256 `7e6fbfcf9edb79cb…`).
문장 대장: `docs/cit19/ledger/87누737.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C87Nu737

namespace I1

/-!
## 쟁점 87누737-1 — hold-out(사후 검증)

법원의 결론: 손금에 산입한다
[s11] 원문: "원고가 주채무자나 다른 연대보증인들에 대하여 그 변제금원에 대한 구상권을 행사할 수 없는 상태에 있었다면 원고의 위 구상채권은 회수할 수 없는 채권으로서 원고에게 귀속된 손비의 금액으로 보아 손금에 산입함이 상당하다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: guarantee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 위 보증계약에 따라 1984.9.30 대한보험주식회사에 동 금액 중 금 5,000,000원을 변제하여 주었는 바" -/
  f1 : w.guaranteePaid = true
  /-- [s9] 원문: "그 보증채무이행 당시 주채무자인 위 신화제작소나 연대보증인인 남양신화기전주식회사는 이미 도산하였고" -/
  f2 : w.principalNoRecourse = true
  /-- [s9] 원문: "연대보증인인 이춘섭, 백용기 등은 행방물명이었으며 위 주채무자나 연대보증인들에게는 집행할 만한 재산이 없는 등 자력이 전혀 없어" -/
  f3 : w.noCosuretyClaim = true
  /-- [s9] 원문: "1984.9.30 대한보험주식회사에" -/
  f4 : w.oldLaw = true
  /-- [s12] 원문: "피고가 원고의 위 변제금액에 대하여 손금 부인하고" -/
  f5 : w.writeOff = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "업무나 거래행위와 무관한 것이어서 손비로 될 수 없다는 논지는 이유없다" -/
  a1 : ¬ w.unrelatedGuarantee

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deductible w := by
  exact .guaranteeLoss (Or.inl hf.f4) hf.f5 hf.f1 hf.f2 hf.f3 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    guaranteePaid := true
    principalNoRecourse := true
    noCosuretyClaim := true
    unrelatedGuarantee := False
    oldLaw := true
    writeOff := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C87Nu737
