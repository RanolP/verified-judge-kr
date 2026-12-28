import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1989-05-23 선고 88다카16690 (주주총회결의무효재확인)

원문: precedent-kr `민사/대법원/대법원_1989-05-23_88다카16690.md` (sha256 `cd1b6760abb11faf…`).
문장 대장: `docs/shmeet376/ledger/88다카16690.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C88DaKa16690

namespace I1

/-!
## 쟁점 88다카16690-1 — hold-out(사후 검증)

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s10] 원문: "이 사건 주주총회의결의 취소사유가 될 수 있을지언정 무효 또는 부존재사유는 되지 않는다고 한 원심의 판단은 정당하다"

**미증명** (no_facts): 총회를 소집한 사람이 소집권자인지 말하는 구절이 없다. 이사회 결의가 없으므로 소집자가 무권한이면 규칙상 부존재사유가 되어, 이를 모르면 ¬ NonexistGround가 나오지 않는다. 무효사유가 아니라는 부분도 결의 내용에 관한 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 임시주주총회가 정관상 요구되는 이사회의 결의없이 소집되었고" -/
  f1 : w.boardDecided = some false
  /-- [s10] 원문: "주주인 원고를 제외한 나머지 주주들에게만 소집통지를 하여" -/
  f2 : w.noticeScope = some .someOmitted
  /-- [s10] 원문: "원고의 참석없이 결의가 이루어졌지만" -/
  f3 : w.held = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : CancelGround w ∧ w.held ≠ some false ∧ w.noticeScope ≠ some .mostOmitted ∧ w.noticeScope ≠ some .noneNotified := by
  exact ⟨Or.inl (Or.inl hf.f1), by simp [hf.f3], by simp [hf.f2], by simp [hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    boardDecided := some false
    noticeScope := some .someOmitted
    held := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C88DaKa16690
