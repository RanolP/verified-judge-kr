import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2026-02-12 선고 2025두35466 (지원금등추가징수등처분취소청구의소)

원문: precedent-kr `일반행정/대법원/대법원_2026-02-12_2025두35466.md` (sha256 `ac1061140feb5ea3…`).
문장 대장: `docs/admproc21/ledger/2025두35466.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2025Du35466

namespace I1

/-!
## 쟁점 2025두35466-1 — hold-out(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s22] 원문: "원심의 판단은 앞서 본 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 처분의 이름·근거 법령과 처분일이 판결문의 문장에 없어(사건명에만 있음) 적용 범위(Covered)를 끌어낼 수 없다. 본문 위반과 예외 부재(사전통지 거절 의사는 예외가 아니라는 자기 법리)까지만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "피고가 원고에 대하여" -/
  f1 : w.person = .addressee
  /-- [s21] 원문: "별도의 사전통지나 의견진술 기회 부여 절차를 거치지 아니한 채" -/
  f2 : w.noticed = false
  /-- [s21] 원문: "별도의 사전통지나 의견진술 기회 부여 절차를 거치지 아니한 채" -/
  f3 : w.opinionChance = false
  /-- [s21] 원문: "의견진술 기회 부여 절차를 거치지 아니한 채" -/
  f4 : w.hearingHeld = false
  /-- [s21] 원문: "원고 대표자가 전화로 처분의 사전통지 절차를 받지 않겠다는 의사를 표시하였다고 하더라도" -/
  f5 : w.grounds = [.refusedNotice]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "당사자에게 의무를 과하거나 권익을 제한하는 이 사건 각 처분" -/
  a1 : Adverse w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : NoticeLacking w ∧ ¬ NoticeExcused w ∧ OpinionLacking w ∧ ¬ HearingExcused w := by
  have hn : ¬ NoticeExcused w := by
    rintro ⟨g, hg, h⟩
    simp [hf.f5] at hg
    subst hg
    exact h
  refine ⟨⟨ha.a1, Or.inl hf.f1, ?_⟩, hn, ⟨ha.a1, Or.inl hf.f1, hf.f3, hf.f4⟩, ?_⟩
  · intro h; simp [NoticeDone, hf.f2] at h
  · rintro (h | ⟨hg, _⟩)
    · exact hn h
    · simp [hf.f5] at hg

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .moneyOrder
    grounds := [.refusedNotice] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨?_, ?_⟩ <;> constructor <;> simp [model, World.base, Adverse]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2025Du35466
