import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1991-01-29 선고 90누4136 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-01-29_90누4136.md` (sha256 `554b143c693537b5…`).
문장 대장: `docs/inh60/ledger/90누4136.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C90Nu4136

namespace I1

/-!
## 쟁점 90누4136-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s9] 원문: "같은 취지의 원심판단은 정당하고 거기에 소론과 같은 법리오해나 이유불비의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: reserve_tax_uncertain, tax_debt_certain
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조" -/
  f1 : w.act = some .old
  /-- [s8] 원문: "상속개시일인 1988.5.1." -/
  f2 : w.cause = .inheritance ∧ w.baseDate = 19880501
  /-- [s9] 원문: "상속재산인 이 사건 비상장주식" -/
  f3 : w.asset = .unlistedShare
  /-- [s8] 원문: "피고가 원고들의 상속재산 중 증권거래소에 상장되지 아니한 소외 주식회사레이코의 주식 45,920주의 1주당가액을 산출하는데 그 전제가 되는 상속세법시행령 제5조 제5항 제1호 (나)목 소정의 소외 회사의 순자산가액을 계산함에 있어" -/
  f4 : w.method = .supplementary
  /-- [s9] 원문: "상속개시일까지 아직 익금에 산입되지 아니한 판시의 손금으로 계상된 금 400,660,485원" -/
  f5 : w.futureTax = some .notYetIncome

theorem holding (w : World) (hf : Findings w) : FutureTaxNotDebt w := by
  exact ⟨by simp [OldLaw, hf.f1], _, hf.f5, fun h => h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19880501
    asset := .unlistedShare
    method := .supplementary
    futureTax := some .notYetIncome }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C90Nu4136
