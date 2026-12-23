import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2008-05-29 선고 2007두146 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-05-29_2007두146.md` (sha256 `130fafcd582c57f9…`).
문장 대장: `docs/pit98/ledger/2007두146.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2007Du146

namespace I2

/-!
## 쟁점 2007두146-2 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s12] 원문: "원심은 원고가 이 사건 아파트를 양도할 당시 그 소유권을 취득하지 못하였다는 이유로 원고의 이 사건 아파트 양도가 구법 제99조의3 제1항 소정의 양도소득세 감면대상에 해당하지 않는다고 판단하였으니, 이러한 원심에는 구법 제99조의3 제1항 소정의 양도소득세 감면에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있고"

**미증명** (vocab_gap): 법원은 조합원공급분 주택의 취득일을 사용승인 등을 받은 날로 보았으나(제4호), 판결문은 사용승인을 받은 때를 '2003. 11.'로 달까지만 적었다(양도한 때도 '2004. 4.'). 날(日)이 없어 Date 값인 useApproval로 옮길 수 없고, 그래서 Timing.built의 사용승인서 교부일 요건을 채울 수 없다. 처분이 전제한 시기를 날짜로 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s12] 원문: "원고가 이 사건 아파트를 양도할 당시 그 소유권을 취득하지 못하였다는 이유로" -/
  f3 : w.acquisition = true
  /-- [s11] 원문: "조합원으로서 위 조합으로부터 취득한 조합원공급분인 원심 판시의 아파트" -/
  f4 : w.memberHousing = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BuiltLike w := by
  exact Or.inr hf.f4

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquisition := true
    memberHousing := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TransferDate.Cases.C2007Du146
