import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 인천지방법원 1997-08-27 선고 96고합416_620 (특정경제범죄가중처벌등에관한법률위반(사기)·폭력행위등처벌에관한법률위반·사기·부정수표단속법위반·미수)

원문: precedent-kr `형사/하급심/인천지방법원_1997-08-27_96고합416_620.md` (sha256 `b5b53472fded9f5b…`).
문장 대장: `docs/agg3/ledger/96고합416_620.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C96GoHap416_620

namespace I1

/-!
## 쟁점 96고합416_620-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s37] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호, 형법 제347조 제1항(판시 제1의 사기의 점"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s37] 원문: "형법 제347조 제1항(판시 제1의 사기의 점" -/
  f2 : w.base = some .fraud
  /-- [s10] 원문: "위 그랜드코아 빌딩부지 632.1㎡(당시 시가 금 2,220,000,000원 상당)에 채권최고액 금 5,200,000,000원의 제1순위 근저당권을 설정해 주면" -/
  f3 : w.acts = [⟨.mortgage 2220000000 0 5200000000, .self, none, none, none⟩]
  /-- [s10] 원문: "위 빌딩 부지에 근저당권자를 피고인 1로 하는 채권최고액 금 5,200,000,000원의 제1순위 근저당권 설정등기를 받고도" -/
  f4 : w.exhaustive = true
  /-- [s37] 원문: "판시 제1의 사기의 점" -/
  f5 : w.multi = some false
  /-- [s10] 원문: "같은 달 11. 위 빌딩 부지에" -/
  f6 : w.endedOn = some 19950411
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.citedOldBefore = none
  /-- [s10] 원문: "이에 속은 동인으로부터" -/
  f9 : w.victimsDiffer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "판시 각 사실은 모두 그 증명이 있다" -/
  a1 : w.baseCrime

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 2 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 2220000000, ⟨2, 500000000, 1, 3⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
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
    base := some .fraud
    acts := [⟨.mortgage 2220000000 0 5200000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    endedOn := some 19950411
    lowerOn := none
    citedOldBefore := none
    victimsDiffer := some false
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C96GoHap416_620
