import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1980-11-11 선고 80누429 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1980-11-11_80누429.md` (sha256 `27882e6022447aab…`).
문장 대장: `docs/pit96/ledger/80누429.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C80Nu429

namespace I1

/-!
## 쟁점 80누429-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s13] 원문: "이건 과세처분은 실지거래가액이 분명한데도 특별한 사유도 없이 그 거래가액이 불분명하다고 하여 부과한 처분으로서 위법을 면치 못한다"

**미증명** (rule_gap): 피고는 매매계약서의 매수대금 총액 85,000,000원은 실지거래가액으로 인정하면서 토지·건물로 구분된 대금만 부인하고 시가표준액 비율로 나눈 가액을 썼다. 이는 일괄 거래의 가액 안분 문제이고 규칙에는 안분이 없다(rules_notes '규칙에 없는 것'). 이 처분의 기준은 w.assessed(실지거래가액·기준시가·혼합)의 어느 값으로도 옮길 수 없고, 그 매수대금이 원고의 양도가액인지 취득가액인지도 판결문에 없다. 또 양도일과 법률 공포번호 표기가 판결문에 없어 실지거래가액 원칙 시기(OldActualEra)도 세울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "당해 부동산의 시가표준액의 비율에 따른 가액을 기초로 하여 이건 부과처분을 하고 있다" -/
  f1 : w.asset = .realty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C80Nu429
