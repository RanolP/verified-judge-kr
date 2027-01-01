import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 2007-06-14 선고 2005두12718 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-06-14_2005두12718.md` (sha256 `14eef77beaa560db…`).
문장 대장: `docs/vat21/ledger/2005두12718.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C2005Du12718

namespace I1

/-!
## 쟁점 2005두12718-1 — 보정용

법원의 결론: 영세율을 적용하지 않는다
[s12] 원문: "이 사건 거래가 구 부가가치세법 시행령 제26조 제1항 제1호에서 정한 영세율 적용대상이라는 원심의 판단은 영세율 적용대상에 관한 위 각 구 부가가치세법 시행령 규정의 해석적용에 관한 법리오해로 판결에 영향을 미친 위법이 있고"

이 판결이 스스로 세운 법리로 증명함: offset_not_receipt, strict_payment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고가 외국법인(미국 오라클)에게 지급할 금액에서 차감·정산하는 방법으로 그 대금을 지급받았으므로" -/
  f1 : w.payment = some .offset
  /-- [s7] 원문: "1996년 2기부터 2001년 1기까지" -/
  f2 : w.supplyYear = some 1996

theorem holding (w : World) (hf : Findings w) : ¬ ForeignEarning w := by
  intro h
  have h2 := h.2.1
  simp [ReceiptByBank, hf.f1, hf.f2] at h2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payment := some .offset
    supplyYear := some 1996 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.ZeroRate.Cases.C2005Du12718
