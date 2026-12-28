import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2009-01-30 선고 2008두16155 (정규임용취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2009-01-30_2008두16155.md` (sha256 `70c87a0fbadcb8e7…`).
문장 대장: `docs/admproc21/ledger/2008두16155.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2008Du16155

namespace I1

/-!
## 쟁점 2008두16155-1 — 보정용

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s38] 원문: "이 사건 처분은 절차상 하자가 있어 위법하다고 할 것이다"

**미증명** (other): 순환: 이 판결에서 다툰 점이 공무원 인사 처분인 이 처분이 제3조 제2항 제9호로 적용에서 빠지는지와 제21조 제4항의 예외인지여서, 성질상 곤란·불필요하지 않다(¬ w.unfit), 준하는 절차가 없다(¬ w.equivalent), 예외에 해당하지 않는다는 s34~s37의 판단을 전제로 받지 않았다. 의견제출 쪽은 청문도 하지 않았다는 구절이 없어 OpinionLacking도 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 정규임용처분을 취소한 사실" -/
  f1 : w.act = .statusLoss
  /-- [s9] 원문: "2007. 6. 21. 원고에 대하여" -/
  f2 : w.person = .addressee
  /-- [s9] 원문: "원고를 정규공무원으로 임용한 사실" -/
  f3 : w.subject = .civilService
  /-- [s10] 원문: "2007. 7. 30. 이 사건 정규임용처분을 취소한 사실" -/
  f4 : w.dispDate = 20070730
  /-- [s38] 원문: "원고에게 처분의 사전통지를 하거나 의견제출의 기회를 부여하지 아니한 이상" -/
  f5 : w.noticed = false
  /-- [s38] 원문: "원고에게 처분의 사전통지를 하거나 의견제출의 기회를 부여하지 아니한 이상" -/
  f6 : w.opinionChance = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoticeLacking w := by
  refine ⟨by simp [Adverse, hf.f1], Or.inl hf.f2, ?_⟩
  intro h
  simp [NoticeDone, hf.f5] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .statusLoss
    subject := .civilService
    dispDate := 20070730 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2008Du16155
