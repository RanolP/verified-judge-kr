import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2011-06-10 선고 2011도4260 (뇌물수수)

원문: precedent-kr `형사/대법원/대법원_2011-06-10_2011도4260.md` (sha256 `f4b0c1e8709a5e91…`).
문장 대장: `docs/agg3/ledger/2011도4260.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2011Do4260

namespace I1

/-!
## 쟁점 2011도4260-1 — 보정용

법원의 결론: 벌금 병과의 기준 수뢰액을 정했다
[s17] 원문: "공소외 1로부터의 뇌물수수죄에 대한 벌금형 상한인 2,250만 원(=450만 원 × 5)"

이 판결이 스스로 세운 법리로 증명함: straddle
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "특가법 제2조 제2항에 관한 법리를 오해하여" -/
  f1 : w.law = .bribe
  /-- [s17] 원문: "공소외 1로부터의 뇌물수수죄" -/
  f2 : w.base = some .bribery
  /-- [s11] 원문: "공소외 1로부터 9회에 걸쳐 받은 총 1,610만 원" -/
  f3 : w.acts = [⟨.cash 16100000, .self, none, none, none⟩]
  /-- [s11] 원문: "공소외 1로부터 9회에 걸쳐 받은 총 1,610만 원" -/
  f4 : w.exhaustive = true
  /-- [s11] 원문: "공소외 1로부터 9회에 걸쳐 받은 총 1,610만 원" -/
  f5 : w.multi = some true
  /-- [s17] 원문: "공소외 1의 경우 총 450만 원" -/
  f6 : w.bribeSinceFine = some 4500000
  /-- [s17] 원문: "피고인이 위 신설 규정 시행일인 2008. 12. 26. 이후에 뇌물로 수수한 금액은" -/
  f7 : w.endedNotBefore = some 20081226
  /-- [s4] 원문: "2011. 3. 29. 선고" -/
  f8 : w.lowerOn = some 20110329

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원심의 판단은 정당하다고 수긍이 되고" -/
  a1 : w.baseCrime

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : FineBasis w 4500000 ∧ ∀ f, FineInRange w f → f ≤ 22500000 := by
  refine ⟨⟨hf.f1, hf.f2, ha.a1, hf.f6, by decide⟩, ?_⟩
  rintro f ⟨a, ⟨_, _, _, h, _⟩, _, hu⟩
  rw [hf.f6] at h
  cases h
  exact hu

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 16100000, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    bribeSinceFine := some 4500000
    endedNotBefore := some 20081226
    lowerOn := some 20110329
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011도4260-2 — 보정용

법원의 결론: 벌금 병과의 기준 수뢰액을 정했다
[s17] 원문: "공소외 2로부터의 뇌물수수죄에 대한 벌금형 상한인 1,000만 원(=200만 원 × 5)"

이 판결이 스스로 세운 법리로 증명함: straddle
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "특가법 제2조 제2항에 관한 법리를 오해하여" -/
  f1 : w.law = .bribe
  /-- [s17] 원문: "공소외 2로부터의 뇌물수수죄" -/
  f2 : w.base = some .bribery
  /-- [s11] 원문: "공소외 2로부터 4회에 걸쳐 받은 총 1,000만 원" -/
  f3 : w.acts = [⟨.cash 10000000, .self, none, none, none⟩]
  /-- [s11] 원문: "공소외 2로부터 4회에 걸쳐 받은 총 1,000만 원" -/
  f4 : w.exhaustive = true
  /-- [s11] 원문: "공소외 2로부터 4회에 걸쳐 받은 총 1,000만 원" -/
  f5 : w.multi = some true
  /-- [s17] 원문: "공소외 2의 경우 총 200만 원" -/
  f6 : w.bribeSinceFine = some 2000000
  /-- [s17] 원문: "피고인이 위 신설 규정 시행일인 2008. 12. 26. 이후에 뇌물로 수수한 금액은" -/
  f7 : w.endedNotBefore = some 20081226
  /-- [s4] 원문: "2011. 3. 29. 선고" -/
  f8 : w.lowerOn = some 20110329

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원심의 판단은 정당하다고 수긍이 되고" -/
  a1 : w.baseCrime

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : FineBasis w 2000000 ∧ ∀ f, FineInRange w f → f ≤ 10000000 := by
  refine ⟨⟨hf.f1, hf.f2, ha.a1, hf.f6, by decide⟩, ?_⟩
  rintro f ⟨a, ⟨_, _, _, h, _⟩, _, hu⟩
  rw [hf.f6] at h
  cases h
  exact hu

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 10000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    bribeSinceFine := some 2000000
    endedNotBefore := some 20081226
    lowerOn := some 20110329
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C2011Do4260
