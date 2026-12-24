import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1988-03-22 선고 87누694 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-03-22_87누694.md` (sha256 `29c109d1551f782a…`).
문장 대장: `docs/vat6/ledger/87누694.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C87Nu694

namespace I1

/-!
## 쟁점 87누694-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s12] 원문: "수출품임가공계약이라고 보아야 할 것이라 하여"

**미증명** (rule_gap): 다툼은 거래의 실질이 임가공(원고의 직수출)인지 제조업자의 수출 대행(원자재 판매)인지다. 임가공용 원자재 제공이 공급이 아니라는 법리(s9)는 있으나, 원인 값 materialsToProcessor가 바로 그 다툼의 판단이고 위험·비용 부담 사정에서 이를 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 구입한(혹은 수입한) 원자재를 제공" -/
  f1 : w.object = some .movable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C87Nu694
