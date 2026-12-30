import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1989-02-14 선고 87다카3200 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_1989-02-14_87다카3200.md` (sha256 `6858243757d6ea42…`).
문장 대장: `docs/shmeet376/ledger/87다카3200.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C87DaKa3200

namespace I1

/-!
## 쟁점 87다카3200-1 — hold-out(사후 검증)

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s11] 원문: "별도의 소집절차를 밟을 필요가 없었음이 명백하다"

**미증명** (rule_gap): 규칙에 총회의 연기·속행(제372조)이 없다. 속행결의로 이어진 계속회는 당초 회의와 동일성이 있어 소집절차가 필요 없다는 법리와, 의결하지 않은 안건은 부결된 것이 아니라는 판단을 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그달 21. 9:30경 예정된 개최시각에" -/
  f1 : w.meetingDate = some 19840721
  /-- [s9] 원문: "발행할 주식의 총수를 360,000주로부터 650,000주로 변경하는 내용의 정관변경안건" -/
  f2 : w.matter = some .charterAmend
  /-- [s9] 원문: "출석주식총수 214,793주" -/
  f3 : w.present = some 214793
  /-- [s9] 원문: "207,793주의 찬성으로 위 정관변경안이 가결되었다" -/
  f4 : w.votesFor = some 207793

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19840721
    matter := some .charterAmend
    present := some 214793
    votesFor := some 207793 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C87DaKa3200
