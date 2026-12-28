import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2000-11-14 선고 99두5870 (지하수개발이용수리취소및원상복구명령취소)

원문: precedent-kr `일반행정/대법원/대법원_2000-11-14_99두5870.md` (sha256 `5f5ccf4c16855808…`).
문장 대장: `docs/admproc21/ledger/99두5870.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C99Du5870

namespace I1

/-!
## 쟁점 99두5870-1 — 보정용

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s10] 원문: "행정철차법상의 사전통지나 의견제출기회제공에 관한 법리오해나 심리미진 등의 위법이 있다고 할 수 없다"

**미증명** (other): 순환: 피고가 다툰 부칙 제2항의 진행 중인 처분이 아니라는 것(¬ w.wasPending)이 이 판결의 결론(쟁점 2)이어서 전제로 받지 않는다. 원심이 검토한 사정은 ‘등’으로 열거되어 전부라고 할 수 없고, 청문을 했는지를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 신고수리처분을 취소하고 원상복구명령을 발한" -/
  f1 : w.act = .benefitWithdrawal ∨ w.act = .command
  /-- [s9] 원문: "원고의 지하수개발·이용신고를 수리하였다가 1998. 2. 4. 위 신고수리처분을 취소하고" -/
  f2 : w.person = .addressee
  /-- [s9] 원문: "지하수개발·이용신고" -/
  f3 : w.subject = .general
  /-- [s9] 원문: "1998. 2. 4. 위 신고수리처분을 취소하고" -/
  f4 : w.dispDate = 19980204
  /-- [s9] 원문: "행정철차법에서 정한 사전통지를 하거나 의견제출의 기회를 제공하였다는 점을 인정할 증거가 없고" -/
  f5 : w.noticed = false
  /-- [s9] 원문: "의견제출의 기회를 제공하였다는 점을 인정할 증거가 없고" -/
  f6 : w.opinionChance = false
  /-- [s9] 원문: "행정지도방식에 의한 사전고지나 그에 따른 원고의 자진 폐공의 약속 등의 사유" -/
  f7 : .admitted ∈ w.grounds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoticeLacking w ∧ ¬ ExcludedSubject w ∧ ¬ NoticeGround w .admitted := by
  refine ⟨⟨?_, Or.inl hf.f2, ?_⟩, by simp [ExcludedSubject, hf.f3], fun h => h⟩
  · rcases hf.f1 with h | h <;> simp [Adverse, h]
  · intro h; simp [NoticeDone, hf.f5] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := 19980204
    grounds := [.admitted] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99두5870-2 — 보정용

법원의 결론: 행정절차법의 처분 절차가 적용된다
[s11] 원문: "이 사건 처분에 위 법 부칙 제2항이 적용된다고는 할 수 없어"

**미증명** (other): 순환: 처분일이 1998. 1. 1. 뒤라는 것은 사실에서 나오지만, 법 시행 당시 진행 중인 처분이 아니었다는 것(¬ w.wasPending)이 다툰 결론 그 자체여서 전제로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 신고수리처분을 취소하고 원상복구명령을 발한" -/
  f1 : w.act = .benefitWithdrawal ∨ w.act = .command
  /-- [s9] 원문: "원고의 지하수개발·이용신고를 수리하였다가 1998. 2. 4. 위 신고수리처분을 취소하고" -/
  f2 : w.person = .addressee
  /-- [s9] 원문: "지하수개발·이용신고" -/
  f3 : w.subject = .general
  /-- [s9] 원문: "1998. 2. 4. 위 신고수리처분을 취소하고" -/
  f4 : w.dispDate = 19980204

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Disposition w ∧ ¬ ExcludedSubject w ∧ 19980101 ≤ w.dispDate := by
  refine ⟨?_, by simp [ExcludedSubject, hf.f3], by simp [hf.f4]⟩
  rcases hf.f1 with h | h <;> simp [Disposition, h]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := 19980204 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.Procedure.Cases.C99Du5870
