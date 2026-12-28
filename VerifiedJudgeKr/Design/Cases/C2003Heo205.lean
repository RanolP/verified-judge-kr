import VerifiedJudgeKr.Design.Rules

/-!
# 특허법원 2003-05-23 선고 2003허205 (등록무효(의))

원문: precedent-kr `특허/하급심/특허법원_2003-05-23_2003허205.md` (sha256 `1d4d8e1de2208b90…`).
문장 대장: `docs/design33/ledger/2003허205.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2003Heo205

namespace I1

/-!
## 쟁점 2003허205-1 — hold-out(사후 검증)

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s56] 원문: "이 사건 등록의장은 그 출원 전에 국내에서 공지된 인용의장 1과 유사한 의장으로서 의장법 제5조 제1항 제3호에 해당하여 신규성이 없으므로"

**미증명** (vocab_gap): 순환: 원고가 다툰 두 의장의 유사(w.similar)를 법원 판단(s53)에서 그대로 받아야만 선다. 인용의장 1이 출원 전에 국내에서 나왔고 예외 주장이 없다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2000. 7. 15./2001. 4. 26." -/
  f1 : w.filed = some 20000715
  /-- [s19] 원문: "1999. 5. 28./2000. 1. 25." -/
  f2 : w.priorDate = some 20000125
  /-- [s50] 원문: "국내에서 의장으로 등록되어 공지된" -/
  f3 : w.channel = some .known
  /-- [s50] 원문: "국내에서 의장으로 등록되어 공지된" -/
  f4 : w.place = some .domestic
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.priority = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.graceInvoked = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BeforeFiling w ∧ ChannelCounts w ∧ ¬ GraceApplies w := by
  refine ⟨?_, ?_, not_grace_of_not_raised w hf.f6⟩
  · simp [BeforeFiling, hf.f1, hf.f2, hf.f5]
  · simp [ChannelCounts, hf.f3, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20000715
    priorDate := some 20000125
    channel := some .known
    place := some .domestic }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C2003Heo205
