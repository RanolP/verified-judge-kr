import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1989-10-10 선고 88누1417 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-10-10_88누1417.md` (sha256 `f957e33e0ca9a9b0…`).
문장 대장: `docs/vat29/ledger/88누1417.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C88Nu1417

namespace I2

/-!
## 쟁점 88누1417-2 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s18] 원문: "위약벌은 부가가치세의 과세표준에는 포함되지 아니한다고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: notConsideration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "관리비의 납부를 지체할 경우에는 10분의 1의 연체료를 가산 징수하기로 하였다" -/
  f1 : w.item = .latePaymentCharge
  /-- [s9] 원문: "1981.8.31.까지" -/
  f2 : w.date = 19810831

theorem holding (w : World) (hf : Findings w) : ¬ Included w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .latePaymentCharge
    date := 19810831 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.TaxBase.Cases.C88Nu1417
