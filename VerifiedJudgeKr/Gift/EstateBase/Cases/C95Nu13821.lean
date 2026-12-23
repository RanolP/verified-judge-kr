import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1996-08-23 선고 95누13821 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-08-23_95누13821.md` (sha256 `47cb99602697fc80…`).
문장 대장: `docs/inh13/ledger/95누13821.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C95Nu13821

namespace I1

/-!
## 쟁점 95누13821-1 — hold-out(사후 검증)

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s10] 원문: "소론이 지적하는 점(상속채무가 금 258,130,000원이라고 한 점)에 관한 원심의 인정·판단은 기록과 관계 증거에 비추어 정당한 것으로 여겨지고"

**미증명** (no_facts): 판결문에 원고들이 공제를 구한 채무(원심 인정액 258,130,000원을 넘는 부분)의 내용·금액과, 그 채무의 부담 사실이 인정되지 않았다는 것을 말하는 구절이 없다. s10은 상속채무가 258,130,000원이라고 한 원심 인정이 정당하다고만 하고, s11의 "스스로 입증을 다하지 아니한 채"는 무엇을 입증하지 못했는지 적지 않았다. 다툰 대상이 인정액을 넘는 채무라는 것은 문맥에서 미루어 알 수 있을 뿐이어서 owed = false를 전제로 둘 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "상속채무가 금 258,130,000원이라고 한 점" -/
  f1 : w.item = .debt

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .debt }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 95누13821-2 — hold-out(사후 검증)

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s14] 원문: "같은 취지의 원심판단은 옳고"

**미증명** (no_facts): 판결문에 처분·채무부담의 종류와 시기(상속개시일 전 2년 이내), 그 기간의 처분금액·채무 합계(1억 원 이상)를 말하는 구절이 없다. 용도를 입증하지 못한 금액 200,604,117원만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s20] 원문: "이 사건 상속개시일인 1991. 2. 11." -/
  f2 : w.death = some 19910211

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원고들이 용도를 입증하지 못한 금 200,604,117원" -/
  a1 : w.usageUnclear
  /-- [s15] 원문: "원고들이 용도를 입증하지 못한 금 200,604,117원" -/
  a2 : w.unexplained 200604117

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Old1 w ∧ w.usageUnclear ∧ w.unexplained 200604117 := by
  exact ⟨by simp [Old1, verIn, hf.f1, hf.f2], ha.a1, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    death := some 19910211
    usageUnclear := True
    unexplained := fun u => u = 200604117 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.EstateBase.Cases.C95Nu13821
