import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2020-05-14 선고 2020두31323 (실업급여지급제한및반환명령처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2020-05-14_2020두31323.md` (sha256 `affaca60e5fa3e95…`).
문장 대장: `docs/empins70/ledger/2020두31323.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2020Du31323

namespace I1

/-!
## 쟁점 2020두31323-1 — 보정용

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s42] 원문: "현저히 부당하다고 보기도 어렵다"

**미증명** (rule_gap): 순환: 다툰 점은 반환명령의 절차상 하자와 재량권 일탈·남용이다(s15). 규칙은 이 둘을 평가적 술어(procDefect, abuse)로만 받으므로, 적법(¬ Overridden)에 이르려면 법원의 답(s18, s42)을 그대로 전제로 받아야 한다. 처분기준에 맞는다는 것(GuidelineMatched)만으로는 적법하다고 할 수 없다고 이 판결이 말했으므로(s23) 약한 목표도 다툰 점의 답이 아니다. 신뢰보호·정당한 사유(reliance, excusable)에 관한 구절도 없다. 처분사유와 반환 범위, 처분기준 부합까지만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "제2차 구직급여" -/
  f1 : w.program = .jobseek
  /-- [s14] 원문: "제2차 구직급여 1,909,940원 전액에 대한 반환명령을 하였다" -/
  f2 : w.measure = .refundFraud
  /-- [s12] 원문: "원고는 피고로부터 2017. 12. 5. ‘2017. 10. 26.부터 2017. 12. 5.까지’ 기간에 대한 제2차 실업인정을 받고, 2017. 12. 6. 위 기간에 대한 제2차 구직급여 1,909,940원을 지급받았다" -/
  f3 : w.recipient = some .self
  /-- [s13] 원문: "제2차 실업인정 대상기간 중인 2017. 11. 1.부터 같은 달 4일까지 인천 중구 (주소 2 생략)에 있는 ‘(상호명 생략)’에 취업하여(이하 ‘이 사건 취업’이라 한다) 근로를 제공하고" -/
  f4 : w.reqFact = some .workedInPeriod
  /-- [s45] 원문: "실업인정 대상기간 중 실업사실 확인란에 ‘근로사실: 없음’이라고 기재" -/
  f5 : w.act = some .falseEntry
  /-- [s44] 원문: "‘취업하여 소득을 얻을 경우 그 사실을 즉시 신고하겠다.’라는 서약서를 제출" -/
  f6 : w.reportDuty = some true
  /-- [s14] 원문: "제2차 구직급여 1,909,940원 전액에 대한 반환명령" -/
  f7 : w.ordered = some 1909940
  /-- [s12] 원문: "제2차 구직급여 1,909,940원을 지급받았다" -/
  f8 : ∃ g, w.grossPaid = some g ∧ 1909940 ≤ g
  /-- [s14] 원문: "제2차 구직급여 1,909,940원 전액에 대한 반환명령" -/
  f9 : w.periodOnly = some true
  /-- [s49] 원문: "원고가 취업 사실 신고의무 위반과 관련하여 지급받은 구직급여액" -/
  f10 : w.reportOnly = some true
  /-- [s49] 원문: "고용보험법 시행규칙 제104조 제2호 본문을 적용하여" -/
  f11 : w.violations = some 1

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Ground w ∧ GuidelineMatched w := by
  obtain ⟨g, hg, hle⟩ := hf.f8
  refine ⟨?_, hf.f1, hf.f10, hf.f11, hf.f9⟩
  simp only [Ground, hf.f2]
  refine ⟨⟨by simp [Addressee, hf.f3], by simp [Unqualified, hf.f4, hf.f1], Or.inl hf.f5⟩, 1909940, g, hf.f7, ?_, hle⟩
  simp only [RefundCap, hf.f1]
  exact hg

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .jobseek
    recipient := some .self
    reqFact := some .workedInPeriod
    act := some .falseEntry
    reportDuty := some true
    ordered := some 1909940
    grossPaid := some 1909940
    periodOnly := some true
    reportOnly := some true
    violations := some 1 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2020Du31323
