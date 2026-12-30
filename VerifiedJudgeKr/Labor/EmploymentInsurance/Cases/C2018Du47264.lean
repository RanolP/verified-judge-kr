import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2021-03-18 선고 2018두47264 (육아휴직급여부지급등처분취소[육아휴직기간이 종료된 때부터 12개월 이내에 신청하도록 한 고용보험법 제70조 제2항이 강행규정인지, 훈시규정인지 여부])

원문: precedent-kr `일반행정/대법원/대법원_2021-03-18_2018두47264.md` (sha256 `6eff1c1e47f8ba9e…`).
문장 대장: `docs/empins70/ledger/2018두47264.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2018Du47264

namespace I1

/-!
## 쟁점 2018두47264-1 — 보정용

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s63] 원문: "그 신청기간이 지나면 권리를 상실하는 것이라고 보아야 한다"

**미증명** (no_facts): 처분사유(TimeBarred)에는 신청기간 경과 말고도 영 제94조의 연장 사유가 없다는 것(extensionReason = some false)과 일부 기간에 대해 이미 지급받지 않았다는 것(partPaidBefore = some false)이 필요한데, 두 가지를 말하는 구절이 판결문에 없다. 다툰 점은 신청기간이 강행규정인지이고 날짜는 다투지 않았으므로, 날짜만 말하는 FiledLate로는 다툰 점에 답하지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 휴직기간에 대한 육아휴직급여를 신청하였다" -/
  f1 : w.program = .childcare
  /-- [s11] 원문: "육아휴직급여 지급을 거부하는 처분" -/
  f2 : w.measure = .denyChildcare
  /-- [s11] 원문: "육아휴직 종료일부터 12개월이 지나 육아휴직급여를 신청하였다는 이유로" -/
  f3 : w.denyReason = some .filingPeriod
  /-- [s9] 원문: "2014. 10. 21. 자녀를 출산하여" -/
  f4 : w.childBornOn = some 20141021
  /-- [s9] 원문: "2014. 12. 30.부터 2015. 12. 29.까지 육아휴직을 하였다" -/
  f5 : w.leaves = some [(20141230, 20151229)]
  /-- [s10] 원문: "위 휴직기간에 대한 육아휴직급여를 신청하였다" -/
  f6 : w.claimedLeave = some (20141230, 20151229)
  /-- [s10] 원문: "원고는 2017. 2. 24. 피고에게" -/
  f7 : w.benefitClaimOn = some 20170224

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : FiledLate w ∧ ¬ FiledInTime w := by
  have he : leaveEnd w (20141230, 20151229) = some 20151229 := rfl
  have hl : FiledLate w :=
    ⟨(20141230, 20151229), 20151229, 20170224, hf.f6,
      ⟨_, _, (20141230, 20151229), _, _, hf.f5, hf.f6, by simp, rfl, he, he, by decide⟩, he, hf.f7, by unfold OverMonths; decide⟩
  exact ⟨hl, fun h => timely_not_late w h hl⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .childcare
    measure := .denyChildcare
    denyReason := some .filingPeriod
    childBornOn := some 20141021
    leaves := some [(20141230, 20151229)]
    claimedLeave := some (20141230, 20151229)
    benefitClaimOn := some 20170224 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2018Du47264
