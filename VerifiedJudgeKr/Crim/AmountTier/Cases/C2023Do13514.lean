import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2023-12-21 선고 2023도13514 (사기[일부인정된죄명:특정경제범죄가중처벌등에관한법률위반(사기)]·도로교통법위반(무면허운전)[사기 범행의 피해자들이 부부인 경우 사기죄의 죄수관계가 문제된 사건])

원문: precedent-kr `형사/대법원/대법원_2023-12-21_2023도13514.md` (sha256 `19c608dc42c1198c…`).
문장 대장: `docs/agg3/ledger/2023도13514.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2023Do13514

namespace I1

/-!
## 쟁점 2023도13514-1 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s31] 원문: "피해자들에 대한 사기죄의 피해법익은 동일하다고 평가될 수 있으므로 이들에 대한 사기죄는 포괄일죄를 구성한다"

**미증명** (no_facts): 순환: 부부인 두 피해자의 피해법익이 동일한지(포괄일죄인지)가 상고이유다. s31의 평가(sharedInterest)와 범의의 단일성·방법의 동일성을 전제로 받지 않았고, 규칙에는 인정사실에서 피해법익의 동일성을 끌어내는 길이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 특정경제범죄 가중처벌 등에 관한 법률(2012. 2. 10. 법률 제11304호로 개정되기 전의 것) 제3조 제1항" -/
  f1 : w.law = .property
  /-- [s33] 원문: "피해자 공소외 1, 공소외 2에 대한 사기죄" -/
  f2 : w.base = some .fraud
  /-- [s23] 원문: "피해자 공소외 2는 4억 7,500만 원, 피해자 공소외 1은 1억 원을 각각 자신 명의의 예금계좌에서 피고인에게 송금하였다" -/
  f3 : w.acts = [⟨.cash 475000000, .self, none, none, none⟩, ⟨.cash 100000000, .self, none, none, none⟩]
  /-- [s14] 원문: "합계 5억 7,500만 원을 피고인 명의의 계좌로 송금받아 이를 편취하였다" -/
  f4 : w.exhaustive = true
  /-- [s14] 원문: "2010. 11. 16. 4억 원, 같은 달 26. 7,500만 원, 2011. 5. 26. 1억 원" -/
  f5 : w.multi = some true
  /-- [s23] 원문: "피해자 공소외 2는 4억 7,500만 원, 피해자 공소외 1은 1억 원을 각각" -/
  f6 : w.victimsDiffer = some true
  /-- [s18] 원문: "2010. 11. 15.경 부부인 피해자들을 함께 만나" -/
  f7 : w.startedOn = some 20101115
  /-- [s14] 원문: "2011. 5. 26. 1억 원" -/
  f8 : w.endedOn = some 20110526
  /-- [s4] 원문: "2023. 9. 6. 선고" -/
  f9 : w.lowerOn = some 20230906
  /-- [m1] 원문: "2012. 2. 10. 법률 제11304호로 개정되기 전의 것" -/
  f10 : w.citedOldBefore = some 20120210

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "이 부분 공소사실을 유죄로 판단하였다" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.singleIntent → w.sameMethod → w.sharedInterest → Aggravated w 2 := by
  intro h1 h2 h3
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 575000000, ⟨2, 500000000, 1, 3⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f5, Or.inr ⟨h1, h2, Or.inr (Or.inr h3)⟩⟩, Or.inr (Or.inr ⟨20101115, Or.inl hf.f7, by simp only [coveredFrom, hf.f1, hf.f2]; decide⟩), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f8, hf.f9]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.cash 475000000, .self, none, none, none⟩, ⟨.cash 100000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    victimsDiffer := some true
    startedOn := some 20101115
    endedOn := some 20110526
    lowerOn := some 20230906
    baseCrime := True
    citedOldBefore := some 20120210 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2023Do13514
