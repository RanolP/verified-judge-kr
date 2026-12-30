import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 1973-11-22 선고 73노1258 (공용서류은익·공문서위조·동행사및특정범죄가중처벌등에관한법률위반피고사건)

원문: precedent-kr `형사/하급심/서울고등법원_1973-11-22_73노1258.md` (sha256 `7cdbc25211f8aba8…`).
문장 대장: `docs/agg3/ledger/73노1258.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C73No1258

namespace I1

/-!
## 쟁점 73노1258-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s21] 원문: "마땅히 위 법률 제2조 제1항 제1호에 따라 의율해야 할 것이므로"

**미증명** (no_facts): 순환: 검사의 항소이유가 두 차례의 수수가 포괄일죄인지였으므로 s21의 '같은 범의의 계속하에 … 나누어 수수'를 전제로 받을 수 없다. 또 제1심 선고일이 적혀 있지 않다. 1980. 12. 18. 시행본에서는 500만 원이 제2호로 가벼워지므로 재판시를 모르면 제1호가 서지 않는다. 판결 자신의 선고일은 대장의 문장에 없어 출처로 쓸 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "판시 3의 뇌물수수의 점은 특정범죄가중처벌등에 관한 법률 제2조 제1항 제1호, 형법 제131조 제2항에 각 해당하는 바" -/
  f1 : w.law = .bribe
  /-- [s29] 원문: "형법 제131조 제2항" -/
  f2 : w.base = some .bribery
  /-- [s27] 원문: "돈 3,500,000원을 그해 2.초순 일자불상경 20:00경 서울역 구내식당에서 동인으로부터 돈 1,500,000원" -/
  f3 : w.acts = [⟨.cash 3500000, .self, none, none, none⟩, ⟨.cash 1500000, .self, none, none, none⟩]
  /-- [s27] 원문: "합계 돈 5,000,000원을 제공받고" -/
  f4 : w.exhaustive = true
  /-- [s21] 원문: "2호에 나누어 수수한 것" -/
  f5 : w.multi = some true
  /-- [s27] 원문: "피고인 1은 1971.1.말일 일자불상경" -/
  f6 : w.startedNotBefore = some 19710101
  /-- [s27] 원문: "그해 2.초순 일자불상경" -/
  f7 : w.endedNotBefore = some 19710201
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.endedOn = none
  /-- [s27] 원문: "공소외 5로부터 돈 3,500,000원을 그해 2.초순 일자불상경 20:00경 서울역 구내식당에서 동인으로부터" -/
  f9 : w.giversDiffer = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.foreignGiver ≠ some true → w.singleIntent → w.sameMethod → ∀ j, w.lowerOn = some j → 19710201 ≤ j → j < 19801218 → Meets w 1 := by
  intro hF
  intro hs hm j hj h1 h2
  have k0 : ¬ (19801218 : Nat) ≤ j := fun h => absurd (Nat.lt_of_le_of_lt h h2) (by decide)
  have k1 : ¬ (19901231 : Nat) ≤ j := fun h => absurd (Nat.lt_of_le_of_lt h h2) (by decide)
  have k2 : ¬ (20060330 : Nat) ≤ j := fun h => absurd (Nat.lt_of_le_of_lt h h2) (by decide)
  refine ⟨by simp [Covered, hf.f1, hf.f2], fun _ h => absurd h hF, 5000000, ⟨1, 5000000, 3, 10⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f5, Or.inr ⟨hs, hm, Or.inl ⟨hf.f1, by rw [hf.f9]; decide⟩⟩⟩, Or.inr (Or.inr ⟨19710101, Or.inr hf.f6, by simp only [coveredFrom, hf.f1, hf.f2]; decide⟩), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f8, hf.f7, hj]
    exact ⟨h1, by simp [lightest, versionAt, versions, List.filter, k0, k1, k2, Version.bracket, List.find?], by simp [versions, List.filter, k0, k1, k2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 3500000, .self, none, none, none⟩, ⟨.cash 1500000, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    startedNotBefore := some 19710101
    endedNotBefore := some 19710201
    giversDiffer := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 73노1258-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s29] 원문: "판시 3의 뇌물수수의 점은 특정범죄가중처벌등에 관한 법률 제2조 제1항 제1호, 형법 제131조 제2항에 각 해당하는 바"

**미증명** (no_facts): 제1심 선고일이 적혀 있지 않다. 1980. 12. 18. 시행본에서는 500만 원이 제2호로 가벼워지므로 재판시를 모르면 제1호가 서지 않는다. 판결 자신의 선고일은 대장의 문장에 없어 출처로 쓸 수 없다. 뇌물을 받은 사실 자체가 피고인 2의 항소이유여서 baseCrime도 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "판시 3의 뇌물수수의 점은 특정범죄가중처벌등에 관한 법률 제2조 제1항 제1호, 형법 제131조 제2항에 각 해당하는 바" -/
  f1 : w.law = .bribe
  /-- [s29] 원문: "형법 제131조 제2항" -/
  f2 : w.base = some .bribery
  /-- [s27] 원문: "공소외 5로부터 돈 5,000,000원을 제공받아" -/
  f3 : w.acts = [⟨.cash 5000000, .self, none, none, none⟩]
  /-- [s27] 원문: "공소외 5로부터 돈 5,000,000원을 제공받아" -/
  f4 : w.exhaustive = true
  /-- [s27] 원문: "○○여관에서 공소외 5로부터 돈 5,000,000원을 제공받아" -/
  f5 : w.multi = some false
  /-- [s27] 원문: "피고인 2는 그해 1.중손 일자불상경" -/
  f6 : w.endedNotBefore = some 19710101
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.endedOn = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.foreignGiver ≠ some true → ∀ j, w.lowerOn = some j → 19710101 ≤ j → j < 19801218 → Meets w 1 := by
  intro hF
  intro j hj h1 h2
  have k0 : ¬ (19801218 : Nat) ≤ j := fun h => absurd (Nat.lt_of_le_of_lt h h2) (by decide)
  have k1 : ¬ (19901231 : Nat) ≤ j := fun h => absurd (Nat.lt_of_le_of_lt h h2) (by decide)
  have k2 : ¬ (20060330 : Nat) ≤ j := fun h => absurd (Nat.lt_of_le_of_lt h h2) (by decide)
  refine ⟨by simp [Covered, hf.f1, hf.f2], fun _ h => absurd h hF, 5000000, ⟨1, 5000000, 3, 10⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, by rw [hf.f1]; intro h; cases h⟩, Or.inr (Or.inl hf.f5), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f7, hf.f6, hj]
    exact ⟨h1, by simp [lightest, versionAt, versions, List.filter, k0, k1, k2, Version.bracket, List.find?], by simp [versions, List.filter, k0, k1, k2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 5000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    endedNotBefore := some 19710101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C73No1258
