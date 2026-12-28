import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2014-04-10 선고 2012두16787 (변상금연체료부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-04-10_2012두16787.md` (sha256 `79b941b73f40f8df…`).
문장 대장: `docs/stateprop72/ledger/2012두16787.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2012Du16787

namespace I1

/-!
## 쟁점 2012두16787-1 — 보정용

법원의 결론: 시효가 완성되기 전에 권리가 행사되었다
[s13] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: notice_interrupts
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "변상금에 대한 연체료를 부과한" -/
  f1 : w.claim = some .overdue
  /-- [s12] 원문: "피고가 2008. 7. 3. 원고에게 대법원판결에 의하여 확정된 변상금 314,055,082원에 대하여 그 납부기한인 2002. 12. 9.부터 2,033일의 연체일수에 해당하는 연체료 235,405,060원을 부과한 사실" -/
  f2 : (⟨.paymentNotice, .overdue, 20080703, some 20080703⟩ : Interrupt) ∈ w.interrupts
  /-- [s12] 원문: "2010. 3. 18. 원고에게 변상금 314,055,082원에 대하여" -/
  f3 : w.exercised = some 20100318
  /-- [s12] 원문: "2003. 7. 3. 이후부터 구 국유재산법 시행령이 정한 바에 따라 연체료를 부과할 수 있는 최종기한인 2007. 12. 9.까지의 기간에 대한 연체료 부분" -/
  f4 : ∃ d, w.accrued = some d ∧ 20030703 ≤ d ∧ d ≤ 20071209

theorem holding (w : World) (hf : Findings w) : InTime w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f4
  refine ⟨20080703, 20100318, .again d ⟨.paymentNotice, .overdue, 20080703, some 20080703⟩ (.start d hd) hf.f2 ⟨hf.f1, fun _ => by decide⟩ ?_ ?_ (Nat.le_refl _), hf.f3, by decide, by decide⟩
  · show d ≤ 20080703
    exact Nat.le_trans h2 (by decide)
  · show 20080703 ≤ d + 50000
    exact Nat.le_trans (by decide) (Nat.add_le_add_right h1 50000)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := some .overdue
    accrued := some 20050101
    exercised := some 20100318
    interrupts := [⟨.paymentNotice, .overdue, 20080703, some 20080703⟩] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012두16787-2 — 보정용

법원의 결론: 시효가 완성되었다
[s12] 원문: "2003. 7. 2. 이전의 기간에 대한 연체료 부과권은 소멸시효가 완성되었고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "변상금에 대한 연체료를 부과한" -/
  f1 : w.claim = some .overdue
  /-- [s12] 원문: "2003. 7. 3. 이후의 기간에 대한 연체료 부과권은 위 부과처분에 의하여 소멸시효가 중단되었으며" -/
  f2 : ∀ i ∈ w.interrupts, i.on = 20080703
  /-- [s12] 원문: "2010. 3. 18. 원고에게 변상금 314,055,082원에 대하여" -/
  f3 : w.exercised = some 20100318
  /-- [s12] 원문: "2003. 7. 2. 이전의 기간에 대한 연체료 부과권" -/
  f4 : ∃ d, w.accrued = some d ∧ d ≤ 20030702
  /-- [s12] 원문: "2008. 7. 3.부터 소급하여 5년을 경과한 2003. 7. 2. 이전의 기간에 대한 연체료 부과권은 소멸시효가 완성되었고" -/
  f5 : w.interruptsComplete = true

theorem holding (w : World) (hf : Findings w) : Extinct w := by
  obtain ⟨d, hd, hle⟩ := hf.f4
  have hlt : d + 50000 < 20080703 := Nat.lt_of_le_of_lt (Nat.add_le_add_right hle 50000) (by decide)
  have key : ∀ s, RunsFrom w s → s = d := by
    intro s hs
    induction hs with
    | start x hx => rw [hd] at hx; exact (Option.some.inj hx).symm
    | again x i _ hi _ _ hon _ ih =>
      rw [ih, hf.f2 i hi] at hon
      exact absurd hlt (Nat.not_lt.mpr hon)
  refine ⟨hf.f5, ⟨d, .start d hd⟩, ?_, 20100318, hf.f3, fun s hs => ?_⟩
  · rintro i hi _ ⟨s, hs, hle'⟩
    rw [key s hs, hf.f2 i hi] at hle'
    exact absurd hlt (Nat.not_lt.mpr hle')
  · rw [key s hs]
    exact Nat.lt_trans hlt (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := some .overdue
    accrued := some 20030101
    exercised := some 20100318
    interrupts := [⟨.paymentNotice, .overdue, 20080703, some 20080703⟩]
    interruptsComplete := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Property.StateUse.Cases.C2012Du16787
