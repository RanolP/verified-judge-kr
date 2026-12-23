import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1990-02-09 선고 89누6402 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-02-09_89누6402.md` (sha256 `1ba07109016108b3…`).
문장 대장: `docs/inh13/ledger/89누6402.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C89Nu6402

namespace I2

/-!
## 쟁점 89누6402-2 — hold-out(사후 검증)

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s10] 원문: "그 돈 1억 4천만원의 용도는 객관적으로 명백하다고 하기 어렵다"

**미증명** (no_facts): 판결문에 상속개시일도 쟁점 조문의 "제n호로 개정되기 전의 것" 표기도 없어 적용할 판(Old0 등)을 정할 수 없다. 채무를 부담한 시기(상속개시 전 1년 이내인지)를 말하는 문장도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피상속인의 소외 3에 대한 채무금 1억 6천만원" -/
  f1 : w.source = .borrowing

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "그 돈 1억 4천만원의 용도는 객관적으로 명백하다고 하기 어렵다" -/
  a1 : w.usageUnclear
  /-- [s10] 원문: "그 돈 1억 4천만원의 용도는 객관적으로 명백하다고 하기 어렵다" -/
  a2 : w.unexplained 140000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    source := .borrowing
    usageUnclear := True
    unexplained := fun u => u = 140000000 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.EstateBase.Cases.C89Nu6402
