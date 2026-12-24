import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2007-09-06 선고 2007두9778 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-09-06_2007두9778.md` (sha256 `deaa817e0fa75356…`).
문장 대장: `docs/vat29/ledger/2007두9778.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2007Du9778

namespace I1

/-!
## 쟁점 2007두9778-1 — 보정용

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s11] 원문: "위 전기 및 가스요금은 원고의 위 관리용역의 공급과 대가관계에 있다고 볼 수는 없고"

이 판결이 스스로 세운 법리로 증명함: passThrough
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "한국전력공사 및 도시가스사업자와 각 전기 및 가스공급계약을 체결한 후" -/
  f1 : w.item = .utilityCharge
  /-- [s10] 원문: "관리용역비 부분과 전기·가스요금 부분으로 구분하여" -/
  f2 : w.billedApartFromPrice = some true
  /-- [s10] 원문: "전체 사용량과 무관하게 부과징수되거나 원고가 전기 및 가스사업자들에게 지급한 전기·가스요금(거래징수 당한 부가가치세액을 제외한 금액) 외에 어떠한 수수료나 징수료 등이 포함된 바가 없음" -/
  f3 : w.collectedIsActualCharge = some true

theorem holding (w : World) (hf : Findings w) : ¬ Included w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2, hf.f3] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .utilityCharge
    billedApartFromPrice := some true
    collectedIsActualCharge := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C2007Du9778
