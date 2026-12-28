import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2014-04-30 선고 2013다99942 (주주총회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_2014-04-30_2013다99942.md` (sha256 `1d00c433c7c36d37…`).
문장 대장: `docs/shmeet376/ledger/2013다99942.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2013Da99942

namespace I1

/-!
## 쟁점 2013다99942-1 — 보정용

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s19] 원문: "이 사건 결의가 부존재한다거나 무효라고 할 정도의 중대한 하자라고 볼 수 없다"

**미증명** (vocab_gap): 공동대표이사 가운데 한 사람이 단독으로 소집한 것을 Convenor로 옮길 수 없다. 권한 없는 사람인지가 다투어진 점이고 이사회 결의가 있었는지도 말하지 않아 ¬ NonexistGround를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "2011. 7. 29. 소외 6이 공동대표이사로서 임시주주총회를 소집하여 원고를 공동대표이사에서 해임하는 등의 이 사건 결의가 있었는데" -/
  f1 : w.meetingDate = some 20110729
  /-- [s17] 원문: "이때 주주명부상의 주주 소외 1(2,500주), 소외 5(500주), 소외 3(4,500주), 소외 4(2,500주) 전원이 출석하여 찬성하였고" -/
  f2 : w.held = some true
  /-- [s19] 원문: "종전 주주명부상의 나머지 주주인 소외 2에 대하여 소집통지하지 않았다" -/
  f3 : w.noticeScope = some .someOmitted

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ (w.held = some false ∨ w.noticeScope = some .mostOmitted ∨ w.noticeScope = some .noneNotified) := by
  simp [hf.f2, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20110729
    held := some true
    noticeScope := some .someOmitted }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2013Da99942
