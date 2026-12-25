import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1985-10-08 선고 84누640 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-10-08_84누640.md` (sha256 `acb6bb2d55852eed…`).
문장 대장: `docs/vat6/ledger/84누640.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C84Nu640

namespace I1

/-!
## 쟁점 84누640-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s8] 원문: "소정의 사업의 양도에 해당한다고 보아야 할 것이고"

**미증명** (rule_gap): 다툼은 사업의 양도인지다. 법원은 임대인 지위·건물·부지·집기·비품 일체와 은행채무 인수로 '모든 권리와 의무를 포괄 승계'라고 평가했다. 승계하지 않은 것의 전부를 말하는 문장이 없고 그 평가를 전제로 받으면 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "동 건물전체와 그 부지 및 여관집기, 비품등 일체를 그대로 양도" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "동 건물전체와 그 부지 및 여관집기, 비품등 일체를 그대로 양도" -/
  f2 : w.cause = some .transfer
  /-- [s8] 원문: "부동산임대업 및 숙박업을 경영하던" -/
  f3 : w.business = some .lodging

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    cause := some .transfer
    business := some .lodging }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C84Nu640
