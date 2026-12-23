import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1992-09-25 선고 92누4413 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-09-25_92누4413.md` (sha256 `8f20ad4a5fe8804b…`).
문장 대장: `docs/inh13/ledger/92누4413.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C92Nu4413

namespace I2

/-!
## 쟁점 92누4413-2 — hold-out(사후 검증)

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s11] 원문: "같은 취지의 원심판단은 정당하고"

**미증명** (no_facts): 판결문에 상속개시일, 처분·채무부담의 시기와 금액(1년 이내 5천만 원 이상), 이 사건에서 용도가 명백하지 않다고 본 판단을 말하는 구절이 없다. s8은 '채무의 존부 및 그 사용용도에 관한 원심의 사실인정을 수긍'한다고만 하고 그 내용을 적지 않았으며, s10·s11은 산입 범위에 관한 일반 법리와 그 수긍이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1990.12.31. 법률 제4283호로 개정되기 전의 것) 제7조의2" -/
  f1 : w.lawBefore = some 4283

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Old0 w := by
  simp [Old0, verIn, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4283 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.EstateBase.Cases.C92Nu4413
