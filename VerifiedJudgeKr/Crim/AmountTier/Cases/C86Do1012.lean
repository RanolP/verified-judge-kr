import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1986-07-22 선고 86도1012 (상습사기,특정경제범죄가중처벌등에관한법률위반,유가증권위조)

원문: precedent-kr `형사/대법원/대법원_1986-07-22_86도1012.md` (sha256 `9ea3df7233d93b30…`).
문장 대장: `docs/agg3/ledger/86도1012.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C86Do1012

namespace I1

/-!
## 쟁점 86도1012-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s19] 원문: "특정경제범죄가중처벌등에 관한 법률위반의 죄로 처단하여야 할 것이다"

**미증명** (no_facts): 법률 시행(1984. 1. 1.) 뒤에 편취한 금액이 얼마인지, 각 행위의 날짜가 언제인지 적은 구절이 없다. 원심 설시에 시행 후 합계가 '하한을 넘고 있다 하더라도'라는 말(s14)만 있어 acts·exhaustive를 채울 수 없고 AmountIs가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "특정경제범죄가중처벌등에 관한 법률시행 이후의 범행으로" -/
  f1 : w.law = .property
  /-- [s18] 원문: "상습으로 사기의 범죄행위를 되풀이 한 경우" -/
  f2 : w.base = some .habitual
  /-- [s18] 원문: "상습으로 사기의 범죄행위를 되풀이 한 경우" -/
  f3 : w.multi = some true
  /-- [s14] 원문: "특정경제범죄가중처벌등에 관한 법률이 시행된 1984.1.1 전후에 걸쳐 행하여진" -/
  f4 : w.endedNotBefore = some 19840101
  /-- [s5] 원문: "1986.4.10 선고" -/
  f5 : w.lowerOn = some 19860410
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.endedOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "피고인에 대한 그 판시 범죄사실들을 넉넉히 인정할 수 있으므로" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ OneCrime w ∧ (∀ a : Won, 100000000 ≤ a → a < 1000000000 → Applies w a (some ⟨3, 100000000, 1, 3⟩)) := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], Or.inr ⟨hf.f3, Or.inl hf.f2⟩, ?_⟩
  intro a h1 h2
  have hv : versionAt .property 19840101 = some ⟨19840101, [⟨1, 5000000000, 3, 7⟩, ⟨2, 1000000000, 2, 5⟩, ⟨3, 100000000, 1, 3⟩]⟩ := by decide
  have hn : (versions .property).filter (fun v => decide (19840101 < v.from_) && decide (v.from_ ≤ 19860410)) = [] := by decide
  have h5 : ¬ (5000000000 : Won) ≤ a := fun h => absurd (Int.lt_of_le_of_lt h h2) (by decide)
  have h6 : ¬ (1000000000 : Won) ≤ a := fun h => absurd (Int.lt_of_le_of_lt h h2) (by decide)
  simp only [Applies, hf.f1, hf.f4, hf.f5, hf.f6]
  refine ⟨by decide, ?_, by rw [hn]; simp⟩
  simp only [lightest, hv, hn, List.foldl]
  simp [Version.bracket, List.find?, h1, h5, h6]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .habitual
    multi := some true
    endedNotBefore := some 19840101
    lowerOn := some 19860410
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C86Do1012
