import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 서울행정법원 2016-11-24 선고 2016구단60150 (육아휴직급여부지급처분취소및육아휴직급여지급)

원문: precedent-kr `일반행정/하급심/서울행정법원_2016-11-24_2016구단60150.md` (sha256 `e74b28ad0c4a069b…`).
문장 대장: `docs/empins70/ledger/2016구단60150.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2016GuDan60150

namespace I1

/-!
## 쟁점 2016구단60150-1 — 보정용

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s35] 원문: "원고의 신청을 불승인 한 피고의 이 사건 처분은 위법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "육아휴직 급여 지급신청을 하였고" -/
  f1 : w.program = .childcare
  /-- [s13] 원문: "원고의 신청을 불승인하는 처분" -/
  f2 : w.measure = .denyChildcare
  /-- [s13] 원문: "1차 육아휴직 종료일로부터 청구기간인 12개월이 경과하였다는 이유로" -/
  f3 : w.denyReason = some .filingPeriod
  /-- [s9] 원문: "2013. 1. 15.~2014. 1. 14. 기간 동안 첫째 자녀에 관한 육아휴직(이하 ‘1차 육아휴직’이라고 한다)을 부여받아 사용하였다" -/
  f4 : w.claimedLeave = some (20130115, 20140114)
  /-- [s10] 원문: "2013. 1. 15.~2013. 3. 14. 기간(2개월) 동안의 육아휴직 급여를 신청하여 육아휴직 급여 1,410,040원을 지급받았다" -/
  f5 : w.partPaidBefore = some true
  /-- [s13] 원문: "원고는 2015. 6. 30. 피고에게" -/
  f6 : w.benefitClaimOn = some 20150630

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "2013. 1. 15.~2014. 1. 14. 기간 동안 첫째 자녀에 관한 육아휴직(이하 ‘1차 육아휴직’이라고 한다)을 부여받아 사용하였다" -/
  a1 : leaveEnd w (20130115, 20140114) = 20140114

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoGround w := by
  simp only [NoGround, hf.f2, hf.f3]
  exact Or.inr ⟨hf.f5, _, _, hf.f4, hf.f6, by rw [ha.a1]; unfold ByMonths; decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .childcare
    measure := .denyChildcare
    denyReason := some .filingPeriod
    claimedLeave := some (20130115, 20140114)
    partPaidBefore := some true
    benefitClaimOn := some 20150630 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, leaveEnd]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2016GuDan60150
