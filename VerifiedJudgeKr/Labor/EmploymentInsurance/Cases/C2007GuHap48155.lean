import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 서울행정법원 2008-04-29 선고 2007구합48155 (육아휴직급여부지급처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2008-04-29_2007구합48155.md` (sha256 `45b40c2a7fcbc693…`).
문장 대장: `docs/empins70/ledger/2007구합48155.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2007GuHap48155

namespace I1

/-!
## 쟁점 2007구합48155-1 — 보정용

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s32] 원문: "육아휴직급여 신청기간을 도과하였음을 이유로 부지급결정을 한 것은 적법하다"

이 판결이 스스로 세운 법리로 증명함: leave_until_one
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "육아휴직급여(이하 ‘육아휴직급여’라 한다) 지급을 신청하였다" -/
  f1 : w.program = .childcare
  /-- [s12] 원문: "육아휴직급여 부지급결정을 통지하였다" -/
  f2 : w.measure = .denyChildcare
  /-- [s12] 원문: "육아휴직 종료일 이후 6개월 이후 신청하였다는 이유로" -/
  f3 : w.denyReason = some .filingPeriod
  /-- [s10] 원문: "2004. 11. 17. 출생한 원고의 영아" -/
  f4 : w.childBornOn = some 20041117
  /-- [s10] 원문: "2005. 9. 13.부터 2006. 9. 12.까지 육아휴직을 부여받았다" -/
  f5 : w.leaves = some [(20050913, 20060912)]
  /-- [s10] 원문: "2005. 9. 13.부터 2006. 9. 12.까지 육아휴직을 부여받았다" -/
  f6 : w.claimedLeave = some (20050913, 20060912)
  /-- [s11] 원문: "원고는 2006. 9. 26. 피고에게" -/
  f7 : w.benefitClaimOn = some 20060926

theorem holding (w : World) (hf : Findings w) : FiledLate w := by
  have he : leaveEnd w (20050913, 20060912) = some 20051116 := by
    simp only [leaveEnd, hf.f4]; decide
  have hr : reach30 w 0 [(20050913, 20060912)] = some (20050913, 20060912) := by
    simp only [reach30, spanDays, he]; decide
  exact ⟨(20050913, 20060912), 20051116, 20060926, hf.f6,
    ⟨_, _, _, _, _, hf.f5, hf.f6, by simp, hr, he, he, by decide⟩, he, hf.f7, by unfold OverMonths; decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .childcare
    measure := .denyChildcare
    denyReason := some .filingPeriod
    childBornOn := some 20041117
    leaves := some [(20050913, 20060912)]
    claimedLeave := some (20050913, 20060912)
    benefitClaimOn := some 20060926 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2007GuHap48155
