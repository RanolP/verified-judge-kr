import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1991-10-08 선고 91도1911 (특정경제범죄가중처벌등에관한법률위반,협박,사기)

원문: precedent-kr `형사/대법원/대법원_1991-10-08_91도1911.md` (sha256 `619735ec2efbe5d6…`).
문장 대장: `docs/agg3/ledger/91도1911.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C91Do1911

namespace I1

/-!
## 쟁점 91도1911-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s14] 원문: "행위시법인 개정전 법률의 해당 조항을 적용하였음은 옳고"

**미증명** (no_facts): 한 행위로 여러 피해자를 해쳤으면 피해자별로 죄가 서므로(상상적 경합) 피해자 수를 알아야 하나의 죄(OneCrime)가 선다. 판시 제1 사기죄의 피해자가 한 명인지 말하는 구절이 없다. 그 밖의 요건은 모두 서서, 피해자가 한 명이거나 피해법익이 같으면 제3호라는 데까지 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "위 특정경제범죄가중처벌등에관한법률이" -/
  f1 : w.law = .property
  /-- [s13] 원문: "판시 제1 사기죄" -/
  f2 : w.base = some .fraud
  /-- [s13] 원문: "피고인이 받은 3억원과 다른 공범자가 받은 2억원을 합한" -/
  f3 : w.acts = [⟨.cash 300000000, .self, none, none, none⟩, ⟨.cash 200000000, .accomplice, none, none, none⟩]
  /-- [s13] 원문: "판시 제1 사기죄의 범행으로 인하여 취득한 이득액은 피고인이 받은 3억원과 다른 공범자가 받은 2억원을 합한" -/
  f4 : w.exhaustive = true
  /-- [s13] 원문: "판시 제1 사기죄의 범행" -/
  f5 : w.multi = some false
  /-- [m4] 원문: "구 특정경제범죄가중처벌등에관한법률(1990.12.31. 법률 제4291호로 개정되기 전의 것) 제3조 제1항" -/
  f6 : w.citedOldBefore = some 19901231
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.endedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.endedNotBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "피고인들에 대한 판시 각 범죄사실을 유죄로 인정한 원심의 조치는 정당한 것으로 수긍이가고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : (w.victimsDiffer = some true → w.sharedInterest) → Aggravated w 3 := by
  intro hv
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 500000000, ⟨3, 100000000, 1, 3⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, fun _ h => Or.inl (hv h)⟩, Or.inr (Or.inl hf.f5), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f6, hf.f7, hf.f8]
    decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.cash 300000000, .self, none, none, none⟩, ⟨.cash 200000000, .accomplice, none, none, none⟩]
    exhaustive := true
    multi := some false
    citedOldBefore := some 19901231
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C91Do1911
