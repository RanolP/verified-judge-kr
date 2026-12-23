import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1987-10-13 선고 87누711 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-10-13_87누711.md` (sha256 `81817a0aea9679ff…`).
문장 대장: `docs/pit98/ledger/87누711.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C87Nu711

namespace I1

/-!
## 쟁점 87누711-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s11] 원문: "위 대지의 양도시기를 계약일로부터 30일이 되는 날로 볼 수는 없다 할 것이니 같은 취지의 원심판단은 정당하고"

**미증명** (vocab_gap): 법원은 계약서에 계약금 외 대가를 영수할 날이 불확정일('아파트를 신축하여 분양시마다')로 명시되어 있으므로 계약일부터 30일이 되는 날을 양도시기로 볼 수 없다고 했다. firstPartDue는 날짜(Option Date)만 담을 수 있어 날짜로 정해지지 않은 영수할 날을 옮길 수 없고, 판결문에 계약일·분양일·처분이 본 양도일 등 날짜가 하나도 없어 At w .firstPartDue의 증인이 될 날이 없다. '30일이 되는 날로 볼 수 없다'는 소극적 결론을 나타낼 목표도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1982.12.21 법률 제3576호로 개정되기 전의 것) 제27조" -/
  f1 : w.lawBefore = some 3576
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s11] 원문: "위 대지의 양도시기를" -/
  f3 : w.acquisition = false
  /-- [s11] 원문: "원고가 이 사건 대지를 매도하면서" -/
  f4 : w.kind = .sale
  /-- [s11] 원문: "나머지 대금은 매수인이 위 대지상에 아파트를 신축하여 분양시마다 3회에 걸쳐 나누어 지급받기로 약정하고" -/
  f5 : w.nInst = some 3

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, OldAct w d := by
  intro d
  exact Or.inl (by simp [hf.f1])

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3576
    nInst := some 3 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C87Nu711
