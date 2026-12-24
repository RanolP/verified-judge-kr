import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1990-03-27 선고 89누3656 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-27_89누3656.md` (sha256 `e93ca5bdbffd195c…`).
문장 대장: `docs/vat29/ledger/89누3656.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C89Nu3656

namespace I2

/-!
## 쟁점 89누3656-2 — hold-out(사후 검증)

법원의 결론: 그 산정 방법은 적법하다
[s17] 원문: "같은 취지의 원심판단은정당하고"

**미증명** (no_facts): 빠진 사실: 과세관청이 용역의 시가를 어떤 금액·방법으로 산정했는지. 판결문의 "공사비 총액"은 "과세표준은 용역의 시가, 즉 공사비 총액이 된다"는 법원의 법 해석뿐이어서, basis로 적으면 결론을 사실로 받는다(90누2017-2와 같다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고는 위 건설용역제공의 대가로 금전을 받은 것이 아니라" -/
  f1 : w.setting = .nonMoneyConsideration

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    setting := .nonMoneyConsideration }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.TaxBase.Cases.C89Nu3656
