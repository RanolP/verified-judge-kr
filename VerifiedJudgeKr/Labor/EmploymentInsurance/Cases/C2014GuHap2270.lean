import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 서울행정법원 2014-07-03 선고 2014구합2270 (고용보험수급자격불인정처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2014-07-03_2014구합2270.md` (sha256 `bac67ca7693c1198…`).
문장 대장: `docs/empins70/ledger/2014구합2270.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2014GuHap2270

namespace I1

/-!
## 쟁점 2014구합2270-1 — 보정용

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s43] 원문: "이와 다른 전제에 선 이 사건 처분은 위법하다"

**미증명** (rule_gap): 순환: 다툰 점은 부서이동으로 근로조건(임금)이 2개월 이상 낮아지는지다. 월 280만 원과 150만 원은 실적급을 넣은 금액이어서, 이를 월 임금(wageBefore, wageAfter)으로 옮기려면 실적급이 임금이라는 다툰 판단(s42 ①-④)과 비교 기준에 관한 판단(s42 ⑥)을 받아야 한다. 2개월 이상(loweredMonths)도 "2개월 이상 근로조건 저하가 발생할 것이 장래에 확정된 경우"라는 결론 구절(s42)에만 있다. 규칙에는 실적급이 임금인지, 부서이동 때 저하 기간을 어떻게 세는지의 법리가 없다. 그 값들이 주어지면 처분사유가 없다는 조건부 명제만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "고용보험 수급자격 인정신청을 하였다" -/
  f1 : w.program = .jobseek
  /-- [s11] 원문: "고용보험 수급자격 불인정처분을 하였다" -/
  f2 : w.measure = .denyQualification
  /-- [s11] 원문: "정당한 사유에 해당하지 아니하는 자기 사정으로 이직하는 경우에 해당하므로 고용보험법 제58조에 정한 수급자격 제한사유가 있다’는 이유로" -/
  f3 : w.denyReason = some .leaveReason
  /-- [s9] 원문: "2013. 2. 26.경 이 사건 회사로부터 멀티부서로 이동할 것을 지시받고 같은 달 28일 퇴사하였다" -/
  f4 : w.leaveKind = some .resigned

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (∃ n b a, w.loweredMonths = some n ∧ 2 ≤ n ∧ w.wageBefore = some b ∧ w.wageAfter = some a ∧ a < b) → NoGround w := by
  intro h
  simp only [NoGround, hf.f2, hf.f3]
  exact Or.inl ⟨hf.f4, Or.inl h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .jobseek
    measure := .denyQualification
    denyReason := some .leaveReason
    leaveKind := some .resigned }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2014GuHap2270
