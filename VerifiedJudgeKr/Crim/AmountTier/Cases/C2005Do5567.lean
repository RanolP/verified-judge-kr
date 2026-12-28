import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2006-11-24 선고 2005도5567 (특정범죄가중처벌등에관한법률위반(조세)·제3자뇌물교부·제3자뇌물취득(일부인정된죄명:변호사법위반)·위증·위증교사·사기·특정경제범죄가중처벌등에관한법률위반(사기)·근로기준법위반·사문서위조·위조사문서행사)

원문: precedent-kr `형사/대법원/대법원_2006-11-24_2005도5567.md` (sha256 `455e5502d8dcbd33…`).
원심: 서울고등법원 2005-07-15 선고 2002노2570, precedent-kr `형사/하급심/서울고등법원_2005-07-15_2002노2570_2003노207_병합_2005노429_병합.md` (sha256 `f3037f3473f347e0…`).
문장 대장: `docs/agg3/ledger/2005도5567.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2005Do5567

namespace I1

/-!
## 쟁점 2005도5567-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s16] 원문: "선급금 반환채무 보증한도액인 30억 8천만 원 상당의 재산상 이익에 대한 사기죄는 이미 기수에 이르렀다고 보아"

이 판결이 스스로 세운 법리로 증명함: guarantee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항, 형법 제347조" -/
  f1 : w.law = .property
  /-- [m1] 원문: "형법 제347조" -/
  f2 : w.base = some .fraud
  /-- [s16] 원문: "보증한도액을 30억 8천만 원으로 하는 선급금 보증서를 발급받아" -/
  f3 : w.acts = [⟨.guarantee 3080000000, .self, none, none, none⟩]
  /-- [s13] 원문: "선급금 반환채무를 30억 8천만 원까지 보증한다는 선급금보증계약을 체결하고 건설공제조합으로부터 발행받은 선급금보증서를 ○○교회측에 교부한 사실이 넉넉히 인정되는바" -/
  f4 : w.exhaustive = true
  /-- [s13] 원문: "건설공제조합 담당자를 기망한 다음, 공소외 1 주식회사가 건설공제조합과 사이에 공소외 1 주식회사의 ○○교회에 대한 선급금 반환채무를 30억 8천만 원까지 보증한다는 선급금보증계약을 체결하고" -/
  f5 : w.multi = some false
  /-- [s16] 원문: "공소외 1 주식회사가 건설공제조합으로부터 보증한도액을 30억 8천만 원으로 하는 선급금 보증서를 발급받아" -/
  f6 : w.victimsDiffer = some false
  /-- [원심 서울고등법원 2005-07-15 선고 2002노2570 · a106] 원문: "1997. 7. 22.자 원계약서에는 1997. 7. 30.자 표준계약서와 달리"
  상급심이 수긍함: [s13] "허위의 건축공사표준계약서를 작성·제출하는 방법으로 건설공제조합 담당자를 기망한 다음" -/
  f7 : w.endedNotBefore = some 19970730
  /-- [s4] 원문: "서울고법 2005. 7. 15. 선고" -/
  f8 : w.lowerOn = some 20050715
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.endedOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "피고인 1의 기망에 의한 편취행위를 인정한 원심은 정당하고" -/
  a1 : w.baseCrime

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 2 := by
  have hA : AmountIs w 3080000000 := by
    refine ⟨hf.f4, ?_⟩
    simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, by intro _ h; rw [hf.f6] at h; cases h⟩, Or.inr (Or.inl hf.f5), by simp only [countedActs, coveredFrom, hf.f1, hf.f2, hf.f3]; decide⟩
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 3080000000, ⟨2, 500000000, 1, 3⟩, hA, ?_, rfl⟩
  simp only [Applies, hf.f1, hf.f7, hf.f8, hf.f9]
  exact ⟨by decide, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.guarantee 3080000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    victimsDiffer := some false
    endedNotBefore := some 19970730
    lowerOn := some 20050715
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2005Do5567
