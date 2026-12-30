import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1999-08-20 선고 99도1557 (특정범죄가중처벌등에관한법률위반(뇌물)·뇌물공여약속·입찰방해)

원문: precedent-kr `형사/대법원/대법원_1999-08-20_99도1557.md` (sha256 `1107e13bf7dae5d4…`).
문장 대장: `docs/agg3/ledger/99도1557.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C99Do1557

namespace I1

/-!
## 쟁점 99도1557-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s9] 원문: "특정범죄가중처벌등에관한법률 제2조 제1항 제2호를 적용한 제1심판결을 그대로 유지한 조치에 상고이유로 주장하는 바와 같은 위법이 있다고 할 수 없다"

**미증명** (no_facts): 약속한 날을 적은 구절이 없고 '개정되기 전의 것' 표기도 없어 적용할 시행본을 정할 수 없다. 원심 선고일은 행위일의 상한일 뿐이다. 본죄의 성립은 공모와 간부직원 신분을 다툰 판결이어서 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "특정범죄가중처벌등에관한법률 제2조 제1항 제2호" -/
  f1 : w.law = .bribe
  /-- [s9] 원문: "뇌물을 받기로 약속한 사실" -/
  f2 : w.base = some .bribery
  /-- [s9] 원문: "금 10,000,000원의 뇌물을 받기로 약속한 사실" -/
  f3 : w.acts = [⟨.cash 10000000, .self, none, none, none⟩]
  /-- [s9] 원문: "금 10,000,000원의 뇌물을 받기로 약속한 사실" -/
  f4 : w.exhaustive = true
  /-- [s9] 원문: "피고인 4로부터 금 10,000,000원의 뇌물을 받기로 약속한 사실" -/
  f5 : w.multi = some false
  /-- [s4] 원문: "서울고법 1999. 4. 6. 선고" -/
  f6 : w.lowerOn = some 19990406

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.foreignGiver ≠ some true → AmountIs w 10000000 ∧ ∀ e, w.endedOn = some e → 19801218 ≤ e → e ≤ 19990406 → Meets w 2 := by
  intro hF
  have hA : AmountIs w 10000000 := by
    refine ⟨hf.f4, ?_⟩
    simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, by rw [hf.f1]; intro h; cases h⟩, Or.inr (Or.inl hf.f5), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  refine ⟨hA, fun e he h1 h2 => ?_⟩
  have k1 : (19660326 : Nat) ≤ e := Nat.le_trans (by decide) h1
  have k2 : ¬ e < (19660326 : Nat) := Nat.not_lt.mpr k1
  have k3 : ¬ e < (19801218 : Nat) := Nat.not_lt.mpr h1
  by_cases h3 : (19901231 : Nat) ≤ e
  · have k4 : ¬ e < (19901231 : Nat) := Nat.not_lt.mpr h3
    have k5 : ¬ (20060330 : Nat) ≤ e := fun h => absurd (Nat.le_trans h h2) (by decide)
    refine ⟨by simp [Covered, hf.f1, hf.f2], fun _ h => absurd h hF, 10000000, ⟨2, 10000000, 1, 5⟩, hA, ?_, rfl⟩
    simp only [Applies, hf.f1, he, hf.f6]
    refine ⟨h2, ?_⟩
    simp [lightest, versionAt, versions, List.filter, k1, k2, k3, k4, k5, h1, h3, Version.bracket, List.find?]
  · have k4 : e < (19901231 : Nat) := Nat.lt_of_not_le h3
    have k5 : ¬ (20060330 : Nat) ≤ e := fun h => absurd (Nat.le_trans h h2) (by decide)
    refine ⟨by simp [Covered, hf.f1, hf.f2], fun _ h => absurd h hF, 10000000, ⟨2, 2000000, 1, 5⟩, hA, ?_, rfl⟩
    simp only [Applies, hf.f1, he, hf.f6]
    refine ⟨h2, ?_⟩
    simp [lightest, versionAt, versions, List.filter, k1, k2, k3, k4, k5, h1, h3, Version.bracket, List.find?, weight]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 10000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    lowerOn := some 19990406 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C99Do1557
