import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 광주고등법원 1985-06-28 선고 82노328 (특정범죄가중처벌등에관한법률위반등피고사건)

원문: precedent-kr `형사/하급심/광주고등법원_1985-06-28_82노328.md` (sha256 `ed6cc8d32c9c42bf…`).
문장 대장: `docs/agg3/ledger/82노328.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C82No328

namespace I1

/-!
## 쟁점 82노328-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s62] 원문: "특정범죄가중처벌등에 관한 법률 제8조 제1항 제2호에 의하여 처단할 수 없게 되었다 할 것이고"

**미증명** (no_facts): 각 세목의 신고·납부기한(기수일)을 적은 구절이 없어 어느 연도에 기수가 되었는지 정할 수 없고(AmountIs의 yearSum), 재판시법을 고를 선고일도 적을 곳이 없다. 이 판결은 제1심판결을 파기하고 스스로 판결한 사실심인데 lowerOn에 적을 원심(제1심) 선고일은 판결문에 없고, 이 판결의 선고일은 대장 문장에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s62] 원문: "특정범죄가중처벌등에 관한 법률 제8조 제1항 제2호" -/
  f1 : w.law = .tax
  /-- [s61] 원문: "위 피고인들의 각 조세포탈행위" -/
  f2 : w.base = some .taxEvasion
  /-- [s167] 원문: "1977. 4. 1.부터 1977. 12. 31.까지의 입장세 금 3,190,581원, 영업세 439,156원, 부가가치세 금 3,334,190원, 법인세 금 6,751,594원, 동 방위세 금 1,350,318원" -/
  f3 : w.acts = [⟨.cash 3190581, .self, none, none, none⟩, ⟨.cash 439156, .self, none, none, none⟩, ⟨.cash 3334190, .self, none, none, none⟩, ⟨.cash 6751594, .self, none, none, none⟩, ⟨.cash 1350318, .self, none, none, none⟩]
  /-- [s167] 원문: "합계 금 15,065,839원" -/
  f4 : w.exhaustive = true
  /-- [s167] 원문: "1977. 4. 1.부터 1977. 12. 31.까지" -/
  f5 : w.startedOn = some 19770401

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ ∃ s, w.startedOn = some s ∧ ∀ e j : Nat, s ≤ e → e ≤ j → 19801218 ≤ j → lightest w.law e j (sumActs w.acts) = none := by
  refine ⟨by simp [Covered, hf.f1, hf.f2], 19770401, hf.f5, ?_⟩
  intro e j hs hej hj
  change (19770401 : Nat) ≤ e at hs
  have hsum : sumActs w.acts = 15065839 := by rw [hf.f3]; decide
  rw [hsum, hf.f1]
  have h0 : (19660326 : Nat) ≤ e := by omega
  have h0' : ¬ e < (19660326 : Nat) := by omega
  rcases Nat.lt_or_ge e 19801218 with a | a <;> rcases Nat.lt_or_ge e 19901231 with b | b <;>
    rcases Nat.lt_or_ge e 20060330 with c | c <;> rcases Nat.lt_or_ge j 19901231 with d | d <;>
    rcases Nat.lt_or_ge j 20060330 with f | f <;> try omega
  all_goals
    simp [lightest, versionAt, versions, Version.bracket, weight, List.filter, List.find?, Nat.not_le.mpr, Nat.not_lt.mpr, *]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    acts := [⟨.cash 3190581, .self, none, none, none⟩, ⟨.cash 439156, .self, none, none, none⟩, ⟨.cash 3334190, .self, none, none, none⟩, ⟨.cash 6751594, .self, none, none, none⟩, ⟨.cash 1350318, .self, none, none, none⟩]
    exhaustive := true
    startedOn := some 19770401 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 82노328-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s62] 원문: "특정범죄가중처벌등에 관한 법률 제8조 제1항 제2호에 의하여 처단할 수 없게 되었다 할 것이고"

**미증명** (no_facts): 각 세목의 신고·납부기한(기수일)을 적은 구절이 없어 어느 연도에 기수가 되었는지 정할 수 없고(AmountIs의 yearSum), 재판시법을 고를 선고일도 적을 곳이 없다. 이 판결은 제1심판결을 파기하고 스스로 판결한 사실심인데 lowerOn에 적을 원심(제1심) 선고일은 판결문에 없고, 이 판결의 선고일은 대장 문장에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s62] 원문: "특정범죄가중처벌등에 관한 법률 제8조 제1항 제2호" -/
  f1 : w.law = .tax
  /-- [s61] 원문: "위 피고인들의 각 조세포탈행위" -/
  f2 : w.base = some .taxEvasion
  /-- [s167] 원문: "1978. 1. 1.부터 같은해 2. 20.까지 부가가치세 금 2,118,982원, 법인세 3,872,982원, 동 방위세 금 774,490원" -/
  f3 : w.acts = [⟨.cash 2118982, .self, none, none, none⟩, ⟨.cash 3872982, .self, none, none, none⟩, ⟨.cash 774490, .self, none, none, none⟩]
  /-- [s167] 원문: "합계 금 6,766,454원" -/
  f4 : w.exhaustive = true
  /-- [s167] 원문: "1978. 1. 1.부터 같은해 2. 20.까지" -/
  f5 : w.startedOn = some 19780101

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ ∃ s, w.startedOn = some s ∧ ∀ e j : Nat, s ≤ e → e ≤ j → 19801218 ≤ j → lightest w.law e j (sumActs w.acts) = none := by
  refine ⟨by simp [Covered, hf.f1, hf.f2], 19780101, hf.f5, ?_⟩
  intro e j hs hej hj
  change (19780101 : Nat) ≤ e at hs
  have hsum : sumActs w.acts = 6766454 := by rw [hf.f3]; decide
  rw [hsum, hf.f1]
  have h0 : (19660326 : Nat) ≤ e := by omega
  have h0' : ¬ e < (19660326 : Nat) := by omega
  rcases Nat.lt_or_ge e 19801218 with a | a <;> rcases Nat.lt_or_ge e 19901231 with b | b <;>
    rcases Nat.lt_or_ge e 20060330 with c | c <;> rcases Nat.lt_or_ge j 19901231 with d | d <;>
    rcases Nat.lt_or_ge j 20060330 with f | f <;> try omega
  all_goals
    simp [lightest, versionAt, versions, Version.bracket, weight, List.filter, List.find?, Nat.not_le.mpr, Nat.not_lt.mpr, *]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    acts := [⟨.cash 2118982, .self, none, none, none⟩, ⟨.cash 3872982, .self, none, none, none⟩, ⟨.cash 774490, .self, none, none, none⟩]
    exhaustive := true
    startedOn := some 19780101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 82노328-3 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s62] 원문: "특정범죄가중처벌등에 관한 법률 제8조 제1항 제2호에 의하여 처단할 수 없게 되었다 할 것이고"

**미증명** (no_facts): 각 세목의 신고·납부기한(기수일)을 적은 구절이 없어 어느 연도에 기수가 되었는지 정할 수 없고(AmountIs의 yearSum), 재판시법을 고를 선고일도 적을 곳이 없다. 이 판결은 제1심판결을 파기하고 스스로 판결한 사실심인데 lowerOn에 적을 원심(제1심) 선고일은 판결문에 없고, 이 판결의 선고일은 대장 문장에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s62] 원문: "특정범죄가중처벌등에 관한 법률 제8조 제1항 제2호" -/
  f1 : w.law = .tax
  /-- [s61] 원문: "위 피고인들의 각 조세포탈행위" -/
  f2 : w.base = some .taxEvasion
  /-- [s167] 원문: "1979. 3. 1.부터 같은해 4. 4.까지 부가가치세 금 1,846,438원, 법인세 금 3,123,548원, 동 방위세 금 624,709원" -/
  f3 : w.acts = [⟨.cash 1846438, .self, none, none, none⟩, ⟨.cash 3123548, .self, none, none, none⟩, ⟨.cash 624709, .self, none, none, none⟩]
  /-- [s167] 원문: "합계 금 5,594,695원" -/
  f4 : w.exhaustive = true
  /-- [s167] 원문: "1979. 3. 1.부터 같은해 4. 4.까지" -/
  f5 : w.startedOn = some 19790301

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ ∃ s, w.startedOn = some s ∧ ∀ e j : Nat, s ≤ e → e ≤ j → 19801218 ≤ j → lightest w.law e j (sumActs w.acts) = none := by
  refine ⟨by simp [Covered, hf.f1, hf.f2], 19790301, hf.f5, ?_⟩
  intro e j hs hej hj
  change (19790301 : Nat) ≤ e at hs
  have hsum : sumActs w.acts = 5594695 := by rw [hf.f3]; decide
  rw [hsum, hf.f1]
  have h0 : (19660326 : Nat) ≤ e := by omega
  have h0' : ¬ e < (19660326 : Nat) := by omega
  rcases Nat.lt_or_ge e 19801218 with a | a <;> rcases Nat.lt_or_ge e 19901231 with b | b <;>
    rcases Nat.lt_or_ge e 20060330 with c | c <;> rcases Nat.lt_or_ge j 19901231 with d | d <;>
    rcases Nat.lt_or_ge j 20060330 with f | f <;> try omega
  all_goals
    simp [lightest, versionAt, versions, Version.bracket, weight, List.filter, List.find?, Nat.not_le.mpr, Nat.not_lt.mpr, *]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    acts := [⟨.cash 1846438, .self, none, none, none⟩, ⟨.cash 3123548, .self, none, none, none⟩, ⟨.cash 624709, .self, none, none, none⟩]
    exhaustive := true
    startedOn := some 19790301 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

end VJK.Crim.AmountTier.Cases.C82No328
