import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대구지방법원 2006-10-11 선고 2005고합694 (특정경제범죄가중처벌등에관한법률위반(사기)(인정된죄명:사기))

원문: precedent-kr `형사/하급심/대구지방법원_2006-10-11_2005고합694.md` (sha256 `ae216c089e0ad6ee…`).
문장 대장: `docs/agg3/ledger/2005고합694.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2005GoHap694

namespace I1

/-!
## 쟁점 2005고합694-1 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s121] 원문: "그렇다면 피고인들의 이 사건 사기범행으로 취득한 이득액이 5억 이상에 해당되지 않아 피고인들에게는"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s122] 원문: "특경법 제3조 제1항을" -/
  f1 : w.law = .property
  /-- [s123] 원문: "이와 단일죄의 관계에 있는 사기죄를 유죄로 인정한 이상" -/
  f2 : w.base = some .fraud
  /-- [s118] 원문: "2005. 6. 21. 기준 감정가가 523,980,000원이므로(매매계약 체결 이후 위 감정시점에 이르기까지 이 사건 토지의 시세가 급락하였다는 볼 만한 사정은 없다), 이 사건 사기 범죄로 피고인들이 취득한 부동산의 재산상 가액은 많아도 293,980,000(523,980,000-230,000,000)원" -/
  f3 : w.acts = [⟨.encumbered 523980000 230000000, .self, none, none, none⟩]
  /-- [s118] 원문: "이 사건 사기 범죄로 피고인들이 취득한 부동산" -/
  f4 : w.exhaustive = true
  /-- [s23] 원문: "2004. 6. 16. 위 회사 법인등기부에 대표이사를" -/
  f5 : w.endedOn = some 20040616
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.citedOldBefore = none

theorem holding (w : World) (hf : Findings w) : Excluded w := by
  refine ⟨by simp [DomesticOk, hf.f1], Or.inr (Or.inr (Or.inr (Or.inl ⟨by simp [hf.f1], hf.f4, ?_, ?_⟩)))⟩
  · simp only [hf.f3]; decide
  · have hs : sumActs (countedActs w) = 293980000 := by simp only [countedActs, coveredFrom, hf.f1, hf.f2, hf.f3]; decide
    rw [hs]
    simp only [Applies, hf.f1, hf.f5, hf.f6, hf.f7]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.encumbered 523980000 230000000, .self, none, none, none⟩]
    exhaustive := true
    endedOn := some 20040616 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2005GoHap694
