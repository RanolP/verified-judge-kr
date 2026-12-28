import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2021-06-03 선고 2015두49481 (육아휴직급여일부부지급처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2021-06-03_2015두49481.md` (sha256 `493c84279e6249c1…`).
문장 대장: `docs/empins70/ledger/2015두49481.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2015Du49481

namespace I1

/-!
## 쟁점 2015두49481-1 — 검증용(사후 검증)

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s21] 원문: "원고들의 신청을 반려한 이 사건 처분 전부를 취소할 수밖에 없다"

**미증명** (rule_gap): 처분이 위법한 이유는 상여금 등을 통상임금에서 빼고 산정한 급여만 지급하고도 추가 지급을 거부했다는 것이다. 규칙은 육아휴직 급여액 산정(통상임금의 범위)과 차액 청구를 담지 않고, DenyReason에도 "급여가 모두 지급되었다"에 해당하는 사유가 없다. 신청기간 경과를 처분사유로 들었다는 구절도 없어 NoGround의 신청기간 갈래를 쓸 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "그 기간 중 10회에 걸쳐 육아휴직급여를 분할 지급받은 사실" -/
  f1 : w.program = .childcare
  /-- [s13] 원문: "원고 1은 2010. 11. 15.부터 2011. 11. 14.까지 육아휴직을 허용받아 실시하면서" -/
  f2 : w.claimedLeave = some (20101115, 20111114)
  /-- [s13] 원문: "그 기간 중 10회에 걸쳐 육아휴직급여를 분할 지급받은 사실" -/
  f3 : w.partPaidBefore = some true
  /-- [s13] 원문: "2014. 1. 3. 피고에게" -/
  f4 : w.benefitClaimOn = some 20140103

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고 1은 2010. 11. 15.부터 2011. 11. 14.까지 육아휴직을 허용받아 실시하면서" -/
  a1 : leaveEnd w (20101115, 20111114) = 20111114

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : SavedByPartClaim w := by
  exact ⟨hf.f3, _, _, hf.f2, hf.f4, by rw [ha.a1]; unfold ByMonths; decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .childcare
    claimedLeave := some (20101115, 20111114)
    partPaidBefore := some true
    benefitClaimOn := some 20140103 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, leaveEnd]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2015Du49481
