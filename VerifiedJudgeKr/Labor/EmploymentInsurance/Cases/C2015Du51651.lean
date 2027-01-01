import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2017-08-23 선고 2015두51651 (육아휴직급여제한및반환ㆍ추가징수처분취소(육아휴직 중 해외 체류 등을 원인으로 한 육아휴직 급여 제한 및 반환처분 등이 적법한지 여부가 다투어진 사건))

원문: precedent-kr `일반행정/대법원/대법원_2017-08-23_2015두51651.md` (sha256 `9c82422aa0818309…`).
문장 대장: `docs/empins70/ledger/2015두51651.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2015Du51651

namespace I1

/-!
## 쟁점 2015두51651-1 — 보정용

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s25] 원문: "이 사건 처분은 전부 위법하므로"

이 판결이 스스로 세운 법리로 증명함: fraud_def, strict_fraud
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "육아휴직 급여 중" -/
  f1 : w.program = .childcare
  /-- [s23] 원문: "8,078,400원의 반환명령" -/
  f2 : w.measure = .refundFraud
  /-- [s33] 원문: "원고는 육아휴직 급여 신청서 각 항목에 대하여 사실대로 작성하여 피고에게 제출하였을 뿐이고, 적극적으로 허위사실을 기재하거나 기재사항을 누락한 사실은 없다" -/
  f3 : w.act = some .truthful

theorem holding (w : World) (hf : Findings w) : NoGround w ∧ NoGround { w with measure := .withhold } ∧ NoGround { w with measure := .levy } := by
  have h : NoFraud w := Or.inr (Or.inl (Or.inl hf.f3))
  refine ⟨?_, ?_, ?_⟩
  · simp only [NoGround, hf.f2]; exact Or.inl h
  · exact Or.inl h
  · exact Or.inl h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .childcare
    measure := .refundFraud
    act := some .truthful }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2015Du51651
