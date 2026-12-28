import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울중앙지방법원 2004-07-02 선고 2004고합490 (특정경제범죄가중처벌등에관한법률위반(횡령)·특정경제범죄가중처벌등에관한법률위반(배임)·증권거래법위반)

원문: precedent-kr `형사/하급심/서울중앙지방법원_2004-07-02_2004고합490.md` (sha256 `22722f3a2087358e…`).
문장 대장: `docs/agg3/ledger/2004고합490.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2004GoHap490

namespace I1

/-!
## 쟁점 2004고합490-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s47] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호, 형법 제356조, 제355조 제1항, 제30조"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s47] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s47] 원문: "형법 제356조, 제355조 제1항, 제30조" -/
  f2 : w.base = some .embezzlement
  /-- [s16] 원문: "진흥기업자금 1,837,627,398원을 횡령" -/
  f3 : w.acts = [⟨.cash 1837627398, .self, none, none, none⟩]
  /-- [s16] 원문: "진흥기업자금 1,837,627,398원을 횡령" -/
  f4 : w.exhaustive = true
  /-- [s16] 원문: "2001. 10. 25.경 업무상 보관 중이던 위 돈 중 15억 원을 위 쌍용디지탈 어음대금 결제에 사용하고 나머지 금액인 337,627,398원을 공소외 1의 아파트 구입대금으로 사용함으로써" -/
  f5 : w.multi = some false
  /-- [s16] 원문: "2001. 10. 25.경 업무상 보관 중이던" -/
  f6 : w.endedOn = some 20011025
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.citedOldBefore = none
  /-- [s15] 원문: "진흥기업을 위하여 업무상 보관하고 있었다" -/
  f9 : w.victimsDiffer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "진흥기업자금 1,837,627,398원을 횡령하였다" -/
  a1 : w.baseCrime

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 2 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 1837627398, ⟨2, 500000000, 1, 3⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, by intro _ h; rw [hf.f9] at h; cases h⟩, Or.inr (Or.inl hf.f5),
      by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value] <;> decide⟩
  · simp only [Applies, hf.f1, hf.f6, hf.f7, hf.f8]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .embezzlement
    acts := [⟨.cash 1837627398, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    endedOn := some 20011025
    lowerOn := none
    citedOldBefore := none
    victimsDiffer := some false
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004고합490-2 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s45] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호, 형법 제356조, 제355조 제1항, 제30조"

**미증명** (no_facts): 순환: 다툰 점이 본죄의 성립뿐이라 baseCrime을 전제로 받지 않았다. 액수와 호(Meets)는 인정사실에서 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s45] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s45] 원문: "형법 제356조, 제355조 제1항, 제30조" -/
  f2 : w.base = some .embezzlement
  /-- [s20] 원문: "진흥기업 예금 1,720,000,000원을 인출하여" -/
  f3 : w.acts = [⟨.cash 1720000000, .self, none, none, none⟩]
  /-- [s20] 원문: "진흥기업 예금 1,720,000,000원을 인출하여" -/
  f4 : w.exhaustive = true
  /-- [s20] 원문: "진흥기업 예금 1,720,000,000원을 인출하여 진흥기업 인수대금 중도금으로 공소외 1에게 지급하여" -/
  f5 : w.multi = some false
  /-- [s20] 원문: "2002. 3. 16.경" -/
  f6 : w.endedOn = some 20020316
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.citedOldBefore = none
  /-- [s20] 원문: "진흥기업 예금" -/
  f9 : w.victimsDiffer = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Meets w 2 := by
  refine ⟨by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 1720000000, ⟨2, 500000000, 1, 3⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, by intro _ h; rw [hf.f9] at h; cases h⟩, Or.inr (Or.inl hf.f5),
      by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value] <;> decide⟩
  · simp only [Applies, hf.f1, hf.f6, hf.f7, hf.f8]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .embezzlement
    acts := [⟨.cash 1720000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    endedOn := some 20020316
    lowerOn := none
    citedOldBefore := none
    victimsDiffer := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2004고합490-3 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s40] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호, 형법 제356조, 제355조 제2항, 제30조(배임의 점)"

**미증명** (vocab_gap): 고가로 매도한 대금과 시가의 차액을 이득으로 적을 Gain 생성자가 없다. 다툰 점이 그 차액이 이득인지이므로 법원의 결론 액수 2,494,000,000원을 .cash로 적으면 순환이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s40] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s40] 원문: "형법 제356조, 제355조 제2항, 제30조(배임의 점)" -/
  f2 : w.base = some .breach
  /-- [s22] 원문: "2002. 12. 18." -/
  f3 : w.endedOn = some 20021218
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.lowerOn = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    endedOn := some 20021218
    lowerOn := none }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2004고합490-4 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s94] 원문: "이 주식인수로 진흥기업에 손해가 발생하였다고 인정할 수 없다"

**미증명** (rule_gap): 손해가 증명되지 않아 본죄 자체가 무죄가 된 경우다. Excluded에는 본죄가 성립하지 않아서 가중처벌되지 않는 갈래가 없고, 액수 미달이나 산정 불능을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s91] 원문: "진흥기업은 2002. 6. 29. 이티아이 주식을 1주당 2,100원에 238만주를 인수하였고" -/
  f1 : w.endedOn = some 20020629
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lowerOn = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    endedOn := some 20020629
    lowerOn := none }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I4

end VJK.Crim.AmountTier.Cases.C2004GoHap490
