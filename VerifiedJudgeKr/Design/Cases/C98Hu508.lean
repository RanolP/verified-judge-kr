import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1998-09-04 선고 98후508 (의장등록무효)

원문: precedent-kr `특허/대법원/대법원_1998-09-04_98후508.md` (sha256 `5f9fd43bbad0c03f…`).
문장 대장: `docs/design33/ledger/98후508.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C98Hu508

namespace I1

/-!
## 쟁점 98후508-1 — 보정용

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s11] 원문: "이 사건 등록의장은 그 출원 전에 국외에서 반포된 인용의장과 유사한 의장이므로 의장법 제5조 제1항 제3호에 위배되어 등록된 것이라는 취지에서 그 등록을 무효라고 판단한 조치는 정당한 것으로 수긍이 가고"

**미증명** (vocab_gap): 순환: 상고이유가 다툰 유사 여부에 대한 결론(w.similar, s8)과, 반포되었다는 판단에서 나오는 ¬ w.confined를 받아야만 선다. 출원 전 발행, 국외 간행물을 세는 점, 예외가 거론되지 않은 점만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그 출원 전인 1991. 5. 17. 일본국에서 발행된" -/
  f1 : w.priorDate = some 19910517
  /-- [s8] 원문: "그 출원 전인 1991. 5. 17." -/
  f2 : ∃ f, w.filed = some f ∧ 19910517 < f
  /-- [s8] 원문: "갑 제4호증("ALFA FRAME SYSTEM"이라는 상품카탈로그 제26면)에 기재된 인용의장" -/
  f3 : w.channel = some .printed
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.priority = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.graceInvoked = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BeforeFiling w ∧ ChannelCounts w ∧ ¬ GraceApplies w := by
  obtain ⟨f, hw, hlt⟩ := hf.f2
  exact ⟨by simp only [BeforeFiling, hf.f4]; exact Or.inr ⟨f, 19910517, hw, hf.f1, hlt⟩,
    by simp only [ChannelCounts, hf.f3]; exact Or.inr ⟨f, hw, Nat.le_trans (by decide) (Nat.le_of_lt hlt)⟩, not_grace_of_not_raised w hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19910518
    priorDate := some 19910517
    channel := some .printed }

theorem consistent : Findings model := by
  exact ⟨rfl, ⟨19910518, rfl, by decide⟩, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98후508-2 — 보정용

법원의 결론: 선행디자인이 출원 전에 공지되었거나 반포된 간행물에 실렸다
[s11] 원문: "원심이 인용의장이 기재된 갑 제4호증의 발행일자 무렵 그것이 반포되었음을 전제로"

**미증명** (vocab_gap): 순환: 규칙의 Public은 카탈로그 법리 말고도 ¬ w.confined(비밀을 지킬 사람들만 본 것이 아니다)를 따로 요구한다. 판결문에는 이것을 따로 말한 문장이 없고, 다툰 결론인 "반포되었다"를 받아야만 선다. 그 한 가지를 빼고는 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그 출원 전인 1991. 5. 17. 일본국에서 발행된" -/
  f1 : w.priorDate = some 19910517
  /-- [s8] 원문: "그 출원 전인 1991. 5. 17." -/
  f2 : ∃ f, w.filed = some f ∧ 19910517 < f
  /-- [s8] 원문: "갑 제4호증("ALFA FRAME SYSTEM"이라는 상품카탈로그 제26면)에 기재된 인용의장" -/
  f3 : w.channel = some .printed
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.priority = none
  /-- [s8] 원문: "일본국에서 발행된 갑 제4호증("ALFA FRAME SYSTEM"이라는 상품카탈로그 제26면)" -/
  f5 : w.catalogMade = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BeforeFiling w ∧ ChannelCounts w ∧ (w.confined ∨ Public w) := by
  obtain ⟨f, hw, hlt⟩ := hf.f2
  refine ⟨by simp only [BeforeFiling, hf.f4]; exact Or.inr ⟨f, 19910517, hw, hf.f1, hlt⟩,
    by simp only [ChannelCounts, hf.f3]; exact Or.inr ⟨f, hw, Nat.le_trans (by decide) (Nat.le_of_lt hlt)⟩, ?_⟩
  by_cases hc : w.confined
  · exact Or.inl hc
  · exact Or.inr ⟨hc, Or.inr (Or.inr (Or.inl ⟨hf.f3, Or.inl hf.f5⟩))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19910518
    priorDate := some 19910517
    channel := some .printed
    catalogMade := true }

theorem consistent : Findings model := by
  exact ⟨rfl, ⟨19910518, rfl, by decide⟩, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Design.Cases.C98Hu508
