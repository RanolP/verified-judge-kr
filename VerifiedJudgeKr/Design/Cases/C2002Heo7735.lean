import VerifiedJudgeKr.Design.Rules

/-!
# 특허법원 2003-06-12 선고 2002허7735 (등록무효(의))

원문: precedent-kr `특허/하급심/특허법원_2003-06-12_2002허7735.md` (sha256 `b354a914732456a4…`).
문장 대장: `docs/design33/ledger/2002허7735.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2002Heo7735

namespace I1

/-!
## 쟁점 2002허7735-1 — hold-out(사후 검증)

법원의 결론: 선행디자인이 출원 전에 공지되었거나 반포된 간행물에 실렸다
[s31] 원문: "그 무렵 국내에서 공연히 실시된 것이라고 할 것이다"

**미증명** (vocab_gap): 순환: 피고가 공연실시를 다투었다. 규칙의 Public은 비밀을 지킬 의무가 없다는 평가(¬ w.confined)를 요구하는데 '별다른 비밀유지 의무가 없는'(s31)은 그 다툰 쟁점에 대한 법원의 판단이고, 다툼이 없었다는 말이 없다. 납품받은 연료통 제조사가 동종업자라는 말도 없다. 출원 전 국내의 일이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "그 출원 전에 국내에서 공연히 실시된 의장인 인용의장" -/
  f1 : w.priorBeforeFiling = some true
  /-- [s31] 원문: "국내에서 공연히 실시된" -/
  f2 : w.channel = some .known
  /-- [s31] 원문: "국내에서 공연히 실시된" -/
  f3 : w.place = some .domestic
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.priority = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BeforeFiling w ∧ ChannelCounts w := by
  refine ⟨?_, ?_⟩
  · simp [BeforeFiling, hf.f1, hf.f4]
  · simp [ChannelCounts, hf.f2, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorBeforeFiling := some true
    channel := some .known
    place := some .domestic }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002허7735-2 — hold-out(사후 검증)

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s37] 원문: "의장법 제5조 제1항 제3호에 위반하여 등록된 것이므로 같은 법 제68조 제1항 제1호에 의하여 그 등록이 무효로 되어야 할 것인바"

**미증명** (vocab_gap): 순환: 피고가 다툰 두 의장의 유사(w.similar, s35)와 공연실시(s31)를 법원 판단에서 그대로 받아야만 선다. 출원 전 국내의 일이고 예외 주장이 없다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "그 출원 전에 국내에서 공연히 실시된 의장인 인용의장" -/
  f1 : w.priorBeforeFiling = some true
  /-- [s31] 원문: "국내에서 공연히 실시된" -/
  f2 : w.channel = some .known
  /-- [s31] 원문: "국내에서 공연히 실시된" -/
  f3 : w.place = some .domestic
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.priority = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.graceInvoked = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BeforeFiling w ∧ ChannelCounts w ∧ ¬ GraceApplies w := by
  refine ⟨?_, ?_, not_grace_of_not_raised w hf.f5⟩
  · simp [BeforeFiling, hf.f1, hf.f4]
  · simp [ChannelCounts, hf.f2, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorBeforeFiling := some true
    channel := some .known
    place := some .domestic }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Design.Cases.C2002Heo7735
