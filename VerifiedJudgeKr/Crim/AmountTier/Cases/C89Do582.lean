import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1989-06-13 선고 89도582 (특정경제범죄가중처벌등에관한법률위반,사기)

원문: precedent-kr `형사/대법원/대법원_1989-06-13_89도582.md` (sha256 `55e7b439d252f231…`).
문장 대장: `docs/agg3/ledger/89도582.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C89Do582

namespace I1

/-!
## 쟁점 89도582-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s14] 원문: "형법 제347조 제1항을 각 적용한 것은 옳고"

**미증명** (no_facts): 순환: 피해자별로 별개의 죄인지(죄수)가 다툰 점이어서 피해법익이 동일하지 않다는 평가(¬ sharedInterest)를 전제로 받지 않았다. 또 이득액이 1억 원 미만인 피해자가 여럿인지 적은 구절이 없어 victimsDiffer도 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "특경법 제3조 제1항 제3호를, 1억원 미만인 때에는" -/
  f1 : w.law = .property
  /-- [s12] 원문: "각 피해자마다 1개의 사기죄가 성립된다" -/
  f2 : w.base = some .fraud
  /-- [s12] 원문: "1987.6.초순경부터 1988.4.20까지" -/
  f3 : w.endedNotBefore = some 19870601
  /-- [s4] 원문: "1989.1.27. 선고" -/
  f4 : w.lowerOn = some 19890127
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.endedOn = none
  /-- [s12] 원문: "피해자 18명에게 재형저축중도해약자가 있는데 그 해약금을 대납하고 만기까지의 월불입금을 납부하면 많은 이익을 볼 수 있으니 위 해약금을 대납하고 월불입금을 납부하여 만기가 되면 피고인이 원금과 이자를 수령하여 전해 주겠다고 거짓말을 하여 이에 속은 피해자들로부터 각각 원판시 금액을 편취한" -/
  f6 : w.separateActs = some true
  /-- [s13] 원문: "1억원 미만인 때에는" -/
  f7 : w.eachBelow = some 100000000

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.victimsDiffer = some true → w.sharedInterest ∨ Excluded w := by
  intro hv
  by_cases hs : w.sharedInterest
  · exact Or.inl hs
  · refine Or.inr ⟨by simp [DomesticOk, hf.f1], Or.inr (Or.inl ⟨Or.inl ⟨hf.f1, ⟨_, hf.f2, by decide⟩, hv, Or.inl hf.f6, hs⟩, 100000000, hf.f7, ?_⟩)⟩
    simp only [Applies, hf.f1, hf.f3, hf.f4, hf.f5]
    decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    separateActs := some true
    eachBelow := some 100000000
    endedNotBefore := some 19870601
    lowerOn := some 19890127 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 89도582-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s20] 원문: "피고인을 단순사기의 특경법위반으로 의율 처단한 것은 정당하고"

**미증명** (no_facts): 이득액이 1억 원 이상 10억 원 미만인 피해자의 실제 이득액이 판결문에 없고('원판시 금액'), 그 피해자에 대한 행위가 하나인지도 적혀 있지 않다. acts·exhaustive·multi를 채울 수 없어 AmountIs가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "특경법 제3조 제1항 제3호를, 1억원 미만인 때에는" -/
  f1 : w.law = .property
  /-- [s12] 원문: "각 피해자마다 1개의 사기죄가 성립된다" -/
  f2 : w.base = some .fraud
  /-- [s12] 원문: "1987.6.초순경부터 1988.4.20까지" -/
  f3 : w.endedNotBefore = some 19870601
  /-- [s4] 원문: "1989.1.27. 선고" -/
  f4 : w.lowerOn = some 19890127
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.endedOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이에 속은 피해자들로부터 각각 원판시 금액을 편취한 범죄사실을 인정한 다음" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ (∀ a : Won, 100000000 ≤ a → a < 1000000000 → Applies w a (some ⟨3, 100000000, 1, 3⟩)) := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], ?_⟩
  intro a h1 h2
  have hv : versionAt .property 19870601 = some ⟨19840101, [⟨1, 5000000000, 3, 7⟩, ⟨2, 1000000000, 2, 5⟩, ⟨3, 100000000, 1, 3⟩]⟩ := by decide
  have hn : (versions .property).filter (fun v => decide (19870601 < v.from_) && decide (v.from_ ≤ 19890127)) = [] := by decide
  have h5 : ¬ (5000000000 : Won) ≤ a := fun h => absurd (Int.lt_of_le_of_lt h h2) (by decide)
  have h6 : ¬ (1000000000 : Won) ≤ a := fun h => absurd (Int.lt_of_le_of_lt h h2) (by decide)
  simp only [Applies, hf.f1, hf.f3, hf.f4, hf.f5]
  refine ⟨by decide, ?_, by rw [hn]; simp⟩
  simp only [lightest, hv, hn, List.foldl]
  simp [Version.bracket, List.find?, h1, h5, h6]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    endedNotBefore := some 19870601
    lowerOn := some 19890127
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C89Do582
