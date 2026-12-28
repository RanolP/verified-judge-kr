import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2019-07-25 선고 2016두42289 (구직급여과오급금반환처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2019-07-25_2016두42289.md` (sha256 `1872bd037c86d6dd…`).
원심: 서울고등법원 2016-05-26 선고 2015누51080, precedent-kr `일반행정/하급심/서울고등법원_2016-05-26_2015누51080.md` (sha256 `6b4a756334462c57…`).
제1심: 인천지방법원 2015-06-25 선고 2015구합121, precedent-kr `일반행정/하급심/인천지방법원_2015-06-25_2015구합121.md` (sha256 `7318c36bfbcf25ad…`).
문장 대장: `docs/empins70/ledger/2016두42289.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2016Du42289

namespace I1

/-!
## 쟁점 2016두42289-1 — 보정용

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s14] 원문: "원심의 위와 같은 판단은 앞서 본 법리에 따른 것으로 정당하고"

이 판결이 스스로 세운 법리로 증명함: kept_fare_wage
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고의 원고에 대한 구직급여 과오급금 반환처분" -/
  f1 : w.program = .jobseek
  /-- [s12] 원문: "구직급여 과오급금 반환처분" -/
  f2 : w.measure = .refundMistake
  /-- [원심 서울고등법원 2016-05-26 선고 2015누51080 · a44] 원문: "피고가 2014. 4. 3. 구직급여일액을 34,992원에서 21,870원으로 정정하여 원고에게 과오급금으로 1,469,640원을 반환할 것을 통보하였는바"
  상급심에서 파기·배척되지 않음: 처분의 내용과 지급한 일액은 상고이유로 다투어지지 않았고, 대법원은 이를 바탕으로 한 원심의 과오급금 계산(s17)을 그대로 두고 상고를 기각했다. -/
  f3 : w.reqFact = some .miscounted
  /-- [원심 서울고등법원 2016-05-26 선고 2015누51080 · a44] 원문: "원고에게 과오급금으로 1,469,640원을 반환할 것을 통보하였는바"
  상급심에서 파기·배척되지 않음: 처분의 내용과 지급한 일액은 상고이유로 다투어지지 않았고, 대법원은 이를 바탕으로 한 원심의 과오급금 계산(s17)을 그대로 두고 상고를 기각했다. -/
  f4 : w.ordered = some 1469640
  /-- [원심 서울고등법원 2016-05-26 선고 2015누51080 · a44] 원문: "구직급여일액을 34,992원에서 21,870원으로 정정"
  상급심에서 파기·배척되지 않음: 처분의 내용과 지급한 일액은 상고이유로 다투어지지 않았고, 대법원은 이를 바탕으로 한 원심의 과오급금 계산(s17)을 그대로 두고 상고를 기각했다. -/
  f5 : w.dailyPaid = some 34992
  /-- [원심 서울고등법원 2016-05-26 선고 2015누51080 · a30] 원문: "3개월 동안 매월 기본급, 근속수당, 상여금 등의 명목으로 2,766,160원을 지급받고"
  상급심이 수긍함: [s21] "원심의 판단에 상고이유 주장과 같이 논리와 경험의 법칙에 반하여 자유심증주의의 한계를 벗어나거나 평균임금의 산정 기간 또는 방법 등에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다" -/
  f6 : w.basePay = some 2766160
  /-- [원심 서울고등법원 2016-05-26 선고 2015누51080 · a30] 원문: "하루 운송수입금에서 사납금을 공제한 나머지를 개인수입으로 3,582,800원을 지급받아"
  상급심이 수긍함: [s21] "원심의 판단에 상고이유 주장과 같이 논리와 경험의 법칙에 반하여 자유심증주의의 한계를 벗어나거나 평균임금의 산정 기간 또는 방법 등에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다" -/
  f7 : w.keptFare = some 3582800
  /-- [원심 서울고등법원 2016-05-26 선고 2015누51080 · a30] 원문: "69,010원(=6,348,960원÷92일)"
  상급심이 수긍함: [s21] "원심의 판단에 상고이유 주장과 같이 논리와 경험의 법칙에 반하여 자유심증주의의 한계를 벗어나거나 평균임금의 산정 기간 또는 방법 등에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다" -/
  f8 : w.payDays = some 92
  /-- [원심 서울고등법원 2016-05-26 선고 2015누51080 · a44] 원문: "(34,992원-34,505원)×111일"
  상급심에서 파기·배척되지 않음: 지급일수는 상고이유로 다투어지지 않았고, 대법원은 이를 곱해 얻은 원심의 과오급금 계산(s17)을 그대로 두고 상고를 기각했다. -/
  f9 : w.paidDays = some 111
  /-- [s17] 원문: "평균임금의 50%를 34,505원으로 인정하였고, 이를 기초로 원고가 피고에게 반환하여야 할 과오급금을 계산하였다" -/
  f10 : w.dailyCapped = some false

theorem holding (w : World) (hf : Findings w) : NoGround w := by
  simp only [NoGround, hf.f2]
  refine Or.inr (Or.inl ⟨hf.f3, hf.f10, 1469640, 34992, 34505, 111, hf.f4, hf.f5, ?_, hf.f9, by decide, by decide⟩)
  exact ⟨2766160, 3582800, 92, hf.f6, hf.f7, hf.f8, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .jobseek
    measure := .refundMistake
    reqFact := some .miscounted
    ordered := some 1469640
    dailyPaid := some 34992
    basePay := some 2766160
    keptFare := some 3582800
    payDays := some 92
    paidDays := some 111
    dailyCapped := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2016Du42289
