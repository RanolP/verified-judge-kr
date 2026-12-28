import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 2013-04-26 선고 2012노3384 (특정범죄가중처벌등에 관한 법률 위반(뇌물)·뇌물공여)

원문: precedent-kr `형사/하급심/서울고등법원_2013-04-26_2012노3384.md` (sha256 `b159d223b6f30731…`).
문장 대장: `docs/agg3/ledger/2012노3384.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2012No3384

namespace I1

/-!
## 쟁점 2012노3384-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s298] 원문: "특정범죄 가중처벌 등에 관한 법률 제2조 제1항 제3호"

**미증명** (no_facts): 순환: 피고인 1이 범의의 단일성을 부정하며 경합범이라고 다퉜으므로(s231-s232) s237·s239의 '단일한 범의', '동종의 범행'을 전제로 받을 수 없다. 직무관련성(알선에 관한 대가인지)과 고의도 다툰 점이어서 baseCrime을 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s298] 원문: "특정범죄 가중처벌 등에 관한 법률 제2조 제1항 제3호" -/
  f1 : w.law = .bribe
  /-- [s299] 원문: "형법 제132조" -/
  f2 : w.base = some .bribery
  /-- [s320] 원문: "41,886,371원(=2,693,690원 + 26,000,000원 + 13,192,681원)" -/
  f3 : w.acts = [⟨.cash 2693690, .self, none, none, none⟩, ⟨.cash 26000000, .self, none, none, none⟩, ⟨.cash 13192681, .self, none, none, none⟩]
  /-- [s59] 원문: "합계 41,886,371원 상당의 뇌물을 수수하였다" -/
  f4 : w.exhaustive = true
  /-- [s236] 원문: "9차례에 걸친 향응, 61차례에 걸친 법인카드 사용" -/
  f5 : w.multi = some true
  /-- [s55] 원문: "2006. 11. 10.경부터" -/
  f6 : w.startedNotBefore = some 20061101
  /-- [s55] 원문: "2011. 11. 4.경까지" -/
  f7 : w.endedOn = some 20111104
  /-- [s5] 원문: "서울중앙지법 2012. 10. 5. 선고" -/
  f8 : w.lowerOn = some 20121005
  /-- [s55] 원문: "피고인 2로부터" -/
  f9 : w.giversDiffer = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.singleIntent → w.sameMethod → Meets w 3 := by
  intro hs hm
  refine ⟨by simp [Covered, hf.f1, hf.f2], fun _ _ _ => Or.inr (Or.inl ⟨20111104, hf.f7, by decide⟩), 41886371, ⟨3, 30000000, 1, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f5, Or.inr ⟨hs, hm, Or.inl ⟨hf.f1, by rw [hf.f9]; decide⟩⟩⟩, Or.inr (Or.inr ⟨20061101, Or.inr hf.f6, by simp only [coveredFrom, hf.f1, hf.f2]; decide⟩), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f7, hf.f8]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 2693690, .self, none, none, none⟩, ⟨.cash 26000000, .self, none, none, none⟩, ⟨.cash 13192681, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    startedNotBefore := some 20061101
    endedOn := some 20111104
    lowerOn := some 20121005
    giversDiffer := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2012No3384
