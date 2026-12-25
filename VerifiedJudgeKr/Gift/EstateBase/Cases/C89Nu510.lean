import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1989-09-12 선고 89누510 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-09-12_89누510.md` (sha256 `b1c5c66f47eb2ba6…`).
문장 대장: `docs/inh13/ledger/89누510.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C89Nu510

namespace I1

/-!
## 쟁점 89누510-1 — hold-out(사후 검증)

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s11] 원문: "위 금액을 상속세과세가액에 산입하여 한 이 사건 과세처분이 적법하다고 판시하고 있는 바, 기록에 의하여 살펴보면 원심의 위와 같은 조치는 정당하고"

**미증명** (no_facts): 판결문에 상속개시일도 쟁점 조문의 "제n호로 개정되기 전의 것" 표기도 없어 적용할 판(Old0 등)을 정할 수 없다. 1년 이내에 부담한 채무의 합계액(amt1y)은 정확한 값이 없다. s11의 산입액 109,041,373원은 '채무 중' 일부라 하한(∃ n, w.amt1y = some n ∧ 109041373 ≤ n)만 말할 수 있고, 하한을 적어도 판이 정해지지 않아 결론은 같다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피상속인 한금석이 상속개시 1년 이내에 부담한 채무" -/
  f1 : w.source = .borrowing
  /-- [s11] 원문: "피상속인 한금석이 상속개시 1년 이내에 부담한 채무" -/
  f2 : w.actTiming = .within 1

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "채무변제에 각 사용하였다고 주장하면서 내세우는 갑제3호증의 1, 2, 3, 갑제4호증의 1, 2와 증인 김병곤, 신성의의 각 증언은 이를 믿지 아니하고 달리 아무런 증거가 없다는 이유로" -/
  a1 : w.usageUnclear

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ActWithin w w.actTiming 1 ∧ w.usageUnclear := by
  exact ⟨by simp [ActWithin, hf.f2], ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    source := .borrowing
    actTiming := .within 1
    usageUnclear := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C89Nu510
