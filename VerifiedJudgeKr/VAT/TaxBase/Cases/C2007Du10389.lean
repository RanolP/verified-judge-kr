import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2009-07-09 선고 2007두10389 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-07-09_2007두10389.md` (sha256 `a521de2e7acbc3c8…`).
문장 대장: `docs/vat29/ledger/2007두10389.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2007Du10389

namespace I7

/-!
## 쟁점 2007두10389-7 — 보정용

법원의 결론: 그 산정 방법은 위법하다
[s31] 원문: "원심의 위와 같은 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "이 사건 협찬품 광고게재행위라는 용역" -/
  f1 : w.setting = .nonMoneyConsideration
  /-- [s31] 원문: "피고가 이 사건 협찬품의 가액을 기준으로 그 협찬품 광고게재행위라는 용역의 과세표준을 산정한 것" -/
  f2 : w.basis = .receivedValue

theorem holding (w : World) (hf : Findings w) : ¬ MethodAllowed w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    setting := .nonMoneyConsideration
    basis := .receivedValue }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I7

end VJK.VAT.TaxBase.Cases.C2007Du10389
