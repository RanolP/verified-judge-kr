import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1998-04-24 선고 97누3651 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-04-24_97누3651.md` (sha256 `8f5f5b8f9af9b652…`).
문장 대장: `docs/inh13/ledger/97누3651.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C97Nu3651

namespace I1

/-!
## 쟁점 97누3651-1 — hold-out(사후 검증)

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s9] 원문: "상속세과세가액에 산입되어야 한다고 판단하였는바, 기록과 앞서 본 법리에 비추어 살펴보면 원심의 위와 같은 인정·판단은 정당하고"

**미증명** (no_facts): 기간·금액 기준(ThresholdMet)을 채울 사실이 없다. 판결문에 상속개시일, 부동산 처분일, 처분금액이 적혀 있지 않다. 용도가 명백하지 않다는 판단(a1)만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 부동산의 처분대금" -/
  f1 : w.source = .disposal

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그 용도가 객관적으로 명백한 경우에 해당한다고 보기 어려우므로 상속세과세가액에 산입되어야 한다고 판단하였는바, 기록과 앞서 본 법리에 비추어 살펴보면 원심의 위와 같은 인정·판단은 정당하고" -/
  a1 : w.usageUnclear

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    source := .disposal
    usageUnclear := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97누3651-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "원심은 위 비용이 상속세법 제4조 제1항 제2호 소정의 장례비용으로서 공제되어야 한다는 원고들의 주장에 관하여 심리·판단하지 아니한 잘못으로 판결 결과에 영향을 미친 위법을 저질렀다 할 것이다"

**미증명** (court_undetermined): 원심이 장례비용 공제 주장을 판단하지 않았다는 이유(판단유탈)로 파기환송했다. 대법원은 24,800,000원이 합리적인 범위 안의 장례비용인지(funeralInScope), 공제되는지 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1993. 12. 31. 법률 제4662호로 개정되기 전의 것) 제4조 제1항 제2호" -/
  f1 : w.lawBefore = some 4662
  /-- [s13] 원문: "위 망인의 묘지구입 및 조경비용, 석물설치비용으로 금 24,800,000원이 지출된 사실을 인정한 다음" -/
  f2 : w.item = .funeral
  /-- [s13] 원문: "위 망인의 묘지구입 및 조경비용, 석물설치비용으로 금 24,800,000원이 지출된 사실을 인정한 다음" -/
  f3 : w.owed = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4662
    item := .funeral
    owed := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.EstateBase.Cases.C97Nu3651
