import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2007-09-20 선고 2005두11036 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-09-20_2005두11036.md` (sha256 `6365abba28c80df7…`).
문장 대장: `docs/vat17/ledger/2005두11036.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2005Du11036

namespace I1

/-!
## 쟁점 2005두11036-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s12] 원문: "원고가 부담한 이 사건 전광판의 운영에 소요되는 전력비는 원고의 사업과 직접 관련이 없는 지출로서 매입세액 공제대상이 아니라고 판단하였는바, 앞서 든 관계 법령과 기록에 비추어 살펴보면 위와 같은 원심의 사실인정과 판단은 정당한 것으로 수긍이 간다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고는 이 사건 전광판을 직접 이용하지 아니한 채" -/
  f1 : w.directlyUses = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "디지틀조선이 직접 사용하는 것" -/
  a1 : w.otherMainlyUses = some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Barred w := by
  have h : OtherUsersExpense w := ⟨hf.f1, ha.a1⟩
  simp [Barred, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    directlyUses := some false
    otherMainlyUses := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두11036-2 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s15] 원문: "매입세액 공제대상이 아니라고 한 원심의 판단은 정당한 것으로 수긍이 간다"

**미증명** (rule_gap): 타인이 부담할 몫을 약정 없이 대신 부담한 지출이 사업과 직접 관련이 없다는 것은 이 사건 판단(s15)으로만 적혀 있고 일반 법리나 조문 열거 사유가 아니다. 그 판단을 전제로 받으면 결론을 되풀이한다.
-/

end I2

end VJK.VAT.InputTax.Cases.C2005Du11036
