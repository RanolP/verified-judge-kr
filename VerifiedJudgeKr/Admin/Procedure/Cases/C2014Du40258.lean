import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2019-05-30 선고 2014두40258 (명예전역선발취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2019-05-30_2014두40258.md` (sha256 `739fa06755079410…`).
문장 대장: `docs/admproc21/ledger/2014두40258.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2014Du40258

namespace I1

/-!
## 쟁점 2014두40258-1 — hold-out(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s14] 원문: "원심의 판단은 앞서 본 법리에 따른 것으로서"

**미증명** (other): 순환: 상고이유가 행정절차법의 적용범위를 다투었고, 성질상 행정절차를 거치기 곤란하거나 불필요한 처분이 아니라는 s13의 판단은 그 결론이어서 전제로 받지 않았다. 준하는 절차의 유무(equivalent, 설명서·소청 규정)를 말하는 구절도 없다. 본문 위반과 예외 사유의 부재는 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고에 대한 명예전역수당 지급대상자 선발결정을 취소하는 처분" -/
  f1 : w.act = .benefitWithdrawal
  /-- [s13] 원문: "원고에 대한 명예전역수당 지급대상자 선발결정을 취소하는 처분" -/
  f2 : w.person = .addressee
  /-- [s13] 원문: "공군참모총장이 2013. 2. 25.자로 원고에 대하여 ‘근신 3일’의 징계처분" -/
  f3 : 20130225 ≤ w.dispDate
  /-- [s13] 원문: "별도의 사전통지나 의견진술기회 부여 절차를 거치지 아니한 채" -/
  f4 : w.noticed = false
  /-- [s13] 원문: "별도의 사전통지나 의견진술기회 부여 절차를 거치지 아니한 채" -/
  f5 : w.opinionChance = false
  /-- [s13] 원문: "의견진술기회 부여 절차를 거치지 아니한 채" -/
  f6 : w.hearingHeld = false
  /-- [s13] 원문: "원고가 별도의 징계절차에서 자신의 비위행위에 대한 해명기회를 가졌다" -/
  f7 : w.grounds = [.admitted]
  /-- [s13] 원문: "원고에 대하여 전역인사명령(전역일자: 2013. 2. 28.)을 하였다가" -/
  f8 : w.subject = .civilService

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (NoticeLacking w ∧ ¬ NoticeExcused w) ∧ (OpinionLacking w ∧ ¬ HearingExcused w) := by
  have hA : Adverse w := by simp [Adverse, hf.f1]
  refine ⟨⟨⟨hA, Or.inl hf.f2, ?_⟩, ?_⟩, ⟨hA, Or.inl hf.f2, hf.f5, hf.f6⟩, ?_⟩
  · intro h; simp [NoticeDone, hf.f4] at h
  · simp [NoticeExcused, hf.f7, NoticeGround]
  · simp [HearingExcused, NoticeExcused, hf.f7, NoticeGround]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .benefitWithdrawal
    subject := .civilService
    dispDate := 20130226
    grounds := [.admitted] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2014Du40258
