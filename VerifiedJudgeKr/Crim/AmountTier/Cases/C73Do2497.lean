import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1974-02-26 선고 73도2497 (특정범죄가중처벌등에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_1974-02-26_73도2497.md` (sha256 `0328d9ddbcc936e7…`).
문장 대장: `docs/agg3/ledger/73도2497.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C73Do2497

namespace I1

/-!
## 쟁점 73도2497-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s13] 원문: "형법 제129조 제1항에 해당한다고 보고 처단하였음은 정당"

**미증명** (no_facts): 순환: 변호인 상고이유 제1점이 16회의 수뢰를 합해 가중처벌할 수 있는지(포괄일죄인지)를 다퉜고, 법원은 '포괄일죄로 볼 수 있는 것'이라는 결론만 적었다. 범의의 단일성과 범행방법의 동일성을 따로 말한 구절이 없어 전제로 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "특정범죄가중처벌 등에 관한 법률 제2조 제1항 제2호" -/
  f1 : w.law = .bribe
  /-- [s13] 원문: "형법 제129조 제1항" -/
  f2 : w.base = some .bribery
  /-- [s11] 원문: "합계금 2,778,000원의 뇌물을 받은 것" -/
  f3 : w.acts = [⟨.cash 2778000, .self, none, none, none⟩]
  /-- [s11] 원문: "합계금 2,778,000원" -/
  f4 : w.exhaustive = true
  /-- [s10] 원문: "16회에 걸쳐" -/
  f5 : w.multi = some true
  /-- [s10] 원문: "1970.1.26부터" -/
  f6 : w.startedOn = some 19700126
  /-- [s10] 원문: "같은 해 3.12까지" -/
  f7 : w.endedOn = some 19700312
  /-- [s4] 원문: "서울고등법원 1973.8.31. 선고" -/
  f8 : w.lowerOn = some 19730831
  /-- [s11] 원문: "원심 공동피고인 김성길으로부터" -/
  f9 : w.giversDiffer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "형법 제129조 제1항에 해당한다고 보고 처단하였음은 정당" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.foreignGiver ≠ some true → w.singleIntent → w.sameMethod → Aggravated w 2 := by
  intro hF
  intro hs hm
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], fun _ h => absurd h hF, 2778000, ⟨2, 500000, 1, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f5, Or.inr ⟨hs, hm, Or.inl ⟨hf.f1, by rw [hf.f9]; decide⟩⟩⟩, Or.inr (Or.inr ⟨19700126, Or.inl hf.f6, by simp only [coveredFrom, hf.f1, hf.f2]; decide⟩), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f7, hf.f8]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 2778000, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    startedOn := some 19700126
    endedOn := some 19700312
    lowerOn := some 19730831
    baseCrime := True
    giversDiffer := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C73Do2497
