import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2025-07-17 선고 2021도11886 (근로기준법위반[근로자가 시내버스회사 단체협약에서 정한 휴가 청구에 관한 기한을 지나 연차를 지정하자 사용자가 연차를 반려한 사건])

원문: precedent-kr `형사/대법원/대법원_2025-07-17_2021도11886.md` (sha256 `8b8c3f002878504c…`).
문장 대장: `docs/overt56/ledger/2021도11886.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2021Do11886

namespace I1

/-!
## 쟁점 2021도11886-1 — 검증용(사후 검증)

법원의 결론: 청구한 시기에 휴가를 줄 의무가 없다
[s30] 원문: "피고인이 이 사건 근로자가 지정한 휴가 시기에 휴가를 주지 않은 것은 근로기준법 제60조 제5항에 따라 적법하게 시기변경권을 행사함에 따른 것이라고 봄이 상당하므로"

이 판결이 스스로 세운 법리로 증명함: late_leave_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "‘2019. 7. 8. 오후 휴가를 사용하겠다.’고 하였으나" -/
  f1 : w.requested = some true
  /-- [s14] 원문: "피고인이 시기변경권을 행사하여 휴가를 부여하지 않은 것" -/
  f2 : w.timeChanged = some true
  /-- [s13] 원문: "시내버스 운송사업의 특성, 공익성 등에 비추어" -/
  f3 : w.routeBus = some true
  /-- [s22] 원문: "체결한 단체협약은 ‘근로자는 휴가신청을 3일 전에 서면으로 제출하여야 한다.’고 규정하고 있다" -/
  f4 : w.claimDeadline = some true
  /-- [s14] 원문: "이 사건 근로자는 위 규정에서 정한 기한이 지나 휴가를 신청하였으므로" -/
  f5 : w.claimLate = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s37] 원문: "이 사건 규정에서 정한 기한을 준수할 수 없었던 불가피한 사정이 있었음은 확인되지 않는다" -/
  a1 : ¬ w.lateUnavoidable
  /-- [s41] 원문: "시기변경권 행사를 위법하다고 평가할 수 있는 특별한 사정이 인정된다고 보기도 어렵다" -/
  a2 : ¬ w.changeAbusive

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoGrant w := by
  have _ := hf.f1
  exact Or.inr (Or.inr ⟨Or.inr ⟨hf.f3, hf.f4, hf.f5, ha.a1, ha.a2⟩, hf.f2⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    requested := some true
    timeChanged := some true
    routeBus := some true
    claimDeadline := some true
    claimLate := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2021Do11886
