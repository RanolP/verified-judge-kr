import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1981-07-14 선고 80누565 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1981-07-14_80누565.md` (sha256 `daa4aa5554f91b7d…`).
문장 대장: `docs/vat6/ledger/80누565.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C80Nu565

namespace I1

/-!
## 쟁점 80누565-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s12] 원문: "사업의 양도로서 재화의 공급으로 보지 않는다고 판시한 원심판결은 필경 증거판단을 그릇하여 사실을 오인하고"

**미증명** (rule_gap): 다툼은 공장 부지·건물이 사업양도에 포함됐는지다. 법원은 전세계약·계약 시점·대금 미청산 사정으로 포함되지 않았다고 판단했는데, 이를 NotBusinessTransfer로 옮기는 규칙이 없고 그 판단을 전제로 받으면 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "전자제품 생산공장인 천일사 새마을공장을 경영하다가" -/
  f1 : w.business = some .manufacture
  /-- [s8] 원문: "이 공장부지와 건물을 금 245,623,403원에 매도하되" -/
  f2 : w.object = some .building
  /-- [s8] 원문: "이 공장부지와 건물을 금 245,623,403원에 매도하되" -/
  f3 : w.cause = some .sale
  /-- [s8] 원문: "원고는 위 소외인에게 이 공장부지와 건물을" -/
  f4 : w.actor = some .supplier

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨by simp [Goods, hf.f2], hf.f4, _, hf.f3, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .manufacture
    object := some .building
    cause := some .sale
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C80Nu565
