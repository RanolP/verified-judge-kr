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

이 판결이 스스로 세운 법리로 증명함: continuation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그달 21. 9:30경 예정된 개최시각에" -/
  f1 : w.meetingDate = some 19840721
  /-- [s9] 원문: "발행할 주식의 총수를 360,000주로부터 650,000주로 변경하는 내용의 정관변경안건" -/
  f2 : w.matter = some .charterAmend
  /-- [s9] 원문: "출석주식총수 214,793주" -/
  f3 : w.present = some 214793
  /-- [s9] 원문: "207,793주의 찬성으로 위 정관변경안이 가결되었다" -/
  f4 : w.votesFor = some 207793
  /-- [s9] 원문: "위 각 계속회의 개최에 관하여는 그 선행회의에서 개최기일을 정하여 속행결의를 하였던 사실이 인정된다" -/
  f5 : w.continued = some true
  /-- [s9] 원문: "동일안건 토의를 위하여 그달 7. 계속회를 개최키로 결의하였고" -/
  f6 : w.sameAgenda = some true
  /-- [s9] 원문: "원고들측의 반대로 의결을 하지 못하고" -/
  f7 : w.votedEarlier = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "당초의 회의일로부터 상당한 기간내에" -/
  a1 : w.gapReasonable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Continuation w := by
  exact ⟨hf.f5, hf.f6, hf.f7, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19840721
    matter := some .charterAmend
    present := some 214793
    votesFor := some 207793
    continued := some true
    sameAgenda := some true
    votedEarlier := some false
    gapReasonable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C87DaKa3200
