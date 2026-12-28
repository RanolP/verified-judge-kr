import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울중앙지방법원 2006-12-14 선고 2006고합1139 (특정범죄가중처벌등에관한법률위반(뇌물))

원문: precedent-kr `형사/하급심/서울중앙지방법원_2006-12-14_2006고합1139.md` (sha256 `2bb20460d7551f70…`).
문장 대장: `docs/agg3/ledger/2006고합1139.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2006GoHap1139

namespace I1

/-!
## 쟁점 2006고합1139-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s55] 원문: "구 특정범죄가중처벌 등에 관한 법률(2005. 12. 29. 법률 제7767호로 개정되기 전의 것) 제2조 제1항 제2호"

**미증명** (no_facts): 송금받은 3,500만 원과 향응 132만 원을 하나의 죄로 묶는 데 필요한 범의의 단일성과 방법의 동일성을 말한 구절이 없다. 법원은 합계액을 적고 제2호 하나만 적용했을 뿐 죄수를 설명하지 않았다. 직무관련성과 차용금인지가 다툰 점이어서 baseCrime도 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
structure Findings (w : World) : Prop where
  /-- [s55] 원문: "구 특정범죄가중처벌 등에 관한 법률" -/
  f1 : w.law = .bribe
  /-- [s56] 원문: "형법 제129조 제1항" -/
  f2 : w.base = some .bribery
  /-- [s112] 원문: "피고인과 피고인의 처에 대한 부분은 약 132만 원이었다" -/
  f3 : w.acts[1]? = some ⟨.asset 1320000, .self, none, none, none⟩
  /-- [s22] 원문: "금 3,500만 원을 송금받고" -/
  f4 : w.acts[0]? = some ⟨.cash 35000000, .self, none, none, none⟩
  /-- [s26] 원문: "합계 금 3,632만 원 상당" -/
  f5 : w.acts.length = 2
  /-- [s26] 원문: "합계 금 3,632만 원 상당" -/
  f6 : w.exhaustive = true
  /-- [s26] 원문: "합계 금 3,632만 원 상당" -/
  f7 : w.multi = some true
  /-- [s19] 원문: "2005. 5. 11.경" -/
  f8 : w.startedNotBefore = some 20050501
  /-- [s23] 원문: "2005. 5. 29.경까지" -/
  f9 : w.endedOn = some 20050529
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.lowerOn = none
  /-- [s55] 원문: "2005. 12. 29. 법률 제7767호로 개정되기 전의 것" -/
  f11 : w.citedOldBefore = some 20060330
  /-- [s204] 원문: "공소외 1로부터 이 사건 금원 및 향응을 제공받아" -/
  f12 : w.giversDiffer = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.singleIntent → w.sameMethod → Meets w 2 := by
  intro hs hm
  have hacts : w.acts = [⟨.cash 35000000, .self, none, none, none⟩, ⟨.asset 1320000, .self, none, none, none⟩] := by
    have aux : ∀ l : List Act, ∀ x y : Act, l[0]? = some x → l[1]? = some y → l.length = 2 → l = [x, y] := by
      intro l x y h0 h1 h3
      match l, h3 with
      | [a, b], _ => simp at h0 h1; simp [h0, h1]
    exact aux _ _ _ hf.f4 hf.f3 hf.f5
  refine ⟨by simp [Covered, hf.f1, hf.f2], fun _ _ _ => Or.inr (Or.inl ⟨20050529, hf.f9, by decide⟩), 36320000, ⟨2, 10000000, 1, 5⟩, ⟨hf.f6, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f7, Or.inr ⟨hs, hm, Or.inl ⟨hf.f1, by rw [hf.f12]; decide⟩⟩⟩, Or.inr (Or.inr ⟨20050501, Or.inr hf.f8, by simp only [coveredFrom, hf.f1, hf.f2]; decide⟩), by simp [countedActs, hf.f1, hacts, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f9, hf.f10, hf.f11]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 35000000, .self, none, none, none⟩, ⟨.asset 1320000, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    startedNotBefore := some 20050501
    endedOn := some 20050529
    citedOldBefore := some 20060330
    giversDiffer := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2006GoHap1139
