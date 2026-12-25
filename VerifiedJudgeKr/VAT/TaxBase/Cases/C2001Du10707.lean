import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2003-04-11 선고 2001두10707 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-04-11_2001두10707.md` (sha256 `96247f0f0cfbe96a…`).
문장 대장: `docs/vat29/ledger/2001두10707.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2001Du10707

namespace I1

/-!
## 쟁점 2001두10707-1 — 보정용

법원의 결론: 그 금액은 과세표준에 포함된다
[s9] 원문: "위와 같은 원심의 인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 상인들로부터 전기요금 등의 공공요금을 징수함" -/
  f1 : w.item = .utilityCharge
  /-- [s8] 원문: "전기 등의 실제 사용량을 기준으로 하지 아니하고 점포의 면적에 비례하여 산정되는 일정액의 관리비를 징수하였던" -/
  f2 : w.collectedIsActualCharge = some false

theorem holding (w : World) (hf : Findings w) : Included w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .utilityCharge
    collectedIsActualCharge := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C2001Du10707
