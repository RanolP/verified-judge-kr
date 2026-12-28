import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2004-06-24 선고 2004도2003 (특정범죄가중처벌등에관한법률위반(뇌물))

원문: precedent-kr `형사/대법원/대법원_2004-06-24_2004도2003.md` (sha256 `5e58fcdc87924b7d…`).
문장 대장: `docs/agg3/ledger/2004도2003.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2004Do2003

namespace I1

/-!
## 쟁점 2004도2003-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s24] 원문: "유죄로 처단한 제1심판결을 유지하였는바, 기록에 비추어 살펴보면, 원심의 인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "특정범죄가중처벌등에관한법률 제2조 제1항 제1호" -/
  f1 : w.law = .bribe
  /-- [s22] 원문: "공무원이 그 직무에 관하여 뇌물을 수수하였다" -/
  f2 : w.base = some .bribery
  /-- [s22] 원문: "현금 5,000만 원을 교부받아" -/
  f3 : w.acts = [⟨.cash 50000000, .self, none, none, none⟩]
  /-- [s22] 원문: "그 사례금 명목으로 현금 5,000만 원을 교부받아" -/
  f4 : w.exhaustive = true
  /-- [s22] 원문: "현금 5,000만 원을 교부받아" -/
  f5 : w.multi = some false
  /-- [s12] 원문: "2002. 7. 중순경" -/
  f6 : w.endedNotBefore = some 20020701
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.endedOn = none
  /-- [s5] 원문: "서울고법 2004. 3. 23. 선고" -/
  f8 : w.lowerOn = some 20040323

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "기록에 비추어 살펴보면, 원심의 인정과 판단은 정당하고" -/
  a1 : w.baseCrime

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 1 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], fun _ _ _ => Or.inr (Or.inr (Or.inl ⟨20020701, hf.f6, by decide⟩)), 50000000, ⟨1, 50000000, 2, 10⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, by rw [hf.f1]; intro h; cases h⟩, Or.inr (Or.inl hf.f5), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f6, hf.f7, hf.f8]
    exact ⟨by decide, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 50000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    endedNotBefore := some 20020701
    lowerOn := some 20040323
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2004Do2003
