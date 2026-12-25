import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2018-04-26 선고 2016두48362 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-04-26_2016두48362.md` (sha256 `2541388df1f2ad68…`).
문장 대장: `docs/vat6/ledger/2016두48362.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2016Du48362

namespace I3

/-!
## 쟁점 2016두48362-3 — 검증용(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s59] 원문: "별도의 재화 또는 용역을 공급한다거나"

**미증명** (rule_gap): 다툼은 유지보수비 등이 별도 용역 공급의 대가인지다. 이 영역 규칙은 재화의 공급만 담고 용역 공급·위탁판매수수료 차감 항목의 성격을 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "편의점 가맹사업을 하는 가맹본부" -/
  f1 : w.business = some .otherTaxable
  /-- [s22] 원문: "유지보수를 하도록 한 후 월별로 일괄하여 유지보수비를 지급" -/
  f2 : w.paid = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .otherTaxable
    paid := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.Supply.Cases.C2016Du48362
