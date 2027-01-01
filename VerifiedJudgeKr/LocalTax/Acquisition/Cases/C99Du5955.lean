import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2001-02-09 선고 99두5955 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-02-09_99두5955.md` (sha256 `7edd39a096071e99…`).
문장 대장: `docs/acq7/ledger/99두5955.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C99Du5955

namespace I2

/-!
## 쟁점 99두5955-2 — 보정용

법원의 결론: 성립하지 않는다
[s13] 원문: "이러한 원심의 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 부동산을 대금 1억 6,800만 원에 매수하기로 하는 매매계약을 체결하면서" -/
  f1 : w.price = some 168000000
  /-- [s12] 원문: "계약금 2,000만 원을 계약 당일 지급하고, 중도금 7,000만 원은 기존의 세입자 임대보증금으로 대체하며, 잔금 7,800만 원은 원고가 금융기관으로부터 대출을 받아 1997. 12. 10. 지급하기로 약정한 다음 계약 당일 계약금을 지급한 사실" -/
  f2 : w.paidSum = some 20000000
  /-- [s12] 원문: "원고가 계약금만을 지급한 상태에서" -/
  f3 : ¬ w.paidInFull

theorem holding (w : World) (hf : Findings w) : ¬ ByPayment w := by
  rintro ⟨_, h | h⟩
  · exact hf.f3 h
  · exact h.2 ⟨20000000, 168000000, hf.f2, hf.f1, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    price := some 168000000
    paidSum := some 20000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Acquisition.Cases.C99Du5955
