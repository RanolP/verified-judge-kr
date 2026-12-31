import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2002-01-08 선고 2000두79 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-01-08_2000두79.md` (sha256 `98f069f34fa327df…`).
문장 대장: `docs/vat17/ledger/2000두79.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2000Du79

namespace I1

/-!
## 쟁점 2000두79-1 — 보정용

법원의 결론: 매입세액을 공제한다
[s9] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "소외 2로부터 이 사건 기중기 11대를 대금 1,620,000,000원에 구입하면서" -/
  f1 : w.contractBuyer = some true
  /-- [s8] 원문: "원고 등은 소외 2로부터 이 사건 기중기 11대 중 3대는 1995. 10. 30. 및 10. 31. 먼저 인도받고, 나머지 8대는 그 후 1996년까지 모두 인도받았으며" -/
  f2 : w.deliveredToBuyer = some true
  /-- [s8] 원문: "원고 등의 위 각 부담부분에 대응하여 원고 1은 400,000,000원, 원고 2는 420,000,000원, 소외 1은 800,000,000원을 각 공급가액으로 하는 각 세금계산서를 발행·교부받은" -/
  f3 : w.ownShareOnly = some true
  /-- [s8] 원문: "이 사건 기중기 11대 중 일부를 위 각 세금계산서 작성일이 속하는 과세기간이 경과한 1996년에 이르러 비로소 인도받았다" -/
  f4 : w.issuedBeforeDelivery = some true
  /-- [s8] 원문: "1995. 10. 31. 소외 2로부터 이 사건 기중기 11대에 대한" -/
  f5 : w.issuedPeriod = some 19952
  /-- [s8] 원문: "1995. 10. 31. 소외 2로부터 이 사건 기중기 11대에 대한" -/
  f6 : w.writtenPeriod = some 19952

theorem holding (w : World) (hf : Findings w) : BuyerInvoice w := by
  exact ⟨⟨hf.f1, hf.f2, hf.f3⟩, hf.f4, 19952, hf.f5, hf.f6, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    contractBuyer := some true
    deliveredToBuyer := some true
    ownShareOnly := some true
    issuedBeforeDelivery := some true
    issuedPeriod := some 19952
    writtenPeriod := some 19952 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2000Du79
