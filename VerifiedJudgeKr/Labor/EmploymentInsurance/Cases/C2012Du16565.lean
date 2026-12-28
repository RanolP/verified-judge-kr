import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2013-11-28 선고 2012두16565 (신규고용촉진장려금반환명령등취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-11-28_2012두16565.md` (sha256 `599ef0740edd5677…`).
원심: 서울고등법원 2012-06-28 선고 2011누43722, precedent-kr `일반행정/하급심/서울고등법원_2012-06-28_2011누43722.md` (sha256 `418dc0008831906e…`).
제1심: 서울행정법원 2011-11-11 선고 2011구합10430, precedent-kr `일반행정/하급심/서울행정법원_2011-11-11_2011구합10430.md` (sha256 `6b51c847c1cb7c71…`).
문장 대장: `docs/empins70/ledger/2012두16565.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2012Du16565

namespace I1

/-!
## 쟁점 2012두16565-1 — 보정용

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s15] 원문: "원심판단 중 위 부정수급액 상당 반환명령 부분은 구 고용보험법 시행령 제56조 제2항의 해석 또는 모법 위반 여부에 관한 법리를 오해하여 위법하고"

이 판결이 스스로 세운 법리로 증명함: ban_refund_2008
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울행정법원 2011-11-11 선고 2011구합10430 · b15] 원문: "위 지급제한기간에 원고에게 지급된 합계 29,040,280원의 신규고용촉진장려금 반환명령처분"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 인용했고(a14), 상고이유는 시행령 조항의 해석·효력만 다투었다. 대법원도 지급제한기간에 지급된 장려금이 29,040,280원이라고 적었다(s14). -/
  f1 : w.program = .subsidy
  /-- [제1심 서울행정법원 2011-11-11 선고 2011구합10430 · b15] 원문: "위 지급제한기간에 원고에게 지급된 합계 29,040,280원의 신규고용촉진장려금 반환명령처분"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 인용했고(a14), 상고이유는 시행령 조항의 해석·효력만 다투었다. 대법원도 지급제한기간에 지급된 장려금이 29,040,280원이라고 적었다(s14). -/
  f2 : w.measure = .refundInBan
  /-- [s14] 원문: "신규고용촉진장려금에 관한 부정수급액 1,233,870원" -/
  f3 : w.tiedToFraud = some true
  /-- [제1심 서울행정법원 2011-11-11 선고 2011구합10430 · b13] 원문: "2009. 2. 6. 지원금산정기간을 2008. 7. 9.부터 2008. 8. 8.까지로 정하여 450,000원의"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 인용했고(a14), 상고이유는 시행령 조항의 해석·효력만 다투었다. 대법원도 지급제한기간에 지급된 장려금이 29,040,280원이라고 적었다(s14). -/
  f4 : ∃ b, w.receivedTo = some b ∧ 20090206 ≤ b
  /-- [제1심 서울행정법원 2011-11-11 선고 2011구합10430 · b13] 원문: "그 무렵 원고에게 합계 1,233,870원의 신규고용촉진장려금을 지급하였다"
  상급심에서 파기·배척되지 않음: 대법원은 1,233,870원이 부정수급액이라는 전제에서 판단했고, 상고이유는 시행령 제56조 제2항의 해석·효력만 다투었다 -/
  f5 : w.recipient = some .self
  /-- [제1심 서울행정법원 2011-11-11 선고 2011구합10430 · b14] 원문: "소외인은 실제 2008. 5.경부터 원고의 사업장에서 근로를 제공하였음에도"
  상급심에서 파기·배척되지 않음: 대법원은 1,233,870원이 부정수급액이라는 전제에서 판단했고, 상고이유는 시행령 제56조 제2항의 해석·효력만 다투었다 -/
  f6 : w.reqFact = some .hireDecidedFirst
  /-- [제1심 서울행정법원 2011-11-11 선고 2011구합10430 · b14] 원문: "2008. 6. 5. 고용지원센터의 알선을 거쳐 신규로 채용된 것처럼 서류가 작성되어 신규고용촉진장려금이 신청된 사실"
  상급심에서 파기·배척되지 않음: 대법원은 1,233,870원이 부정수급액이라는 전제에서 판단했고, 상고이유는 시행령 제56조 제2항의 해석·효력만 다투었다 -/
  f7 : w.act = some .falseEntry

theorem holding (w : World) (hf : Findings w) : Ground w := by
  simp only [Ground, hf.f2]
  exact ⟨⟨by simp [Addressee, hf.f5], by simp [Unqualified, hf.f6, hf.f1], Or.inl hf.f7⟩, Or.inl hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := .refundInBan
    tiedToFraud := some true
    receivedTo := some 20090206
    recipient := some .self
    reqFact := some .hireDecidedFirst
    act := some .falseEntry }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012두16565-2 — 보정용

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s15] 원문: "나머지는 그 이유는 적절하지 않지만 결국 거짓이나 그 밖의 부정한 방법과 무관한 지원금 등의 반환명령이 위법하다는 것이므로 정당하다"

이 판결이 스스로 세운 법리로 증명함: ban_refund_2008
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울행정법원 2011-11-11 선고 2011구합10430 · b15] 원문: "위 지급제한기간에 원고에게 지급된 합계 29,040,280원의 신규고용촉진장려금 반환명령처분"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 인용했고(a14), 상고이유는 시행령 조항의 해석·효력만 다투었다. 대법원도 지급제한기간에 지급된 장려금이 29,040,280원이라고 적었다(s14). -/
  f1 : w.program = .subsidy
  /-- [제1심 서울행정법원 2011-11-11 선고 2011구합10430 · b15] 원문: "위 지급제한기간에 원고에게 지급된 합계 29,040,280원의 신규고용촉진장려금 반환명령처분"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 인용했고(a14), 상고이유는 시행령 조항의 해석·효력만 다투었다. 대법원도 지급제한기간에 지급된 장려금이 29,040,280원이라고 적었다(s14). -/
  f2 : w.measure = .refundInBan
  /-- [s15] 원문: "거짓이나 그 밖의 부정한 방법과 무관한 지원금" -/
  f3 : w.tiedToFraud = some false
  /-- [제1심 서울행정법원 2011-11-11 선고 2011구합10430 · b13] 원문: "2009. 2. 6. 지원금산정기간을 2008. 7. 9.부터 2008. 8. 8.까지로 정하여 450,000원의"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 인용했고(a14), 상고이유는 시행령 조항의 해석·효력만 다투었다. 대법원도 지급제한기간에 지급된 장려금이 29,040,280원이라고 적었다(s14). -/
  f4 : ∃ b, w.receivedTo = some b ∧ 20090206 ≤ b

theorem holding (w : World) (hf : Findings w) : NoGround w := by
  obtain ⟨b, h1, h2⟩ := hf.f4
  have h : BanRefundBad w := ⟨hf.f3, Or.inr ⟨b, h1, Nat.le_trans (by decide) h2⟩⟩
  simp only [NoGround, hf.f2]
  exact Or.inr h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := .refundInBan
    tiedToFraud := some false
    receivedTo := some 20090206 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.EmploymentInsurance.Cases.C2012Du16565
