import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 서울행정법원 2026-05-28 선고 2026구합50114 (육아휴직급여부지급처분취소청구의소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2026-05-28_2026구합50114.md` (sha256 `cf67a0b97990a00f…`).
문장 대장: `docs/empins70/ledger/2026구합50114.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2026GuHap50114

namespace I1

/-!
## 쟁점 2026구합50114-1 — 보정용

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s61] 원문: "이 사건 처분은 위법하므로, 취소되어야 한다"

이 판결이 스스로 세운 법리로 증명함: accrual30
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "제1차 육아휴직 부분에 대한 급여를 신청하였으나" -/
  f1 : w.program = .childcare
  /-- [s12] 원문: "부지급 결정을 하였다" -/
  f2 : w.measure = .denyChildcare
  /-- [s12] 원문: "육아휴직 종료일 이후 12개월 이후 신청하였다는 사유로" -/
  f3 : w.denyReason = some .filingPeriod
  /-- [s9] 원문: "2024. 3. 25.부터 2024. 4. 14.까지, 2024. 9. 1.부터 2025. 8. 10.까지 육아휴직을 분할하여 사용하였다" -/
  f4 : w.leaves = some [(20240325, 20240414), (20240901, 20250810)]
  /-- [s12] 원문: "앞선 제1차 육아휴직 부분에 대한 급여를 신청하였으나" -/
  f5 : w.claimedLeave = some (20240325, 20240414)
  /-- [s12] 원문: "2025. 5. 18. 앞선 제1차 육아휴직 부분에 대한 급여를 신청하였으나" -/
  f6 : w.benefitClaimOn = some 20250518

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s41] 원문: "원고의 제1차 육아휴직기간은 2024. 3. 25.부터 2024. 4. 14.까지로" -/
  a1 : leaveEnd w (20240325, 20240414) = 20240414
  /-- [s9] 원문: "2024. 9. 1.부터 2025. 8. 10.까지 육아휴직을 분할하여 사용하였다" -/
  a2 : leaveEnd w (20240901, 20250810) = 20250810

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoGround w := by
  simp only [NoGround, hf.f2, hf.f3]
  refine Or.inl ⟨(20240325, 20240414), 20250810, 20250518, hf.f5,
    ⟨_, _, (20240901, 20250810), hf.f4, hf.f5, by simp, by decide, ?_⟩, hf.f6, by unfold ByMonths; decide⟩
  rw [ha.a1, ha.a2]
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .childcare
    measure := .denyChildcare
    denyReason := some .filingPeriod
    leaves := some [(20240325, 20240414), (20240901, 20250810)]
    claimedLeave := some (20240325, 20240414)
    benefitClaimOn := some 20250518 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, leaveEnd]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2026GuHap50114
