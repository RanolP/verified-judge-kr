import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2003-09-23 선고 2002두7494 (실업급여지급중지및반환처분재결취소)

원문: precedent-kr `일반행정/대법원/대법원_2003-09-23_2002두7494.md` (sha256 `81b004a00781e694…`).
문장 대장: `docs/empins70/ledger/2002두7494.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2002Du7494

namespace I1

/-!
## 쟁점 2002두7494-1 — 보정용

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s10] 원문: "원심의 위와 같은 인정과 판단은 정당하고"

**미증명** (vocab_gap): 순환: 다툰 점은 사업을 계속했는지, 사실상 폐업 상태였는지다. reqFact의 dormantBusiness 값에 그 판단이 들어 있고, 수급기간 동안 사실상 폐업 상태였다는 말은 원심의 판단 구절(s9 뒷부분)에만 있다. 인정사실(사이트 폐쇄, 도메인 유지, 신고 실적이 없어 직권말소)을 그대로 담을 어휘가 없다. 사실상 폐업이면 부정이 아니라는 조건부 명제만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "구직급여의 지급중지 및 반환을 명한 이 사건 처분" -/
  f1 : w.program = .jobseek
  /-- [s9] 원문: "반환을 명한 이 사건 처분" -/
  f2 : w.measure = .refundFraud

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.reqFact = some .dormantBusiness → NoGround w := by
  intro h
  have h : NoFraud w := Or.inl (by simp [Entitled, h, hf.f1])
  simp only [NoGround, hf.f2]
  exact Or.inl h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .jobseek
    measure := .refundFraud
    reqFact := some .dormantBusiness }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2002Du7494
