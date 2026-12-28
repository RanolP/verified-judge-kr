import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 1990-08-25 선고 90노1630 (특정경제범죄가중처벌등에관한법률위반(사기)등피고사건)

원문: precedent-kr `형사/하급심/서울고등법원_1990-08-25_90노1630.md` (sha256 `84e2832b9dfee70a…`).
문장 대장: `docs/agg3/ledger/90노1630.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C90No1630

namespace I1

/-!
## 쟁점 90노1630-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s16] 원문: "위 법률의 규율대상이 아니고 따라서 피고인 3의 위 행위는 형법상 사기죄로 의율하여야 할 것임에도"

**미증명** (vocab_gap): 순환: 이득액이 금리상당액에 불과하다는 것이 다툰 점의 결론이고 그 액수도 적지 않았다. 지급기일을 늦춘 이익(원금·기간·이율)을 담는 Gain이 없고, 가액을 산정할 수 없다고 한 것도 아니어서 unascertainable로 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항" -/
  f1 : w.law = .property
  /-- [s30] 원문: "판시 제1의 행위는 각 형법 제 347조 제1항" -/
  f2 : w.base = some .fraud
  /-- [s21] 원문: "같은 해 4.27. 이러한 사정을 잘 알고 있던" -/
  f3 : w.endedOn = some 19880427
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.lowerOn = none
  /-- [m1] 원문: "구 특정경제범죄가중처벌등에관한법률(1990.12.31. 법률 제4292호로 개정되기 전의 것) 제3조" -/
  f5 : w.citedOldBefore = some 19901231

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "그 지급기일을 연기받은 사실을 충분히 인정할 수 있고" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    endedOn := some 19880427
    baseCrime := True
    citedOldBefore := some 19901231 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90노1630-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s30] 원문: "판시 제2의 다 행위는 특정경제범죄가중처벌등에관한법률 제3조 제1항 제3호"

**미증명** (no_facts): 한 행위로 여러 피해자를 해쳤으면 피해자별로 죄가 서므로(상상적 경합) 피해자 수를 알아야 하나의 죄(OneCrime)가 선다. 토지는 '피해자 공소외 3 외 6인의 공유'이고 '피해자들 몰래'라는 말도 있어 피해자가 한 명이라고 적을 수 없고, 피해법익이 같다고 볼 사정을 말하는 구절도 없다. 시행본은 참조조문의 '개정되기 전의 것' 표기로 정해져, 피해자 요건만 서면 제3호라는 데까지 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제3호" -/
  f1 : w.law = .property
  /-- [s30] 원문: "형법 제347조 제1항에 각 해당하는바" -/
  f2 : w.base = some .fraud
  /-- [s27] 원문: "위 잔대금 141,000,000원 상당의 재산상 이익을 편취하고" -/
  f3 : w.acts = [⟨.cash 141000000, .self, none, none, none⟩]
  /-- [s27] 원문: "위 잔대금 141,000,000원 상당의 재산상 이익을 편취하고" -/
  f4 : w.exhaustive = true
  /-- [s27] 원문: "위 토지의 매매계약을 체결하고 등기이전에 필요한 서류를 넘겨받은 후" -/
  f5 : w.multi = some false
  /-- [s27] 원문: "1986.7.16. 11:00경" -/
  f6 : w.endedOn = some 19860716
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.lowerOn = none
  /-- [m1] 원문: "구 특정경제범죄가중처벌등에관한법률(1990.12.31. 법률 제4292호로 개정되기 전의 것) 제3조" -/
  f8 : w.citedOldBefore = some 19901231

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "위 각 범죄사실을 인정하기에 충분하고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : (w.victimsDiffer = some true → w.sharedInterest) → Aggravated w 3 := by
  intro hv
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 141000000, ⟨3, 100000000, 1, 3⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, fun _ h => Or.inl (hv h)⟩, Or.inr (Or.inl hf.f5), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f6, hf.f7, hf.f8]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.cash 141000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    endedOn := some 19860716
    citedOldBefore := some 19901231
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C90No1630
