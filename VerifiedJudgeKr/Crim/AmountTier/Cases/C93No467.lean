import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 1993-04-29 선고 93노467 (특정경제범죄가중처벌등에관한법률위반(사기))

원문: precedent-kr `형사/하급심/서울고등법원_1993-04-29_93노467.md` (sha256 `b6e7a3d29eb2b9a0…`).
문장 대장: `docs/agg3/ledger/93노467.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C93No467

namespace I1

/-!
## 쟁점 93노467-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s25] 원문: "원심이 이에 대하여 특정경제범죄가중처벌등에관한법률 제3조 제1항 제1호를 적용한 조치 또한 정당하므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제1호를 적용한" -/
  f1 : w.law = .property
  /-- [s50] 원문: "형법 제347조 제1항, 제30조(계약금 등 10,650,000,000원 편취" -/
  f2 : w.base = some .fraud
  /-- [s25] 원문: "원심 판시의 합계 금 106억 5천만원이 지급되었고" -/
  f3 : ∃ t r, w.acts = [⟨.cash 10650000000, t, none, r, none⟩]
  /-- [s25] 원문: "원심 판시의 합계 금 106억 5천만원이 지급되었고" -/
  f4 : w.exhaustive = true
  /-- [s25] 원문: "원심 판시의 계약이 체결되고 그 약정에 따라" -/
  f5 : w.multi = some false
  /-- [s77] 원문: "1992.1.21. 원심 판시 범죄사실 제1의 가항의 피고인 10으로부터 합계 금 106억 5천만원을 편취한" -/
  f6 : w.endedOn = some 19920121
  /-- [s3] 원문: "1992.12.28. 선고" -/
  f7 : w.lowerOn = some 19921228
  /-- [s77] 원문: "피고인 10으로부터 합계 금 106억 5천만원을 편취한" -/
  f8 : w.victimsDiffer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "위 피고인들을 공모공동정범으로 인정하여 처벌한 조치는 정당하다" -/
  a1 : w.baseCrime

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 1 := by
  obtain ⟨t, r, h3⟩ := hf.f3
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 10650000000, ⟨1, 5000000000, 2, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, by intro _ h; rw [hf.f8] at h; cases h⟩, Or.inr (Or.inl hf.f5),
      by simp [countedActs, hf.f1, h3, sumActs, Gain.value] <;> decide⟩
  · simp only [Applies, hf.f1, hf.f6, hf.f7]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.cash 10650000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    endedOn := some 19920121
    lowerOn := some 19921228
    victimsDiffer := some false
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, ⟨_, _, rfl⟩, rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93노467-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s55] 원문: "제3조 제1항 제1호, 형법 제347조 제1항, 제30조(사기의 점을 포괄하여"

**미증명** (no_facts): 순환: 다툰 점이 본죄의 성립뿐이라 baseCrime을 전제로 받지 않았다. 액수와 호(Meets)는 인정사실에서 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s55] 원문: "제3조 제1항 제1호" -/
  f1 : w.law = .property
  /-- [s55] 원문: "형법 제347조 제1항, 제30조(사기의 점을 포괄하여" -/
  f2 : w.base = some .fraud
  /-- [s26] 원문: "위 금 230억을 전부 인출하여 위 불하대금 등으로 사용하는 한편, 위 약정에 따라 위 제일생명이 발행한 합계 액면 금 430억의 약속어음을 할인하여 사용한" -/
  f3 : w.acts = [⟨.cash 23000000000, .self, none, none, none⟩, ⟨.note 43000000000, .self, none, none, none⟩]
  /-- [s26] 원문: "위 금 230억을 전부 인출하여 위 불하대금 등으로 사용하는 한편, 위 약정에 따라 위 제일생명이 발행한 합계 액면 금 430억의 약속어음을 할인하여 사용한" -/
  f4 : w.exhaustive = true
  /-- [s55] 원문: "사기의 점을 포괄하여" -/
  f5 : w.multi = some true
  /-- [s26] 원문: "사옥부지를 구하고 있는 제일생명을 자금주로 끌어들여 그 자금으로" -/
  f6 : w.victimsDiffer = some false
  /-- [s26] 원문: "같은 해 11.경에 이르러" -/
  f7 : w.startedNotBefore = some 19911101
  /-- [s26] 원문: "같은 해 12.23. 원심판시의 약정을 체결하게 된" -/
  f8 : w.endedNotBefore = some 19911223
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.endedOn = none
  /-- [s3] 원문: "1992.12.28. 선고" -/
  f10 : w.lowerOn = some 19921228

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s55] 원문: "사기의 점을 포괄하여" -/
  a1 : w.singleIntent
  /-- [s55] 원문: "사기의 점을 포괄하여" -/
  a2 : w.sameMethod

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Meets w 1 := by
  refine ⟨by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 66000000000, ⟨1, 5000000000, 2, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f5, Or.inr ⟨ha.a1, ha.a2, Or.inr (Or.inl hf.f6)⟩⟩, Or.inr (Or.inr ⟨_, Or.inr hf.f7, by simp only [coveredFrom, hf.f1, hf.f2, created]; decide⟩),
      by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value] <;> decide⟩
  · simp only [Applies, hf.f1, hf.f9, hf.f8, hf.f10]
    exact ⟨by decide, by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.cash 23000000000, .self, none, none, none⟩, ⟨.note 43000000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    victimsDiffer := some false
    startedNotBefore := some 19911101
    endedNotBefore := some 19911223
    endedOn := none
    lowerOn := some 19921228
    singleIntent := True
    sameMethod := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 93노467-3 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s42] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호, 형법 제347조 제1항(5억 약속어음 편취"

**미증명** (no_facts): 순환: 다툰 점이 본죄의 성립뿐이라 baseCrime을 전제로 받지 않았다. 액수와 호(Meets)는 인정사실에서 증명된다. 또 피해자가 둘 이상인데 피해법익이 같다고 볼 사정을 말하는 구절이 없어 하나의 죄(OneCrime)도 세울 수 없다. 부분 증명은 sharedInterest를 조건으로 남긴 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s42] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s42] 원문: "형법 제347조 제1항(5억 약속어음 편취" -/
  f2 : w.base = some .fraud
  /-- [s28] 원문: "피해자 공소외 2 발행의 액면 금 5억의 약속어음을 피고인 1에게 교부한" -/
  f3 : w.acts = [⟨.note 500000000, .self, none, none, none⟩]
  /-- [s28] 원문: "피해자 공소외 2 발행의 액면 금 5억의 약속어음을 피고인 1에게 교부한" -/
  f4 : w.exhaustive = true
  /-- [s42] 원문: "5억 약속어음 편취" -/
  f5 : w.multi = some false
  /-- [s28] 원문: "1991.12.13. 피해자 공소외 2 등에게" -/
  f6 : w.endedNotBefore = some 19911213
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.endedOn = none
  /-- [s3] 원문: "1992.12.28. 선고" -/
  f8 : w.lowerOn = some 19921228
  /-- [s28] 원문: "위 피해자들이 위 부대가 이전되고 위 제약들이 해제될 것으로 믿고" -/
  f9 : w.victimsDiffer = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.sharedInterest → Meets w 2 := by
  intro hs
  refine ⟨by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 500000000, ⟨2, 500000000, 1, 3⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, fun _ _ => Or.inl hs⟩, Or.inr (Or.inl hf.f5),
      by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value] <;> decide⟩
  · simp only [Applies, hf.f1, hf.f7, hf.f6, hf.f8]
    exact ⟨by decide, by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.note 500000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    endedNotBefore := some 19911213
    endedOn := none
    lowerOn := some 19921228
    victimsDiffer := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 93노467-4 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s42] 원문: "49억 5천만원 편취"

**미증명** (no_facts): 순환: 다툰 점이 본죄의 성립뿐이라 baseCrime을 전제로 받지 않았다. 액수와 호(Meets)는 인정사실에서 증명된다. 또 피해자가 둘 이상인데 피해법익이 같다고 볼 사정을 말하는 구절이 없어 하나의 죄(OneCrime)도 세울 수 없다. 부분 증명은 sharedInterest를 조건으로 남긴 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s42] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s42] 원문: "형법 제347조 제1항(5억 약속어음 편취, 49억 5천만원 편취" -/
  f2 : w.base = some .fraud
  /-- [s28] 원문: "계약금 및 중도금의 일부조로 합계 금 49억 5천만원을 수령한" -/
  f3 : w.acts = [⟨.cash 4950000000, .self, none, none, none⟩]
  /-- [s28] 원문: "합계 금 49억 5천만원을 수령한" -/
  f4 : w.exhaustive = true
  /-- [s28] 원문: "당사자변경의 계약이 체결되고, 이에 따라" -/
  f5 : w.multi = some false
  /-- [s28] 원문: "1992.1.28. 위 매매계약의 매수인을 피해자 공소외 3, 피고인 3으로 하고" -/
  f6 : w.endedNotBefore = some 19920128
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.endedOn = none
  /-- [s3] 원문: "1992.12.28. 선고" -/
  f8 : w.lowerOn = some 19921228
  /-- [s28] 원문: "매수인을 피해자 공소외 3, 피고인 3으로 하고" -/
  f9 : w.victimsDiffer = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.sharedInterest → Meets w 2 := by
  intro hs
  refine ⟨by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 4950000000, ⟨2, 500000000, 1, 3⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, fun _ _ => Or.inl hs⟩, Or.inr (Or.inl hf.f5),
      by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value] <;> decide⟩
  · simp only [Applies, hf.f1, hf.f7, hf.f6, hf.f8]
    exact ⟨by decide, by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.cash 4950000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    endedNotBefore := some 19920128
    endedOn := none
    lowerOn := some 19921228
    victimsDiffer := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 93노467-5 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s51] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호, 형법 제347조 제1항, 제30조( 피고인 7의 판시 8의 편취)"

**미증명** (no_facts): 편취액과 범행일을 말하는 구절이 없다. 원심판결 기재를 인용했을 뿐이다(s34).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s51] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s51] 원문: "형법 제347조 제1항, 제30조( 피고인 7의 판시 8의 편취)" -/
  f2 : w.base = some .fraud
  /-- [s3] 원문: "1992.12.28. 선고" -/
  f3 : w.lowerOn = some 19921228

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    lowerOn := some 19921228 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I5

namespace I6

/-!
## 쟁점 93노467-6 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s62] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호, 형법 제356조, 제355조 제1항(이자상당배임)"

**미증명** (no_facts): 이자 액수(715,268,494원)는 항소이유를 소개하는 문장(s21)에만 있고 법원이 인정한 액수와 범행일을 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s62] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s62] 원문: "이자상당배임" -/
  f2 : w.base = some .breach
  /-- [s3] 원문: "1992.12.28. 선고" -/
  f3 : w.lowerOn = some 19921228

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    lowerOn := some 19921228 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I6

end VJK.Crim.AmountTier.Cases.C93No467
