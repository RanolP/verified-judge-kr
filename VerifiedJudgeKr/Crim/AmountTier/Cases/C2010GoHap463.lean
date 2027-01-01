import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 부산지방법원 2010-12-07 선고 2010고합463 (특정경제범죄가중처벌등에관한법률위반(사기))

원문: precedent-kr `형사/하급심/부산지방법원_2010-12-07_2010고합463.md` (sha256 `9d67e8573457a078…`).
문장 대장: `docs/agg3/ledger/2010고합463.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2010GoHap463

namespace I1

/-!
## 쟁점 2010고합463-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s104] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s104] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s105] 원문: "형법 제347조 제1항" -/
  f2 : w.base = some .fraud
  /-- [s28] 원문: "합계 542,796,750원을 송금받아 이를 편취하였다" -/
  f3 : w.acts = [⟨.cash 542796750, .self, none, none, none⟩]
  /-- [s28] 원문: "합계 542,796,750원을 송금받아 이를 편취하였다" -/
  f4 : w.exhaustive = true
  /-- [s28] 원문: "총 20회에 걸쳐" -/
  f5 : w.multi = some true
  /-- [s28] 원문: "피해자 해군으로부터" -/
  f6 : w.victimsDiffer = some false
  /-- [s28] 원문: "2006. 7. 10.경부터" -/
  f7 : w.startedOn = some 20060710
  /-- [s28] 원문: "2008. 12. 26.경까지" -/
  f8 : w.endedOn = some 20081226
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.citedOldBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "이를 편취하였다" -/
  a1 : w.baseCrime
  /-- [s106] 원문: "사기의 점에 대하여 피고인별로 포괄하여" -/
  a2 : w.singleIntent
  /-- [s28] 원문: "위와 같은 방법으로" -/
  a3 : w.sameMethod

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 2 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 542796750, ⟨2, 500000000, 1, 3⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f5, Or.inr ⟨ha.a2, ha.a3, Or.inr (Or.inl hf.f6)⟩⟩, Or.inr (Or.inr ⟨_, Or.inl hf.f7, by simp only [coveredFrom, hf.f1, hf.f2, created]; decide⟩),
      by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value] <;> decide⟩
  · simp only [Applies, hf.f1, hf.f8, hf.f9, hf.f10]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.cash 542796750, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    victimsDiffer := some false
    startedOn := some 20060710
    endedOn := some 20081226
    lowerOn := none
    citedOldBefore := none
    baseCrime := True
    singleIntent := True
    sameMethod := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010고합463-2 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s104] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [s104] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s105] 원문: "형법 제347조 제1항" -/
  f2 : w.base = some .fraud
  /-- [s39] 원문: "합계 530,088,500원을 송금받아 이를 편취하였다" -/
  f3 : ∃ r, w.acts = [⟨.cash 530088500, .self, none, r, none⟩]
  /-- [s39] 원문: "합계 530,088,500원을 송금받아 이를 편취하였다" -/
  f4 : w.exhaustive = true
  /-- [s39] 원문: "총 13회에 걸쳐" -/
  f5 : w.multi = some true
  /-- [s39] 원문: "피해자 해군으로부터" -/
  f6 : w.victimsDiffer = some false
  /-- [s39] 원문: "2008. 4. 4.경부터" -/
  f7 : w.startedOn = some 20080404
  /-- [s39] 원문: "2009. 12. 26.경까지" -/
  f8 : w.endedOn = some 20091226
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.citedOldBefore = none
  /-- [s268] 원문: "애당초 정비계약서에 없던 부품을 정비한 경우가 있으며 그 합계가 78,275,573원 상당에 달하는 점" -/
  f11 : ∃ g, w.acts = [⟨g, .self, none, some 78275573, none⟩]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s39] 원문: "이를 편취하였다" -/
  a1 : w.baseCrime
  /-- [s106] 원문: "사기의 점에 대하여 피고인별로 포괄하여" -/
  a2 : w.singleIntent
  /-- [s34] 원문: "위 1.항과 같은 방법으로" -/
  a3 : w.sameMethod

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 2 := by
  obtain ⟨r, h3⟩ := hf.f3
  obtain ⟨g, h11⟩ := hf.f11
  have hr : r = some 78275573 := by rw [h3] at h11; simp at h11; exact h11.2
  subst hr
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 530088500, ⟨2, 500000000, 1, 3⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f5, Or.inr ⟨ha.a2, ha.a3, Or.inr (Or.inl hf.f6)⟩⟩, Or.inr (Or.inr ⟨_, Or.inl hf.f7, by simp only [coveredFrom, hf.f1, hf.f2, created]; decide⟩),
      by simp [countedActs, hf.f1, h3, sumActs, Gain.value] <;> decide⟩
  · simp only [Applies, hf.f1, hf.f8, hf.f9, hf.f10]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.cash 530088500, .self, none, some 78275573, none⟩]
    exhaustive := true
    multi := some true
    victimsDiffer := some false
    startedOn := some 20080404
    endedOn := some 20091226
    lowerOn := none
    citedOldBefore := none
    baseCrime := True
    singleIntent := True
    sameMethod := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2010고합463-3 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s104] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호"

**미증명** (no_facts): 순환: 다툰 점이 본죄의 성립뿐이라 baseCrime을 전제로 받지 않았다. 액수와 호(Meets)는 인정사실에서 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s104] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s105] 원문: "형법 제347조 제1항" -/
  f2 : w.base = some .fraud
  /-- [s45] 원문: "합계 711,129,500원을 송금받아 이를 편취하였다" -/
  f3 : w.acts = [⟨.cash 711129500, .self, none, none, none⟩]
  /-- [s45] 원문: "합계 711,129,500원을 송금받아 이를 편취하였다" -/
  f4 : w.exhaustive = true
  /-- [s45] 원문: "총 25회에 걸쳐" -/
  f5 : w.multi = some true
  /-- [s45] 원문: "피해자 해군으로부터" -/
  f6 : w.victimsDiffer = some false
  /-- [s45] 원문: "2006. 7. 10.경부터" -/
  f7 : w.startedOn = some 20060710
  /-- [s45] 원문: "2009. 12. 26.경까지" -/
  f8 : w.endedOn = some 20091226
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.citedOldBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s106] 원문: "사기의 점에 대하여 피고인별로 포괄하여" -/
  a1 : w.singleIntent
  /-- [s106] 원문: "사기의 점에 대하여 피고인별로 포괄하여" -/
  a2 : w.sameMethod

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Meets w 2 := by
  refine ⟨by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 711129500, ⟨2, 500000000, 1, 3⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f5, Or.inr ⟨ha.a1, ha.a2, Or.inr (Or.inl hf.f6)⟩⟩, Or.inr (Or.inr ⟨_, Or.inl hf.f7, by simp only [coveredFrom, hf.f1, hf.f2, created]; decide⟩),
      by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value] <;> decide⟩
  · simp only [Applies, hf.f1, hf.f8, hf.f9, hf.f10]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.cash 711129500, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    victimsDiffer := some false
    startedOn := some 20060710
    endedOn := some 20091226
    lowerOn := none
    citedOldBefore := none
    singleIntent := True
    sameMethod := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

end VJK.Crim.AmountTier.Cases.C2010GoHap463
