import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1969-09-02 선고 67다1705_1706 (회사해산행위취소(본소)·임시주주총회부존재확인등(참가소))

원문: precedent-kr `민사/대법원/대법원_1969-09-02_67다1705_1706.md` (sha256 `a4741d13f8ea3160…`).
문장 대장: `docs/shmeet376/ledger/67다1705_1706.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C67Da1705_1706

namespace I1

/-!
## 쟁점 67다1705_1706-1 — hold-out(사후 검증)

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s12] 원문: "문제의 총회나 이사회가 개최된 사실이 없다거나 무권리자에 의하여 소집된 것이 아니라고 확정한 이상"

**미증명** (no_facts): 순환: 소집권 없는 사람이 소집했는지가 다투어졌고, 소집자의 권한을 말하는 구절은 '적법한 소집권자에 의하여 소집되어'(s10)라는 결론뿐이어서 convenor로 받지 않았다. 이사회의 소집 결의와 소집통지의 범위를 말하는 구절도 없어 ¬ NonexistGround가 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1965.6.25자 각 그 임시주주총회를 개최 하여" -/
  f1 : w.held = some true
  /-- [s10] 원문: "1965.6.25자 각 그 임시주주총회를 개최 하여" -/
  f2 : w.meetingDate = some 19650625

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.held ≠ some false := by
  simp [hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    held := some true
    meetingDate := some 19650625 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C67Da1705_1706
