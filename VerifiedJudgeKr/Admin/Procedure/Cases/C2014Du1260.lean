import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2016-11-09 선고 2014두1260 (보조금반환등취소)

원문: precedent-kr `일반행정/대법원/대법원_2016-11-09_2014두1260.md` (sha256 `a9702fed3d35d03c…`).
문장 대장: `docs/admproc21/ledger/2014두1260.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2014Du1260

namespace I1

/-!
## 쟁점 2014두1260-1 — 검증용(사후 검증)

법원의 결론: 행정절차법의 처분 절차가 적용된다
[s24] 원문: "이 사건 평가인증취소처분에 행정절차법이 적용됨을 전제로 판단한 것은 정당하고"

**미증명** (other): 순환: 「보육사업안내」의 절차 규정이 제3조 제1항의 ‘다른 법률에 특별한 규정이 있는 경우’가 아니라는 것(¬ w.isSpecialLaw)이 다툰 결론 그 자체여서 전제로 받지 않는다. 평가인증취소처분의 날짜도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "이 사건 평가인증취소처분" -/
  f1 : w.act = .benefitWithdrawal
  /-- [s28] 원문: "이 사건 평가인증취소처분은 이로 인하여 원고에 대한 인건비 등 보조금 지급이 중단되는 등" -/
  f2 : w.subject = .general
  /-- [s22] 원문: "보건복지부장관이 작성한「보육사업안내」에 평가인증취소의 절차에 관한 사항을 일부 정하고 있다" -/
  f3 : .specialLaw ∈ w.grounds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Disposition w ∧ ¬ ExcludedSubject w := by
  exact ⟨by simp [Disposition, hf.f1], by simp [ExcludedSubject, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .benefitWithdrawal
    grounds := [.specialLaw] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014두1260-2 — 검증용(사후 검증)

법원의 결론: 사전통지(제21조) 절차를 어겼다
[s28] 원문: "구 행정절차법 제21조 제1항에 따른 사전통지를 거치지 않은 이 사건 평가인증취소처분은 위법하다고 판단하였다"

**미증명** (no_facts): 제3조 제1항의 특별한 규정이 아니라는 판단은 쟁점 1에서 다툰 결론이고, 든 예외 사정의 전부를 말하는 구절이 없다. 평가인증취소처분의 날짜도 판결문에 없다(s13의 2012. 3. 14.은 다른 처분의 날짜다). 본문 위반과, 다른 처분 때의 의견제출 기회가 예외가 되지 않는다는 것만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "이 사건 평가인증취소처분" -/
  f1 : w.act = .benefitWithdrawal
  /-- [s28] 원문: "이 사건 평가인증취소처분은 이로 인하여 원고에 대한 인건비 등 보조금 지급이 중단되는 등" -/
  f2 : w.subject = .general
  /-- [s12] 원문: "원고가 운영하는 이 사건 어린이집" -/
  f3 : w.person = .addressee
  /-- [s28] 원문: "사전통지를 거치지 않은 이 사건 평가인증취소처분" -/
  f4 : w.noticed = false
  /-- [s28] 원문: "보조금 반환명령 당시 사전통지 및 의견제출의 기회가 부여되었다 하더라도" -/
  f5 : .admitted ∈ w.grounds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoticeLacking w ∧ ¬ NoticeGround w .admitted := by
  refine ⟨⟨by simp [Adverse, hf.f1], Or.inl hf.f3, ?_⟩, fun h => h⟩
  intro h; simp [NoticeDone, hf.f4] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .benefitWithdrawal
    grounds := [.admitted] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.Procedure.Cases.C2014Du1260
