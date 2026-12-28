import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2016-08-17 선고 2016다222996 (주주총회결의무효확인등)

원문: precedent-kr `민사/대법원/대법원_2016-08-17_2016다222996.md` (sha256 `ae2e3781dd6238e3…`).
문장 대장: `docs/shmeet376/ledger/2016다222996.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2016Da222996

namespace I1

/-!
## 쟁점 2016다222996-1 — 검증용(사후 검증)

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s16] 원문: "원심의 위와 같은 판단은 앞서 본 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 총회일을 말하는 구절이 없다. QuorumMet은 총회일이 있어야 선다(1996. 10. 1. 전후로 정족수가 다르다). 총회일이 언제이든 정족수를 채웠다는 것은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "소외 3을 감사로 선임하는 이 사건 결의가 이루어진 사실" -/
  f1 : w.matter = some .auditorElection
  /-- [s14] 원문: "피고 회사가 발행한 총 1,000주" -/
  f2 : w.total = some 1000
  /-- [s15] 원문: "발행주식총수의 3%(30주)를 초과하는 주식에 관해서는 의결권이 없으므로 의결권이 있는 발행주식총수는 90주" -/
  f3 : w.auditorExcess = some 910
  /-- [s14] 원문: "원고, 소외 1, 소외 2가 참석하여 개최된 피고 회사의 임시주주총회" -/
  f4 : w.present = some 90
  /-- [s15] 원문: "찬성한 주식 수는 소외 1과 소외 2의 각 30주 합계 60주" -/
  f5 : w.votesFor = some 60

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, w.meetingDate = some d → QuorumMet w := by
  intro d hd
  refine ⟨d, .auditorElection, 1000, 90, 60, hd, hf.f1, hf.f2, hf.f4, hf.f5, ?_⟩
  simp only [base, hf.f3, Meets, level, Option.getD]
  split <;> constructor <;> omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    matter := some .auditorElection
    total := some 1000
    auditorExcess := some 910
    present := some 90
    votesFor := some 60 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2016Da222996
