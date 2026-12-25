import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1998-03-27 선고 97누3224 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-03-27_97누3224.md` (sha256 `93fa91bc9f109ac3…`).
문장 대장: `docs/vat6/ledger/97누3224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C97Nu3224

namespace I1

/-!
## 쟁점 97누3224-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s9] 원문: "원심의 위 판단은 위와 같은 법리에 비추어 정당하다고 수긍이 가고"

**미증명** (rule_gap): 다툼은 재고자산 일부를 뺀 현물출자가 사업의 양도인지다. 재고 제외는 규칙의 생략 가능 항목이 아니고, 법원은 8%에 불과해 동일성 유지에 지장이 없다고 평가했다. 그 평가를 일반화할 조문·법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 임야와 그 지상 건물, 구축물, 기계장치" -/
  f1 : w.object = some .building
  /-- [s9] 원문: "현물출자하여 소외 회사를 설립" -/
  f2 : w.cause = some .inKind
  /-- [s9] 원문: "원고의 종전 사업과 동일한 골재채취판매업을 영위" -/
  f3 : w.transfereeSameBusiness = some true
  /-- [s9] 원문: "현물출자대상에서 제외한 쇄석" -/
  f4 : w.excluded = some [.stock]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    cause := some .inKind
    transfereeSameBusiness := some true
    excluded := some [.stock] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C97Nu3224
