import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2020-05-14 선고 2020도2564 (소하천정비법위반)

원문: precedent-kr `형사/대법원/대법원_2020-05-14_2020도2564.md` (sha256 `c8e8dca62f797339…`).
문장 대장: `docs/admproc21/ledger/2020도2564.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2020Do2564

namespace I1

/-!
## 쟁점 2020도2564-1 — hold-out(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s18] 원문: "적법한 사전통지를 하거나 의견제출 기회를 부여하였다고 보기 어렵고, 이를 정당화할 사유가 있다고 보기도 어렵다"

**미증명** (no_facts): 시정명령의 날짜를 말하는 구절이 없어 행정절차법 시행 뒤의 처분이라는 것(InForce)이 나오지 않는다. 청문을 했는지를 말하는 구절도 없다. 그 밖의 요건(본문 위반, 예외 사유 없음, 적용 제외 분야 아님)은 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "해당 인공구조물의 철거 및 원상복구를 명하는 시정명령" -/
  f1 : w.act = .command
  /-- [s15] 원문: "피고인에게 해당 인공구조물의 철거 및 원상복구를 명하는" -/
  f2 : w.person = .addressee
  /-- [s15] 원문: "소하천구역에 대한 인공구조물(집수정) 설치 및 점용에 대해 신고를 하지 않은" -/
  f3 : w.subject = .general
  /-- [s16] 원문: "사전통지를 하였거나 의견제출 기회를 주었다고 볼 만한 자료가 없고" -/
  f4 : w.noticed = false
  /-- [s16] 원문: "의견제출 기회를 주었다고 볼 만한 자료가 없고" -/
  f5 : w.opinionChance = false
  /-- [s16] 원문: "그러한 절차를 거치지 않을 예외적인 사정이 있었음을 뒷받침하는 자료 역시 찾아볼 수 없다" -/
  f6 : w.grounds = []

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoticeLacking w ∧ ¬ HearingExcused w ∧ ¬ ExcludedSubject w := by
  refine ⟨⟨by simp [Adverse, hf.f1], Or.inl hf.f2, ?_⟩, ?_, by simp [ExcludedSubject, hf.f3]⟩
  · intro h; simp [NoticeDone, hf.f4] at h
  · rintro (⟨g, hg, _⟩ | ⟨hg, _⟩) <;> simp [hf.f6] at hg

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2020Do2564
