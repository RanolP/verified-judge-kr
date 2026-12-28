import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1992-02-28 선고 91도3364 (특정범죄가중처벌등에관한법률위반(뇌물),공갈,배임수재)

원문: precedent-kr `형사/대법원/대법원_1992-02-28_91도3364.md` (sha256 `d2cb692e26e82886…`).
원심: 서울고등법원 1991-12-06 선고 91노2997, precedent-kr `형사/하급심/서울고등법원_1991-12-06_91노2997.md` (sha256 `0f3cabb4efe4eb9d…`).
문장 대장: `docs/agg3/ledger/91도3364.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C91Do3364

namespace I1

/-!
## 쟁점 91도3364-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s20] 원문: "피고인 A, C를 특정범죄가중처벌등에관한법률의 뇌물죄로 의율한 제1심판결을 그대로 유지하는 한편"

**미증명** (no_facts): 원심판결을 더해도 피고인 A(원심의 피고인 7)가 받은 돈의 합계와 날짜가 없다. 원심은 '원심판시 제2의 다.'의 3억 원만 적고 나머지는 제1심의 범죄사실을 가리킨다. 그래서 exhaustive와 행위일이 서지 않고, 여러 수수를 묶는 범의의 단일성을 말한 구절도 없다. 본죄의 성립(직무관련성·뇌물성)이 다툰 점이어서 baseCrime도 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "피고인 A, C를 특정범죄가중처벌등에관한법률의 뇌물죄로 의율한 제1심판결을 그대로 유지하는 한편" -/
  f1 : w.law = .bribe
  /-- [s13] 원문: "피고인들은 각각 그 직무에 관하여 뇌물을 수수하였다" -/
  f2 : w.base = some .bribery
  /-- [s4] 원문: "서울고등법원 1991.12.6. 선고" -/
  f3 : w.lowerOn = some 19911206
  /-- [원심 서울고등법원 1991-12-06 선고 91노2997 · a124] 원문: "직무와 관련하여 금 3억 원을 수수한 후"
  상급심이 수긍함: [s14] "위 뇌물전액을 수수하였다고 보아야 할것이므로, 같은 취지의 원심의 판단도 옳다" -/
  f4 : ⟨.cash 300000000, .self, none, none, none⟩ ∈ w.acts
  /-- [원심 서울고등법원 1991-12-06 선고 91노2997 · a381] 원문: "피고인 7에 대한 각 수개의 행위는 각각 포괄하여"
  상급심이 수긍함: [s13] "피고인들은 각각 그 직무에 관하여 뇌물을 수수하였다고 인정한 데에 소론과 같은 위법은 없다" -/
  f5 : w.multi = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    lowerOn := some 19911206
    acts := [⟨.cash 300000000, .self, none, none, none⟩]
    multi := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91도3364-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s20] 원문: "피고인 A, C를 특정범죄가중처벌등에관한법률의 뇌물죄로 의율한 제1심판결을 그대로 유지하는 한편"

**미증명** (no_facts): 원심판결을 더해도 피고인 C(원심의 피고인 8)가 받은 액수와 날짜를 적은 구절이 없다(항소를 기각하고 제1심의 범죄사실을 가리킬 뿐이다). 적용한 호도 의율한 구절에는 없다. 본죄의 성립(직무관련성·뇌물성)이 다툰 점이어서 baseCrime도 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "피고인 A, C를 특정범죄가중처벌등에관한법률의 뇌물죄로 의율한 제1심판결을 그대로 유지하는 한편" -/
  f1 : w.law = .bribe
  /-- [s13] 원문: "피고인들은 각각 그 직무에 관하여 뇌물을 수수하였다" -/
  f2 : w.base = some .bribery
  /-- [s4] 원문: "서울고등법원 1991.12.6. 선고" -/
  f3 : w.lowerOn = some 19911206

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    lowerOn := some 19911206 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 91도3364-3 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s20] 원문: "피고인 D를 같은 죄로 의율하였으므로"

**미증명** (no_facts): 원심판결에서 액수(자기앞수표 30,000,000원)와 제2호는 확인되지만 받은 날짜가 없다(제1심의 범죄사실을 가리킨다). 행위가 하나인지 말한 구절도 없다. 본죄의 성립(직무관련성·뇌물성)이 다툰 점이어서 baseCrime도 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "특정범죄가중처벌등에관한법률의 뇌물죄로 의율한 제1심판결을 그대로 유지하는 한편 피고인 D를 같은 죄로 의율하였으므로" -/
  f1 : w.law = .bribe
  /-- [s13] 원문: "피고인들은 각각 그 직무에 관하여 뇌물을 수수하였다" -/
  f2 : w.base = some .bribery
  /-- [s4] 원문: "서울고등법원 1991.12.6. 선고" -/
  f3 : w.lowerOn = some 19911206
  /-- [원심 서울고등법원 1991-12-06 선고 91노2997 · a425] 원문: "3이 받은 각 자기앞수표 30,000,000원"
  상급심이 수긍함: [s20] "피고인 D를 같은 죄로 의율하였으므로" -/
  f4 : w.acts = [⟨.cash 30000000, .self, none, none, none⟩]
  /-- [원심 서울고등법원 1991-12-06 선고 91노2997 · a425] 원문: "3이 받은 각 자기앞수표 30,000,000원"
  상급심이 수긍함: [s20] "피고인 D를 같은 죄로 의율하였으므로" -/
  f5 : w.exhaustive = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.foreignGiver ≠ some true → w.multi = some false → ∀ e, w.endedOn = some e → 19801218 ≤ e → e ≤ 19911206 → Meets w 2 := by
  intro hF hM e he h1 h2
  have k1 : (19660326 : Nat) ≤ e := Nat.le_trans (by decide) h1
  have k2 : ¬ e < (19660326 : Nat) := Nat.not_lt.mpr k1
  have k3 : ¬ e < (19801218 : Nat) := Nat.not_lt.mpr h1
  have k5 : ¬ (20060330 : Nat) ≤ e := fun h => absurd (Nat.le_trans h h2) (by decide)
  by_cases h3 : (19901231 : Nat) ≤ e
  · have k4 : ¬ e < (19901231 : Nat) := Nat.not_lt.mpr h3
    refine ⟨by simp [Covered, hf.f1, hf.f2], fun _ h => absurd h hF, 30000000, ⟨2, 10000000, 1, 5⟩, ⟨hf.f5, ?_⟩, ?_, rfl⟩
    · simp only [hf.f1]
      exact ⟨Or.inl ⟨hM, by rw [hf.f1]; intro h; cases h⟩, Or.inr (Or.inl hM), by simp [countedActs, hf.f1, hf.f4, sumActs, Gain.value]⟩
    · simp only [Applies, hf.f1, he, hf.f3]
      refine ⟨h2, ?_⟩
      simp [lightest, versionAt, versions, List.filter, k1, k2, k3, k4, k5, h1, h3, Version.bracket, List.find?, weight]
  · have k4 : e < (19901231 : Nat) := Nat.lt_of_not_le h3
    refine ⟨by simp [Covered, hf.f1, hf.f2], fun _ h => absurd h hF, 30000000, ⟨2, 10000000, 1, 5⟩, ⟨hf.f5, ?_⟩, ?_, rfl⟩
    · simp only [hf.f1]
      exact ⟨Or.inl ⟨hM, by rw [hf.f1]; intro h; cases h⟩, Or.inr (Or.inl hM), by simp [countedActs, hf.f1, hf.f4, sumActs, Gain.value]⟩
    · simp only [Applies, hf.f1, he, hf.f3]
      refine ⟨h2, ?_⟩
      simp [lightest, versionAt, versions, List.filter, k1, k2, k3, k4, k5, h1, h3, Version.bracket, List.find?, weight]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    lowerOn := some 19911206
    acts := [⟨.cash 30000000, .self, none, none, none⟩]
    exhaustive := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 91도3364-4 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s13] 원문: "피고인들은 각각 그 직무에 관하여 뇌물을 수수하였다고 인정한 데에 소론과 같은 위법은 없다"

**미증명** (no_facts): 피고인 F가 자기앞수표를 받은 날짜를 적은 구절이 대법원 판결에도 원심판결에도 없다. 본죄의 성립(직무관련성·뇌물성)이 다툰 점이어서 baseCrime도 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 1991-12-06 선고 91노2997 · a376] 원문: "특가법 제2조 제1항 제2호"
  상급심이 수긍함: [s13] "피고인들은 각각 그 직무에 관하여 뇌물을 수수하였다고 인정한 데에 소론과 같은 위법은 없다" -/
  f1 : w.law = .bribe
  /-- [s13] 원문: "피고인들은 각각 그 직무에 관하여 뇌물을 수수하였다" -/
  f2 : w.base = some .bribery
  /-- [s4] 원문: "서울고등법원 1991.12.6. 선고" -/
  f3 : w.lowerOn = some 19911206
  /-- [s15] 원문: "자기앞수표 10,000,000원을 교부하였는데" -/
  f4 : w.acts = [⟨.cash 10000000, .self, none, none, none⟩]
  /-- [원심 서울고등법원 1991-12-06 선고 91노2997 · a426] 원문: "피고인 4가 받은 자기앞수표 10,000,000원"
  상급심이 수긍함: [s13] "피고인들은 각각 그 직무에 관하여 뇌물을 수수하였다고 인정한 데에 소론과 같은 위법은 없다" -/
  f5 : w.exhaustive = true
  /-- [s15] 원문: "청탁을 하면서 자기앞수표 10,000,000원을 교부하였는데" -/
  f6 : w.multi = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.foreignGiver ≠ some true → ∀ e, w.endedOn = some e → 19801218 ≤ e → e ≤ 19911206 → Meets w 2 := by
  intro hF e he h1 h2
  have k1 : (19660326 : Nat) ≤ e := Nat.le_trans (by decide) h1
  have k2 : ¬ e < (19660326 : Nat) := Nat.not_lt.mpr k1
  have k3 : ¬ e < (19801218 : Nat) := Nat.not_lt.mpr h1
  have k5 : ¬ (20060330 : Nat) ≤ e := fun h => absurd (Nat.le_trans h h2) (by decide)
  by_cases h3 : (19901231 : Nat) ≤ e
  · have k4 : ¬ e < (19901231 : Nat) := Nat.not_lt.mpr h3
    refine ⟨by simp [Covered, hf.f1, hf.f2], fun _ h => absurd h hF, 10000000, ⟨2, 10000000, 1, 5⟩, ⟨hf.f5, ?_⟩, ?_, rfl⟩
    · simp only [hf.f1]
      exact ⟨Or.inl ⟨hf.f6, by rw [hf.f1]; intro h; cases h⟩, Or.inr (Or.inl hf.f6), by simp [countedActs, hf.f1, hf.f4, sumActs, Gain.value]⟩
    · simp only [Applies, hf.f1, he, hf.f3]
      refine ⟨h2, ?_⟩
      simp [lightest, versionAt, versions, List.filter, k1, k2, k3, k4, k5, h1, h3, Version.bracket, List.find?, weight]
  · have k4 : e < (19901231 : Nat) := Nat.lt_of_not_le h3
    refine ⟨by simp [Covered, hf.f1, hf.f2], fun _ h => absurd h hF, 10000000, ⟨2, 2000000, 1, 5⟩, ⟨hf.f5, ?_⟩, ?_, rfl⟩
    · simp only [hf.f1]
      exact ⟨Or.inl ⟨hf.f6, by rw [hf.f1]; intro h; cases h⟩, Or.inr (Or.inl hf.f6), by simp [countedActs, hf.f1, hf.f4, sumActs, Gain.value]⟩
    · simp only [Applies, hf.f1, he, hf.f3]
      refine ⟨h2, ?_⟩
      simp [lightest, versionAt, versions, List.filter, k1, k2, k3, k4, k5, h1, h3, Version.bracket, List.find?, weight]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    lowerOn := some 19911206
    acts := [⟨.cash 10000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I4

end VJK.Crim.AmountTier.Cases.C91Do3364
