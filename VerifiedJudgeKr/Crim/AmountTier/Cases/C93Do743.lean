import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1993-06-22 선고 93도743 (특정경제범죄가중처벌등에관한법률위반(업무상배임),공기호부정사용,부정수표단속법위반,특정경제범죄가중처벌등에관한법률위반(사기))

원문: precedent-kr `형사/대법원/대법원_1993-06-22_93도743.md` (sha256 `75195caf16cf0049…`).
문장 대장: `docs/agg3/ledger/93도743.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C93Do743

namespace I1

/-!
## 쟁점 93도743-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s43] 원문: "위 각 업무상 배임죄에 대하여 위 특경법 조항을 적용할 수도 없다"

**미증명** (no_facts): 순환: 포괄일죄인지 피해자별로 별개의 죄인지가 다툰 점이다. '각 피해자의 보호법익은 독립한 것'(s34)은 그 점에 대한 법원의 평가여서 ¬ sharedInterest를 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s43] 원문: "위 특경법 조항을" -/
  f1 : w.law = .property
  /-- [s43] 원문: "위 각 업무상 배임죄" -/
  f2 : w.base = some .breach
  /-- [s21] 원문: "11세대를 동 호수를 변경하여 이중양도하여 소유권이전등기를 경료함으로써" -/
  f3 : w.multi = some true
  /-- [s21] 원문: "피해자 11명에게 각 재산상 손해를 가하고" -/
  f4 : w.victimsDiffer = some true
  /-- [s34] 원문: "피해자들에 대하여 각 별도로 이 사건 아파트에 관하여 소유권이전등기절차를 이행하여 주어야 할 업무상의 임무가 있었다면" -/
  f5 : w.separateActs = some true
  /-- [s43] 원문: "5억원 이상이 되지 못하므로" -/
  f6 : w.eachBelow = some 500000000
  /-- [s21] 원문: "1991.5.27.경부터 같은 해 7.22.까지 사이에" -/
  f7 : w.endedOn = some 19910722
  /-- [s5] 원문: "1993.2.18. 선고" -/
  f8 : w.lowerOn = some 19930218

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.sharedInterest ∨ Excluded w := by
  by_cases hs : w.sharedInterest
  · exact Or.inl hs
  · refine Or.inr ⟨by simp [DomesticOk, hf.f1], Or.inr (Or.inl ⟨Or.inl ⟨hf.f1, ⟨_, hf.f2, by decide⟩, hf.f4, Or.inl hf.f5, hs⟩, 500000000, hf.f6, ?_⟩)⟩
    simp only [Applies, hf.f1, hf.f7, hf.f8]
    decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    multi := some true
    victimsDiffer := some true
    separateActs := some true
    eachBelow := some 500000000
    endedOn := some 19910722
    lowerOn := some 19930218 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93도743-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s56] 원문: "위 각 사기죄에 대하여 위 특경법 조항을 적용할 수도 없다"

**미증명** (no_facts): 순환: 포괄일죄인지 피해자별로 별개의 죄인지가 직권판단의 대상이다. 피해법익이 독립하다는 평가(¬ sharedInterest)를 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s56] 원문: "위 특경법 조항을" -/
  f1 : w.law = .property
  /-- [s56] 원문: "위 각 사기죄" -/
  f2 : w.base = some .fraud
  /-- [s50] 원문: "135회에 걸쳐" -/
  f3 : w.multi = some true
  /-- [s50] 원문: "135명의 분양희망자로부터" -/
  f4 : w.victimsDiffer = some true
  /-- [s50] 원문: "같은 방법으로 135회에 걸쳐 135명의 분양희망자로부터" -/
  f5 : w.separateActs = some true
  /-- [s56] 원문: "5억원 이상이 되지 못하므로" -/
  f6 : w.eachBelow = some 500000000
  /-- [s50] 원문: "1992.8. 중순경까지" -/
  f7 : w.endedNotBefore = some 19920801
  /-- [s5] 원문: "1993.2.18. 선고" -/
  f8 : w.lowerOn = some 19930218
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.endedOn = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.sharedInterest ∨ Excluded w := by
  by_cases hs : w.sharedInterest
  · exact Or.inl hs
  · refine Or.inr ⟨by simp [DomesticOk, hf.f1], Or.inr (Or.inl ⟨Or.inl ⟨hf.f1, ⟨_, hf.f2, by decide⟩, hf.f4, Or.inl hf.f5, hs⟩, 500000000, hf.f6, ?_⟩)⟩
    simp only [Applies, hf.f1, hf.f7, hf.f8, hf.f9]
    decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    multi := some true
    victimsDiffer := some true
    separateActs := some true
    eachBelow := some 500000000
    endedNotBefore := some 19920801
    lowerOn := some 19930218 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C93Do743
