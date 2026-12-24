import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1990-09-28 선고 89누8231 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-09-28_89누8231.md` (sha256 `f9ba87ddf0c4d522…`).
문장 대장: `docs/cit67/ledger/89누8231.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C89Nu8231

namespace I1

/-!
## 쟁점 89누8231-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s15] 원문: "이 사건 소득처분의 대상금액은 령 제93조 제2항 제1호에 따라 소득표준율에 의한 추계조사결정방법에 의하여 결정된 사업소득금액인 금 84,504,674원임이 명백함에도"

이 판결이 스스로 세운 법리로 증명함: estimate_amount
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소득표준율에 의한 추계조사방법에 의하여" -/
  f1 : w.estimated = some true
  /-- [s9] 원문: "호텔숙박업의 소득표준율인 27.6퍼센트를 곱하여 금 84,504,674원을 산출" -/
  f2 : w.rateIncome = some 84504674
  /-- [s9] 원문: "위 금 84,504,674원 전부를 원고에 대한 이익처분에 의한 상여로 처분" -/
  f3 : w.disposedAmount = some 84504674
  /-- [s9] 원문: "대표자에게 지급한 급료는 없는 것으로" -/
  f4 : w.repSalary = some 0
  /-- [s9] 원문: "결손이 없는 것" -/
  f5 : w.netIncome = some 0

theorem holding (w : World) (hf : Findings w) : EstimateAmountProper w := by
  exact ⟨hf.f1, 84504674, 0, 0, 84504674, hf.f2, hf.f4, hf.f5, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    estimated := some true
    rateIncome := some 84504674
    disposedAmount := some 84504674
    repSalary := some 0
    netIncome := some 0 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C89Nu8231
