import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2026-08-13 선고 2025두34733 (부가가치세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-08-13_2025두34733.md` (sha256 `2a2b6e01e0a7c725…`).
문장 대장: `docs/vat29/ledger/2025두34733.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2025Du34733

namespace I1

/-!
## 쟁점 2025두34733-1 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s39] 원문: "2차 거래의 공급가액에 포함되지 않는다고 본 것은 결론에 있어 정당하다"

이 판결이 스스로 세운 법리로 증명함: pointDiscount
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "고객이 2차 거래에서 적립된 포인트를 사용한 때에 ○○멤버스는 해당 영업점을 운영하는 계열사에 해당 포인트 상당액을 지급할 의무를 부담" -/
  f1 : w.item = .reimbursedThirdPartyPoints
  /-- [s16] 원문: "2017. 4. 1.부터 2017. 6. 30.까지 사용한" -/
  f2 : 20170401 ≤ w.date ∧ w.date ≤ 20170630
  /-- [s12] 원문: "구매금액의 일정 비율을 점수화한 “(명칭 생략)POINT(이하 ‘(명칭 생략)포인트’라 한다)”라는 명칭의 포인트를 고객에게 적립해 주고, 그 후 고객이 ○○그룹 계열사들이 운영하는 영업점에서 재화 또는 용역을 구매하는 2차 거래를 할 때 포인트를 사용하면 결제대금에서 해당 포인트 상당액을 차감한 잔액만 지급할 수 있도록 하는" -/
  f3 : w.accruedInFirstTrade = some true

theorem holding (w : World) (hf : Findings w) : ¬ Included w := by
  simp only [Included, hf.f1, MileageRuleInForce]
  rintro (h | ⟨h, _⟩)
  · exact absurd (Nat.le_trans h hf.f2.2) (by decide)
  · exact h hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .reimbursedThirdPartyPoints
    date := 20170401
    accruedInFirstTrade := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C2025Du34733
