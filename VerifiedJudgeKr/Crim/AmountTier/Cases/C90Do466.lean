import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1990-06-26 선고 90도466 (특정범죄가중처벌등에관한법률위반,뇌물수수)

원문: precedent-kr `형사/대법원/대법원_1990-06-26_90도466.md` (sha256 `40b4580f5e2cc036…`).
문장 대장: `docs/agg3/ledger/90도466.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C90Do466

namespace I1

/-!
## 쟁점 90도466-1 — hold-out(사후 검증)

법원의 결론: 액수나 죄수에 관한 그 밖의 판단만 했다
[s14] 원문: "합계금 4,500,000원을 받은 사실을 포괄1죄로 다스린 원심의 조치는 정당하고"

**미증명** (other): 법원은 피고인 3의 세 차례 수수가 포괄1죄인지만 판단했고 특정범죄가중법의 적용 여부나 적용한 호를 본문에서 말하지 않았다(사건명과 참조조문에만 나온다). 죄수가 다툰 점이라 범의의 단일성 등을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m3] 원문: "특정범죄가중처벌등에관한법률 제2조 제1항" -/
  f1 : w.law = .bribe
  /-- [s14] 원문: "다른 공무원의 관광호텔사업승인에 따른 직무사항의 알선에 관하여 교제비 명목으로" -/
  f2 : w.base = some .bribery
  /-- [s14] 원문: "합계금 4,500,000원을 받은 사실" -/
  f3 : w.acts = [⟨.cash 4500000, .self, none, none, none⟩]
  /-- [s14] 원문: "합계금 4,500,000원" -/
  f4 : w.exhaustive = true
  /-- [s14] 원문: "세차례에 걸쳐" -/
  f5 : w.multi = some true
  /-- [s14] 원문: "1987.1.하순 및 같은 해 3. 하순" -/
  f6 : w.endedNotBefore = some 19870301
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.endedOn = none
  /-- [s5] 원문: "서울고등법원 1990.1.19. 선고" -/
  f8 : w.lowerOn = some 19900119
  /-- [s14] 원문: "1986.12.중순" -/
  f9 : w.startedNotBefore = some 19861201
  /-- [s14] 원문: "임 영식으로부터" -/
  f10 : w.giversDiffer = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.foreignGiver ≠ some true → w.singleIntent → w.sameMethod → Meets w 2 := by
  intro hF
  intro hs hm
  refine ⟨by simp [Covered, hf.f1, hf.f2], fun _ h => absurd h hF, 4500000, ⟨2, 2000000, 1, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f5, Or.inr ⟨hs, hm, Or.inl ⟨hf.f1, by rw [hf.f10]; decide⟩⟩⟩, Or.inr (Or.inr ⟨19861201, Or.inr hf.f9, by simp only [coveredFrom, hf.f1, hf.f2]; decide⟩), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f6, hf.f7, hf.f8]
    exact ⟨by decide, by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 4500000, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    startedNotBefore := some 19861201
    endedNotBefore := some 19870301
    lowerOn := some 19900119
    giversDiffer := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C90Do466
