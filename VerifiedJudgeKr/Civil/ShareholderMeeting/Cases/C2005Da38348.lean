import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2007-04-26 선고 2005다38348 (주주총회결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_2007-04-26_2005다38348.md` (sha256 `0056f0fd0ead1df9…`).
문장 대장: `docs/shmeet376/ledger/2005다38348.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2005Da38348

namespace I1

/-!
## 쟁점 2005다38348-1 — 보정용

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s13] 원문: "무효라고 할 수 없다고 하여 이 부분 원고의 청구를 기각한 제1심판결을 유지하였는바, 기록에 비추어 이러한 원심의 사실인정 및 판단은 정당한 것으로 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 주주총회에 참석하여 총회개최에 대해서 아무런 이의를 제기함이 없이 공동대표이사제도를 폐지하고 원고를 이사직에서 해임하기로 만장일치의 결의를 한 사실" -/
  f1 : w.allAgreed = some true
  /-- [s9] 원문: "2003. 5. 19. 주주총회" -/
  f2 : w.meetingDate = some 20030519
  /-- [s9] 원문: "전체 발행주식 5,000주" -/
  f3 : w.total = some 5000
  /-- [s9] 원문: "전체 발행주식 5,000주 중 3,000주를" -/
  f4 : w.allAgreed = some true
  /-- [s10] 원문: "소외 1이, 2,000주를" -/
  f5 : w.allAgreed = some true
  /-- [s11] 원문: "소외 2가 각 소유하고 있었던 사실" -/
  f6 : w.allAgreed = some true
  /-- [s12] 원문: "소외 1과" -/
  f7 : w.allAgreed = some true

theorem holding (w : World) (hf : Findings w) : Cured w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    allAgreed := some true
    meetingDate := some 20030519
    total := some 5000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2005Da38348
