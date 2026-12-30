import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대구지방법원 2014-12-24 선고 2014구합1590 (실업급여회수청구)

원문: precedent-kr `일반행정/하급심/대구지방법원_2014-12-24_2014구합1590.md` (sha256 `b0c58fa2106352d6…`).
문장 대장: `docs/empins70/ledger/2014구합1590.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2014GuHap1590

namespace I1

/-!
## 쟁점 2014구합1590-1 — 보정용

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s31] 원문: "원고가 피고로부터 지급받은 구직급여는 잘못 지급된 것으로서 징수의 대상이 된다고 봄이 타당하므로, 피고의 이 사건 처분은 적법하다"

**미증명** (vocab_gap): 순환: 다툰 점은 원직에 복직했는지다(s23, s24). 해고한 때로 소급해 복직했다는 것(reqFact의 reinstated)은 법원의 판단(s31 ②)에만 있고, 인정사실(s15)은 자격상실 신고 철회와 급여 전액 지급까지만 말한다. 이 사실을 그대로 담을 어휘가 없다. 소급해 복직했다면 처분사유가 선다는 조건부 명제만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "구직급여 3,920,000원을 지급받았다" -/
  f1 : w.program = .jobseek
  /-- [s16] 원문: "원고에게 기 지급된 구직급여 3,920,000원을 회수한다는 내용의 통보" -/
  f2 : w.measure = .refundMistake
  /-- [s10] 원문: "원고는 2012. 8. 27. 피고에게 고용보험수급자격 인정신청을 하여 수급자격을 인정받고, 2012. 9. 3.~2013. 3. 17. 피고로부터 구직급여 3,920,000원을 지급받았다" -/
  f3 : w.recipient = some .self
  /-- [s16] 원문: "구직급여 3,920,000원을 회수한다는 내용의 통보" -/
  f5 : w.ordered = some 3920000
  /-- [s10] 원문: "구직급여 3,920,000원을 지급받았다" -/
  f6 : w.grossPaid = some 3920000

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.reqFact = some .reinstated → Ground w := by
  intro h
  simp only [Ground, hf.f2]
  refine ⟨⟨Or.inl hf.f1, Or.inl hf.f3, by simp [Unqualified, h, hf.f1]⟩, 3920000, 3920000, hf.f5, ?_, by decide⟩
  simp only [MistakeCap, h]
  exact hf.f6

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .jobseek
    measure := .refundMistake
    recipient := some .self
    reqFact := some .reinstated
    ordered := some 3920000
    grossPaid := some 3920000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2014GuHap1590
