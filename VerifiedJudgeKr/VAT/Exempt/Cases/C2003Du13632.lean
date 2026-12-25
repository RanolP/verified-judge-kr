import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2005-01-27 선고 2003두13632 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-01-27_2003두13632.md` (sha256 `8ede74afcf2c6f81…`).
문장 대장: `docs/vat26/ledger/2003두13632.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2003Du13632

namespace I2

/-!
## 쟁점 2003두13632-2 — 보정용

법원의 결론: 면세 대상이 아니다
[s12] 원문: "이는 면세대상인 금융용역에 포함되지 아니하고"

이 판결이 스스로 세운 법리로 증명함: housingLotteryFinance
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "주택은행장은 단지 건교부장관의 위탁을 받아 주택복권의 발행업무를 대행하고 그에 따른 수수료를 받는" -/
  a1 : w.activity = .lotteryIssueAgency

theorem holding (w : World) (ha : Assessments w) : ¬ CoreFinance w := by
  simp [CoreFinance, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .lotteryIssueAgency }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2003두13632-3 — 보정용

법원의 결론: 면세 대상이 아니다
[s12] 원문: "면세대상인 ‘복권의 공급’에도 해당하지 아니한다"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "주택은행장은 단지 건교부장관의 위탁을 받아 주택복권의 발행업무를 대행하고 그에 따른 수수료를 받는" -/
  a1 : w.activity = .lotteryIssueAgency

theorem holding (w : World) (ha : Assessments w) : ¬ LotterySupply w := by
  simp [LotterySupply, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .lotteryIssueAgency }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.Exempt.Cases.C2003Du13632
