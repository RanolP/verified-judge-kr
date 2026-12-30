import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 전주지방법원 None 선고 2010구합365 (행정부)

원문: precedent-kr `일반행정/하급심/전주지방법원_0000-00-00_2010구합365.md` (sha256 `9975650848782910…`).
문장 대장: `docs/empins70/ledger/2010구합365.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2010GuHap365

namespace I1

/-!
## 쟁점 2010구합365-1 — 검증용(사후 검증)

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s33] 원문: "위와 같은 처분이 소급효 제한의 원칙이나 신뢰보호의 원칙에 반한다고 할 수 없다"

**미증명** (rule_gap): 순환: 다툰 점은 선정 취소 뒤의 과오급 반환이 신뢰보호·소급효 제한의 원칙에 어긋나는지다. 규칙은 이를 평가적 술어 w.reliance로만 두어, 적법 결론에 필요한 ¬ w.reliance는 s33의 결론 그대로다. 재량권 남용·절차 하자·정당한 사유에 관한 판단은 판결문에 없어 ¬ Overridden w도 나오지 않는다. Mistaken w는 증명되지만 다툰 점에 답하지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "산전 후 휴가급여 90일분을 각 지급하였다" -/
  f1 : w.program = .maternity
  /-- [s13] 원문: "각 산전 후 휴가급여 과오급 반환결정 통지를 하였다" -/
  f2 : w.measure = .refundMistake
  /-- [s10] 원문: "산전 후 휴가급여 90일분을 각 지급하였다" -/
  f3 : w.recipient = some .self
  /-- [s9] 원문: "비영리 의료법인으로서, ○○병원을 운영하고 있다" -/
  f4 : w.reqFact = some .other
  /-- [s13] 원문: "2009. 12. 1." -/
  f5 : w.disposedOn = some 20091201

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "고용보험법 시행령 제12조 제2항의 '우선지원 대상기업'에 해당되지 않는 다고 할 것이고" -/
  a1 : ¬ w.eligible

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : MistakeRule w ∧ Unqualified w := by
  have _ := hf.f2
  exact ⟨by simp [MistakeRule, hf.f1], by simpa [Unqualified, hf.f4] using ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .maternity
    measure := .refundMistake
    recipient := some .self
    reqFact := some .other
    disposedOn := some 20091201 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2010GuHap365
