import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1995-11-24 선고 95누4599 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-11-24_95누4599.md` (sha256 `c88f87e16b167680…`).
문장 대장: `docs/pit_onehouse/ledger/95누4599.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C95Nu4599

namespace I2

/-!
## 쟁점 95누4599-2 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s22] 원문: "원고의 이 사건 주택의 양도로 인한 소득이 위 법조 소정의 이른바 "1세대1주택"의 양도로 인하여 발생하는 비과세소득에 해당하지 아니한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: divorce_transfer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s15] 원문: "부부가 이혼을 하게 되어 남편이 아내에 대한 위자료를 지급하기 위한 방법으로 자신의 소유인 주택의 소유권을 이전하는 것" -/
  f3 : ∃ d, w.inLieu = some d
  /-- [s22] 원문: "소외 이종호에게 이를 양도하였으므로, 원고의 이 사건 주택의 양도로 인한 소득" -/
  f4 : w.subject = .house
  /-- [s22] 원문: "1992. 1. 24. 소외 이종호에게 이를 양도하였으므로" -/
  f5 : w.transfer = some 19920124
  /-- [s21] 원문: "원고가 1991. 3. 11. 이 사건 주택을 그의 남편인 소외" -/
  f6 : ∀ d, w.inLieu = some d → d = 19910311

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w.received := by
  obtain ⟨d, hd⟩ := hf.f3
  have := hf.f6 d hd
  subst this
  apply not_oneHouse_of_not_period
  intro ⟨e, hr, hp⟩
  simp [World.received, hd, RefDate, hf.f4, hf.f5] at hr
  subst hr
  simp [World.received, hd, PeriodBy, On, Off, HoldBy, plusYears, hf.f2, hf.f5] at hp

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    inLieu := some 19910311
    transfer := some 19920124 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ⟨19910311, ?_⟩, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.OneHouse.Cases.C95Nu4599
