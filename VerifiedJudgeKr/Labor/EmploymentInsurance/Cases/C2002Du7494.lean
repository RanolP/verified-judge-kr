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

이 판결이 스스로 세운 법리로 증명함: dormant_business
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "구직급여의 지급중지 및 반환을 명한 이 사건 처분" -/
  f1 : w.program = .jobseek
  /-- [s9] 원문: "반환을 명한 이 사건 처분" -/
  f2 : w.measure = .refundFraud
  /-- [s9] 원문: "1998. 8. 말경부터는 원고가 인터넷싸이트를 운영한다든지 또는 제3자가 위 인터넷싸이트로 접속하는 것은 불가능해졌지만, 원고는 자신의 이름으로 등록한 위 도메인(healthfood.co.kr)은 등록된 상태를 계속 유지한 사실, 이에 따라 건강식품 관련 사업을 하던 소외 회사의 고객은 소외 회사의 승낙을 받아 원고 명의로 등록된 위 도메인명을 일시 사용하여 자신의 인터넷싸이트로 포워딩(forwarding) 시키는 수단으로 이용하기도 한 사실, 그 후 성남세무서는 1999. 6. 30. 원고가 부가가치세나 소득세 신고를 전혀 하지 않는 등 사업실적이 없자 원고 명의의 사업자등록을 직권으로 말소시킨 사실" -/
  f3 : w.reqFact = some .dormantBusiness

theorem holding (w : World) (hf : Findings w) : NoGround w := by
  have h : NoFraud w := Or.inl (by simp [Entitled, hf.f3, hf.f1])
  simp only [NoGround, hf.f2]
  exact Or.inl h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .jobseek
    measure := .refundFraud
    reqFact := some .dormantBusiness }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2002Du7494
