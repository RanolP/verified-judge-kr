import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1985-02-26 선고 84누478 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-02-26_84누478.md` (sha256 `7e228547a685244e…`).
문장 대장: `docs/vat26/ledger/84누478.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C84Nu478

namespace I1

/-!
## 쟁점 84누478-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s16] 원문: "이 사건 젓갈류의 공급에 대하여는 부가가치세가 면제된다고 할 것이므로"

**미증명** (rule_gap): 원고의 포장이 '운반을 위한 포장'인지가 곧 다툼이다. 법리(소비자가 바로 먹을 수 있는 포장만 제외)는 있으나, 구매자가 다시 소포장한다는 사실에서 운반용 포장을 끌어내는 기준은 법리에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "젓갈류판매업을 하는 원고는" -/
  f1 : w.activity = .goodsSale
  /-- [s15] 원문: "원고는 국내무역업자인 소외 삼진물산주식회사등에 젓갈류를 납품함에" -/
  f2 : w.brinedListItem = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.transportPackagingOnly → Exempt w := by
  intro h
  have hb : BrinedFoodExempt w := ⟨hf.f1, hf.f2, h⟩
  simp [Exempt, MainExempt, hb]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .goodsSale
    brinedListItem := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C84Nu478
