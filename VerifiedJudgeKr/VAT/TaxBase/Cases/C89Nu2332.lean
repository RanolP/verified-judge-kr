import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1989-12-12 선고 89누2332 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-12-12_89누2332.md` (sha256 `2feb767de05842ef…`).
문장 대장: `docs/vat29/ledger/89누2332.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C89Nu2332

namespace I1

/-!
## 쟁점 89누2332-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s10] 원문: "이 점에 관한 논지들은 모두 이유없다"

**미증명** (no_facts): 빠진 사실: 각 금액의 수입이 실제로 있었는지·없었는지의 적극적 인정. 원심은 피고 주장 증거를 믿지 않거나 부족하다고만 했다.
-/

end I1

namespace I2

/-!
## 쟁점 89누2332-2 — hold-out(사후 검증)

법원의 결론: 그 산정 방법은 적법하다
[s13] 원문: "고철로서 인도된 해체선의 평가방법도 정당하므로"

**미증명** (rule_conflict): 건조 대가로 받은 고철을 받은 물건의 시중 고철단가로 평가한 것을 법원이 허용했다. 규칙의 금전 외 대가 갈래(법 제13조 제1항 제2호: 공급한 것의 시가)는 receivedValue를 허용하지 않는다. 법원 결론과 조문 규칙이 어긋나며 사람이 정할 해석이다.
-/

end I2

namespace I3

/-!
## 쟁점 89누2332-3 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "좀더 심리를 하여 원고 회사의 위 해체작업에 따른 수입을 명백히 밝혔어야 할 것임에도"

**미증명** (court_undetermined): 해체작업 수입액을 더 심리하라고 파기환송했다.
-/

end I3

namespace I4

/-!
## 쟁점 89누2332-4 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s26] 원문: "원심의 위와 같은 판단은 위에서 본 법리에 따른 것으로서 정당하고"

이 판결이 스스로 세운 법리로 증명함: suppliedMaterial
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "한진상운이 수입하여 공급하는 외자재를 사용하고 또 원고와 한진상운 사이에 위 외자재 가액상당의 금액인 323,535,962원을 총선박건조계약대금에서 공제하기로 합의되었던 사실" -/
  f1 : w.item = .materialFromCounterparty

theorem holding (w : World) (hf : Findings w) : ¬ Included w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .materialFromCounterparty }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.VAT.TaxBase.Cases.C89Nu2332
