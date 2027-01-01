import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2002-05-14 선고 2002두1328 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-05-14_2002두1328.md` (sha256 `4db8111e03a349c9…`).
문장 대장: `docs/vat17/ledger/2002두1328.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2002Du1328

namespace I1

/-!
## 쟁점 2002두1328-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s8] 원문: "원고가 낙찰대금의 100/110을 공급가액으로 하여 소외인으로부터 받은 세금계산서에 기하여 공제를 주장하는 부가가치세 상당액은 매입세액의 범위에 포함될 수 없다고 판단하였는바"

이 판결이 스스로 세운 법리로 증명함: auction_vat
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "집행법원은 위 평가액에 따른 최저경매가격을 결정하여 입찰을 실시하고" -/
  f1 : w.byAuction = some true
  /-- [s8] 원문: "부가가치세 과세거래의 경우 가산되어야 할 부가가치세가 고려의 대상에 포함되지 않은 사실" -/
  f2 : w.appraisalIncludesVat = some false

theorem holding (w : World) (hf : Findings w) : Barred w := by
  have h : NoVat w := Or.inr ⟨hf.f1, hf.f2⟩
  simp [Barred, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    byAuction := some true
    appraisalIncludesVat := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2002Du1328
