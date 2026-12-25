import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1989-04-11 선고 88누7231 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-04-11_88누7231.md` (sha256 `42522eb96b5fb2d6…`).
문장 대장: `docs/vat6/ledger/88누7231.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C88Nu7231

namespace I1

/-!
## 쟁점 88누7231-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s9] 원문: "사업자로서 재화의 공급을 하는 경우에 해당하는 것이 아니라 할 것이다"

**미증명** (rule_gap): 다툼은 사업자로서 한 공급인지다. 다른 건축·부동산거래가 없고 공사 초기에 넘겼다는 사정은 인정되지만, 사업자 인정 규칙(과세사업의 재화, 시행규칙 제1조①의 횟수 기준)은 충분조건이어서 그 부정만으로 사업자가 아니라고 할 조문·법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "5층 건물을 신축하기로" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "제재업자인 원고" -/
  f2 : w.business = some .manufacture
  /-- [s8] 원문: "건축물에 관한 일체의 권리를 일괄 양도" -/
  f3 : w.cause = some .transfer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .manufacture
    cause := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C88Nu7231
