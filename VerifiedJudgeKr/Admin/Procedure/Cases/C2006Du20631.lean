import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2007-09-21 선고 2006두20631 (진급낙천처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2007-09-21_2006두20631.md` (sha256 `bfc7e7a3e7f3224b…`).
문장 대장: `docs/admproc21/ledger/2006두20631.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2006Du20631

namespace I1

/-!
## 쟁점 2006두20631-1 — 보정용

법원의 결론: 의견제출(제22조 제3항) 절차를 어겼다
[s10] 원문: "피고가 이 사건 처분을 함에 있어 원고에게 의견제출의 기회를 부여하지 아니한 이상, 이 사건 처분은 절차상 하자가 있어 위법하다"

**미증명** (other): 순환: 군인 인사 처분이 제3조 제2항 제9호의 적용 제외에 드는지가 이 판결의 다툼이다. 성질상 곤란·불필요하지 않고 준하는 절차를 정한 규정도 없다는 s10의 판단은 그 결론이어서 전제로 받지 않았다. 본문 위반과 예외 사유의 부재는 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고에 대한 대령진급 선발을 취소하는 이 사건 처분을 한 사실" -/
  f1 : w.act = .benefitWithdrawal
  /-- [s9] 원문: "원고에 대한 대령진급 선발을 취소하는 이 사건 처분을 한 사실" -/
  f2 : w.person = .addressee
  /-- [s9] 원문: "군인사법 제31조 등에 기하여 원고에 대한 대령진급 선발을 취소하는" -/
  f3 : w.subject = .civilService
  /-- [s9] 원문: "2004. 11. 30. 군인사법 제31조 등에 기하여" -/
  f4 : w.dispDate = 20041130
  /-- [s9] 원문: "따로 의견제출 기회나 소명기회 등을 전혀 부여받지 못한 사실" -/
  f5 : w.opinionChance = false
  /-- [s9] 원문: "따로 의견제출 기회나 소명기회 등을 전혀 부여받지 못한 사실" -/
  f6 : w.hearingHeld = false
  /-- [s10] 원문: "원고가 수사과정 및 징계과정에서 자신의 비위행위에 대한 해명기회를 가졌다" -/
  f7 : w.grounds = [.admitted]

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OpinionLacking w ∧ ¬ HearingExcused w := by
  refine ⟨⟨by simp [Adverse, hf.f1], Or.inl hf.f2, hf.f5, hf.f6⟩, ?_⟩
  simp [HearingExcused, NoticeExcused, hf.f7, NoticeGround]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .benefitWithdrawal
    subject := .civilService
    dispDate := 20041130
    grounds := [.admitted] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2006Du20631
