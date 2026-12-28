import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2011-04-14 선고 2011도769 (특정경제범죄가중처벌등에관한법률위반(사기)·사기)

원문: precedent-kr `형사/대법원/대법원_2011-04-14_2011도769.md` (sha256 `1d51583384fdba01…`).
문장 대장: `docs/agg3/ledger/2011도769.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2011Do769

namespace I1

/-!
## 쟁점 2011도769-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s34] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조의 적용 여부도 달라질 수 있으므로"

**미증명** (court_undetermined): 법원은 피해법익이 동일하다고 볼 별다른 근거가 없는데도 포괄일죄로 본 원심에 죄수 심리미진 또는 법리오해가 있다고 하여 파기환송했고, 제3조의 적용 여부는 죄수 판단에 따라 달라질 수 있다고만 했다(s34).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "특정경제범죄 가중처벌 등에 관한 법률을 적용하고" -/
  f1 : w.law = .property
  /-- [s33] 원문: "피해자 공소외 2, 공소외 3에 대한 각 사기죄" -/
  f2 : w.base = some .fraud
  /-- [s33] 원문: "피해자들이 부부 사이이기는 하지만" -/
  f3 : w.victimsDiffer = some true
  /-- [s33] 원문: "피해자들에 대한 각 사기 행위" -/
  f4 : w.multi = some true
  /-- [s4] 원문: "2010. 12. 29. 선고" -/
  f5 : w.lowerOn = some 20101229

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OneCrime w → w.sharedInterest := by
  rintro (⟨h, _⟩ | ⟨_, h | ⟨_, _, ⟨h, _⟩ | h | h⟩⟩)
  · rw [hf.f4] at h; cases h
  · rw [hf.f2] at h; cases h
  · rw [hf.f1] at h; cases h
  · rw [hf.f3] at h; cases h
  · exact h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    victimsDiffer := some true
    multi := some true
    lowerOn := some 20101229 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2011Do769
