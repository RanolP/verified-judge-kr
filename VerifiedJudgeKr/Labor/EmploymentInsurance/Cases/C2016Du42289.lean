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

**미증명** (no_facts): 평균임금은 이직 직전 3개월의 임금으로 세는데, 판결문에 있는 금액(기본급 등 2,766,160원, 초과운송수입금 3,582,800원, 92일)은 이직 약 6개월 전인 2013. 3.~5.의 것이고(a30) 직전 3개월은 큰 차이가 없을 것이라는 추론만 있다. 구직급여일액의 상한액에 걸리지 않는다는 구절도 없다. 그 금액이 직전 3개월분이고 상한에 걸리지 않으면 반환명령이 과오급을 넘는다는 조건부 명제만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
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
  /-- [원심 서울고등법원 2016-05-26 선고 2015누51080 · a44] 원문: "(34,992원-34,505원)×111일"
  상급심에서 파기·배척되지 않음: 지급일수는 상고이유로 다투어지지 않았고, 대법원은 이를 곱해 얻은 원심의 과오급금 계산(s17)을 그대로 두고 상고를 기각했다. -/
  f9 : w.paidDays = some 111

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.basePay = some 2766160 → w.keptFare = some 3582800 → w.payDays = some 92 → w.dailyCapped = some false → NoGround w := by
  intro h6 h7 h8 h10
  simp only [NoGround, hf.f2]
  refine Or.inr (Or.inl ⟨hf.f3, h10, 1469640, 34992, 34505, 111, hf.f4, hf.f5, ?_, hf.f9, by decide, by decide⟩)
  exact ⟨2766160, 3582800, 92, h6, h7, h8, by decide, by decide⟩

#assert_no_extra_axioms partial_holding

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
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2016Du42289
