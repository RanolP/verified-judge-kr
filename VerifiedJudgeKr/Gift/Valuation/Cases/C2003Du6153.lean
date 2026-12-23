import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2005-05-26 선고 2003두6153 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-05-26_2003두6153.md` (sha256 `247b1b00045ed136…`).
문장 대장: `docs/inh60/ledger/2003두6153.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2003Du6153

namespace I1

/-!
## 쟁점 2003두6153-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s10] 원문: "위와 같은 원심의 판단은 옳은 것으로 수긍이 가고, 거기에 비상장주식의 평가 또는 '소송 중의 권리'의 가액의 평가에 관한 법리를 오해한 위법 등이 있다고 할 수 없다"

**미증명** (rule_gap): 쟁점은 비상장주식의 보충적 평가에서 법인의 순자산가액에 '소송 중의 권리'(상속개시 뒤 판결로 확정된 취득세환급금)를 포함해야 하는지다(구 상속세법 시행령 제5조 제6항 제1호 (다)목, 제7조 제4호). 순자산가액 산식과 소송 중의 권리 평가는 규칙으로 옮겨져 있지 않고 suppApplied(평가 전체를 법령대로 적용함)로만 받는데, 법원의 판단은 그 가운데 한 항목에 관한 것이어서 suppApplied 전체를 판단 전제로 둘 구절이 없다. 시가를 산정하기 어렵다는 점(HardToAssess), 상속개시일, 과세관청의 평가방법을 말하는 사실 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제9조" -/
  f1 : w.act = some .old
  /-- [s10] 원문: "이 사건 상속세부과처분" -/
  f2 : w.cause = .inheritance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2003Du6153
