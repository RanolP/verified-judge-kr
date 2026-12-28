import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 서울고등법원 1996-08-29 선고 96구6297 (변상금부과처분취소)

원문: precedent-kr `일반행정/하급심/서울고등법원_1996-08-29_96구6297.md` (sha256 `8218760d28b43c58…`).
문장 대장: `docs/admappeal27/ledger/96구6297.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C96Gu6297

namespace I1

/-!
## 쟁점 96구6297-1 — hold-out(사후 검증)

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s18] 원문: "행정처분이 있은 날로부터 180일이 도과되기 전에는 적법하게 행정심판을 제기할 수 있다고 할 것이므로"

**미증명** (vocab_gap): 처분 때 기간을 알리지 않았다가 뒤(1995. 7. 26.)에 질의를 받고 "안 날로부터 60일 이내"라고 회시한 사실을 옮길 어휘가 없다. 다툰 점이 바로 그 회시로 불고지가 치유되는가이므로 w.notice = some .missing으로 두면 다툰 결론을 전제로 받게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "1995. 10. 28. 행정심판을 제기하고" -/
  f1 : w.filed = some 19951028
  /-- [s17] 원문: "원고는 이 사건 처분의 고지서를 1995. 7. 1. 수령하고" -/
  f2 : w.acted = some 19950701
  /-- [s18] 원문: "피고가 이 사건 처분을 서면으로 하면서 처분 당시에 행정심판법 제42조 제1항에서 정한 고지의무를 위반한 후, 처분이 송달됨으로써 원고가" -/
  f3 : w.thirdParty = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.actedMonths = none
  /-- [s17] 원문: "원고는 이 사건 처분의 고지서를 1995. 7. 1. 수령하고" -/
  f5 : w.known = some (.received 19950701 .self)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.notice = some .missing → Timely w := by
  intro h
  exact timely_of_unnotified w (Or.inl hf.f1) ⟨h, hf.f3⟩ (Or.inl ⟨19950701, hf.f2, Or.inl ⟨hf.f4, within_of w (by decide)⟩⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19951028
    acted := some 19950701
    thirdParty := some false
    known := some (.received 19950701 .self) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C96Gu6297
