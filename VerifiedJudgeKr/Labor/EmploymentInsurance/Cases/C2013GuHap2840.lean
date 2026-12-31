import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 울산지방법원 2014-04-24 선고 2013구합2840 (고용보험수급자격불인정처분취소)

원문: precedent-kr `일반행정/하급심/울산지방법원_2014-04-24_2013구합2840.md` (sha256 `685828ad3a6850e2…`).
문장 대장: `docs/empins70/ledger/2013구합2840.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2013GuHap2840

namespace I1

/-!
## 쟁점 2013구합2840-1 — 보정용

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s24] 원문: "원고의 구직급여 수급기간은 이미 만료되었으므로 이에 반하는 원고의 주장은 이유 없다"

**미증명** (rule_gap): 순환: 다툰 점은 이직일이 관계사 전출일(2010. 10. 1.)인지 해외법인 퇴직일(2012. 11. 30.)인지다. 이직일(leftOn)을 2010. 10. 1.로 말하는 구절은 법원의 결론(s24, s25)뿐이다. 전적이면 종전 근로관계가 단절된다는 법리(95다29970, 97누5435)는 근로자가 동의한 유효한 전적일 것을 요건으로 하는데, 원고는 퇴직할 의사가 없었다고 다투었고 판결은 전출이라고만 적을 뿐 전적이라거나 동의가 있었다고 인정하지 않았다. 퇴직금 지급, 새 근로계약, 피보험자격 상실신고, 이의가 없었던 사정(s19, s20, s26)은 고용관계가 끝났는지를 종합 판단하는 재료일 뿐이다. 수급기간이 늘어나는 사유가 없다는 구절도 없다. 이직일이 2010. 10. 1.이면 수급기간이 지났다는 조건부 명제만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "고용보험 수급자격 인정신청을 하였으나" -/
  f1 : w.program = .jobseek
  /-- [s10] 원문: "2013. 5. 30. 고용보험 수급자격 불인정처분(이하 ‘이 사건 처분’이라 한다)을 하였다" -/
  f2 : w.measure = .denyQualification
  /-- [s10] 원문: "실업급여는 이직일 다음 날부터 12개월 내인 수급기간 내에 지급되는데 원고가 2010. 9. 30. 소외 1 회사를 퇴직하였고 그로부터 12개월이 지난 후에 위 신청을 하였다는 이유로" -/
  f3 : w.denyReason = some .benefitYear
  /-- [s10] 원문: "원고는 2013. 5. 6. 피고에게 고용보험 수급자격 인정신청을 하였으나" -/
  f4 : w.qualifiedClaimOn = some 20130506

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.leftOn = some 20101001 → BenefitYearOver w := by
  intro h
  exact ⟨20101001, 20130506, h, hf.f4, by unfold OverMonths; decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .jobseek
    measure := .denyQualification
    denyReason := some .benefitYear
    qualifiedClaimOn := some 20130506 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2013GuHap2840
