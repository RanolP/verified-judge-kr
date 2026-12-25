import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2006-04-28 선고 2004두8422 (부가가치세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_2006-04-28_2004두8422.md` (sha256 `03c144817f37c3d8…`).
문장 대장: `docs/vat6/ledger/2004두8422.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2004Du8422

namespace I1

/-!
## 쟁점 2004두8422-1 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s12] 원문: "그 사업에 제공되던 건물만을 특정하여 양도의 대상으로 삼았다고 봄이 거래통념이나 경험칙에 부합한다"

**미증명** (rule_gap): 다툼은 사업의 양도인지다. 법원은 공사비·후순위채권 특약, 임대차 조건 변경, 관리직원 미승계, 자산·부채·영업권 평가 없음 등을 종합해 건물만 양도했다고 보았다. 이 사정에서 NotBusinessTransfer를 끌어내는 조문·일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고들이 이 사건 건물을 매수" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "부동산임대업을 영위하였고" -/
  f2 : w.business = some .rental
  /-- [s8] 원문: "이 사건 건물에서 부동산임대업을 영위" -/
  f3 : w.usedInBusiness = some true
  /-- [s8] 원문: "원고들이 이 사건 건물을 매수" -/
  f4 : w.cause = some .sale
  /-- [s8] 원문: "원고들이 이 사건 건물을 매수" -/
  f5 : w.actor = some .supplier

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨by simp [Goods, hf.f1], hf.f5, _, hf.f4, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .rental
    usedInBusiness := some true
    cause := some .sale
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2004Du8422
