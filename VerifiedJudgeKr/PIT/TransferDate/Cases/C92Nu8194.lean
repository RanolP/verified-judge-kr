import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1992-09-14 선고 92누8194 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-09-14_92누8194.md` (sha256 `76cdb912c3754540…`).
문장 대장: `docs/pit98/ledger/92누8194.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C92Nu8194

namespace I1

/-!
## 쟁점 92누8194-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s9] 원문: "원고가 이 사건 토지의 양도대금을 1975.5.5.까지 전액 수령하였다면 이 사건 토지의 양도시기는 늦어도 1975.5.5.로 보아야 할 것이고"

**미증명** (no_facts): 구 법 제27조 제1항의 시기는 계약금 외 대가의 일부를 영수한 날(또는 영수할 날)인데, 판결문에는 잔대금을 1975. 5. 5. 전부 수령했다는 것만 있고 계약금 외 대가를 처음 영수한 날(중도금이 있었는지)이나 영수하기로 약정한 날을 말하는 구절이 없다. 그래서 법원도 '늦어도 1975. 5. 5.'라고 상한만 판단했다. 규칙의 목표는 시기가 특정한 날로 정해진다는 꼴이어서 상한만으로는 닫히지 않는다. 처분이 양도시기를 어느 날로 보았는지 말하는 구절도 없다(결론은 부과징수권의 소멸시효 완성).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1976.12.22. 법률 제2933호로 개정되기 전의 것) 제100조 제1항, 제27조" -/
  f1 : w.lawBefore = some 2933
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s9] 원문: "이 사건 토지의 양도시기는" -/
  f3 : w.acquisition = false
  /-- [s8] 원문: "원고가 1975.4.4. 소외인에게 이 사건 토지를 대금 1,500,000원에 매도하고" -/
  f4 : w.kind = .sale
  /-- [s8] 원문: "원고가 1975.4.4. 소외인에게 이 사건 토지를 대금 1,500,000원에 매도하고" -/
  f5 : w.contract = some 19750404
  /-- [s8] 원문: "그 해 5.5. 동인으로부터 그 잔대금을 전부 수령한 사실" -/
  f6 : w.paid = some 19750505

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, d < 19830101 → OldAct w d := by
  intro d hd
  exact Or.inl (by simp [hf.f1])

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 2933
    contract := some 19750404
    paid := some 19750505 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C92Nu8194
