import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2001-06-29 선고 99두12229 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-06-29_99두12229.md` (sha256 `b333bacafa28e558…`).
문장 대장: `docs/vat29/ledger/99두12229.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C99Du12229

namespace I1

/-!
## 쟁점 99두12229-1 — 보정용

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s9] 원문: "부가가치세의 과세표준에 포함되지 않는 이상"

이 판결이 스스로 세운 법리로 증명함: lateCharge
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 공사도급계약과 관련하여 원고로부터 지급받은 이 사건 연체료" -/
  f1 : w.item = .latePaymentCharge
  /-- [m1] 원문: "구 부가가치세법(1998. 12. 28. 법률 제5585호로 개정되기 전의 것) 제13조 제1항" -/
  f2 : w.date < 19990101

theorem holding (w : World) (hf : Findings w) : ¬ Included w := by
  simp only [Included, hf.f1, LateChargeInBase]
  intro h
  exact absurd h.1 (Nat.not_le.mpr hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .latePaymentCharge
    date := 19900701 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C99Du12229
