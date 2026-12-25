import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2026-08-12 선고 2022두42020 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-08-12_2022두42020.md` (sha256 `fa64cbec17b429a7…`).
문장 대장: `docs/cit19/ledger/2022두42020.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2022Du42020

namespace I1

/-!
## 쟁점 2022두42020-1 — 검증용(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s27] 원문: "원심판결 이유를 앞서 본 규정과 법리 및 원심이 적법하게 채택하여 조사한 증거 등에 비추어 살펴보면, 원심의 이러한 판단은 정당하고, 거기에 상고이유 주장과 같이 이 사건 성과급의 손금성 판단, 증명책임 등에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: fraud_bonus
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "원고 대표이사 등의 주도로 분식회계가 저질러졌다" -/
  f1 : w.accountingFraudByHead = true
  /-- [s23] 원문: "당기순이익이 발생한 것처럼 가장하여 임원들에게 성과급을 지급하였고" -/
  f2 : w.bonusOnFraud = true
  /-- [s18] 원문: "임원들에게 성과급을 지급하였다는 범죄사실로 「특정경제범죄 가중처벌 등에 관한 법률」 위반(배임)죄로 처벌받은 사실" -/
  f3 : w.bonusBreachOfTrust = true

theorem holding (w : World) (hf : Findings w) : NotDeductible w := by
  exact .fraudBonus hf.f1 hf.f2 hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accountingFraudByHead := true
    bonusOnFraud := true
    bonusBreachOfTrust := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I4

/-!
## 쟁점 2022두42020-4 — 검증용(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s41] 원문: "원심판결 이유를 관련 규정과 법리 및 원심이 적법하게 채택하여 조사한 증거 등에 비추어 살펴보면, 원심의 이러한 판단은 정당하다"

**미증명** (rule_gap): 업무 활동이 확인되지 않고 위촉·보수 기준이 없다는 사정을 손비 요건 불충족으로 잇는 규칙이 없다. '손금의 요건을 갖추었다고 볼 근거가 없다'를 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s40] 원문: "고문들에게 정기적으로 거액의 고문료를 지급하여 온" -/
  f1 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.CIT.Deduction.Cases.C2022Du42020
