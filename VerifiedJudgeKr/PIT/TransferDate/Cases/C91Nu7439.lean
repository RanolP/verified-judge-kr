import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1992-03-10 선고 91누7439 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-03-10_91누7439.md` (sha256 `c19bf2865e37a07e…`).
문장 대장: `docs/pit98/ledger/91누7439.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C91Nu7439

namespace I2

/-!
## 쟁점 91누7439-2 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s12] 원문: "원고가 이 사건 토지를 양도함으로써 발생하는 양도소득은 그 확정시기가 도래하지 아니하여 소득세법상의 자산의 양도가 있었던 것으로 볼 수가 없다고 판단하였는바, 기록과 관계법령에 비추어 볼 때 원심의 사실인정과 판단은 옳고"

**미증명** (rule_gap): 법원의 결론은 '확정되지 아니한 자산이어서 양도소득의 확정시기가 아직 도래하지 않았다(양도가 없다)'는 것이다. 규칙의 목표(At, Unlawful)는 모두 시기가 어느 날로 정해진다는 꼴이어서 '시기가 아직 도래하지 않았다'를 말할 수 없고, 제53조 제2항 생성자(completion)는 대금청산일과 그 뒤의 완성·확정일이 있어야 하는데 이 사건은 잔금이 지급되지 않았고 목적물도 확정되지 않았다. 처분이 어느 날을 양도시기로 보았는지 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s12] 원문: "소득세법상의 자산의 양도가 있었던 것으로 볼 수가 없다" -/
  f3 : w.acquisition = false
  /-- [s12] 원문: "100평 혹은 200평씩 가분할하여 각 매도하고" -/
  f4 : w.kind = .sale
  /-- [s12] 원문: "1987.11.6. 판시와 같은 지분에 대한 각 소유권이전등기를 경료한 사실" -/
  f5 : w.reg = some 19871106

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "“확정되지 아니한 자산”이라 함은 소유권 등 권리의 귀속이 확정되지 아니한 자산뿐만 아니라 권리의 범위가 확정되어 있지 않은 자산의 경우도 포함하는 것으로서" -/
  a1 : w.unfinished
  /-- [s12] 원문: "잔금청산일전에 양수인들 앞으로 지분소유권이전등기가 경료되었다 하더라도" -/
  a2 : w.regBeforePay

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := .sale
    reg := some 19871106
    unfinished := True
    regBeforePay := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TransferDate.Cases.C91Nu7439
