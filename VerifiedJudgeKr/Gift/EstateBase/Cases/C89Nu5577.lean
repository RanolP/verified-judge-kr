import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1989-12-26 선고 89누5577 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-12-26_89누5577.md` (sha256 `cb7066064af07cc0…`).
문장 대장: `docs/inh13/ledger/89누5577.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C89Nu5577

namespace I1

/-!
## 쟁점 89누5577-1 — hold-out(사후 검증)

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s13] 원문: "위 금 80,000,000원의 용도는 불명하다고 판시하였는바, 기록에 비추어 살펴보아도 원심의 증거취사와 위 사실인정을 옳고, 그 과정에 소론과 같은 채증법칙위배가 있다 할 수 없으니 이 점에 관한 논지도 이유없다"

**미증명** (no_facts): 판결문에 상속개시일도 쟁점 조문의 "제n호로 개정되기 전의 것" 표기도 없어 적용할 판(Old0 등)을 정할 수 없다. 처분 시기(상속개시 전 1년 이내인지)와 처분가액 합계를 말하는 문장도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "소외 망 임인섭이 생전처분한 이 사건 부동산의 매매대금" -/
  f1 : w.source = .disposal

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "위 금 80,000,000원의 용도는 불명하다고 판시하였는바, 기록에 비추어 살펴보아도 원심의 증거취사와 위 사실인정을 옳고" -/
  a1 : w.usageUnclear
  /-- [s13] 원문: "위 금 80,000,000원의 용도는 불명하다고 판시하였는바, 기록에 비추어 살펴보아도 원심의 증거취사와 위 사실인정을 옳고" -/
  a2 : w.unexplained 80000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    source := .disposal
    usageUnclear := True
    unexplained := fun u => u = 80000000 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C89Nu5577
