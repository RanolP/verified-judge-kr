import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2026-05-14 선고 2026두30158 (법인세부과처분등취소청구[여신금융기관이 대부중개업자에게 구 대부업법상 대부중개수수료 상한제를 위반하여 지급한 중개수수료의 손금 산입 여부가 문제 된 사건])

원문: precedent-kr `세무/대법원/대법원_2026-05-14_2026두30158.md` (sha256 `c90a32f49a1e8edc…`).
문장 대장: `docs/cit19/ledger/2026두30158.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2026Du30158

namespace I1

/-!
## 쟁점 2026두30158-1 — 검증용(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s25] 원문: "원심판결 이유를 관련 규정 및 법리에 비추어 살펴보면, 원심의 판단에 재고금융수수료의 범위, 법인세법상 위법비용의 손금산입 등에 관한 법리오해 또는 판례 위반, 이유모순의 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: broker_fee
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "일정 비율을 초과한 부분은 대부중개수수료 상한을 초과하여 지급된 중개수수료에 해당한다" -/
  a1 : w.overCapBrokerFee

theorem holding (w : World) (ha : Assessments w) : NotDeductible w := by
  exact .brokerFee ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    overCapBrokerFee := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2026Du30158
