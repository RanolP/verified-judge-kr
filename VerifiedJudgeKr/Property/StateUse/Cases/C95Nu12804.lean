import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1996-03-08 선고 95누12804 (국유재산무단사용변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1996-03-08_95누12804.md` (sha256 `b5546966cd3ff5b8…`).
문장 대장: `docs/stateprop72/ledger/95누12804.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C95Nu12804

namespace I1

/-!
## 쟁점 95누12804-1 — 보정용

법원의 결론: 시효가 완성되기 전에 권리가 행사되었다
[s16] 원문: "위 당초의 부과처분이 확정판결에 의하여 취소되었다 하여도 그 부과처분의 1991.11.23.자 납입고지는 소멸시효 중단의 효력이 있다 할 것이어서"

이 판결이 스스로 세운 법리로 증명함: notice_interrupts
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 사건 토지에 대한 변상금을 부과하는 이 사건 처분을 하였다" -/
  f1 : w.claim = some .surcharge
  /-- [s16] 원문: "그 부과처분의 1991.11.23.자 납입고지" -/
  f2 : (⟨.paymentNotice, .surcharge, 19911123, 19911123⟩ : Interrupt) ∈ w.interrupts
  /-- [s16] 원문: "피고는 다시 원고에 대하여 1993.8.28.자로" -/
  f3 : w.exercised = some 19930828
  /-- [s16] 원문: "1986.11.11.부터 1990.12.31.까지의 이 사건 토지에 대한 변상금" -/
  f4 : ∃ d, w.accrued = some d ∧ 19861111 ≤ d ∧ d ≤ 19901231
  /-- [s16] 원문: "1986.11.23.까지의 변상금 부분에 한하여서만" -/
  f5 : ∀ d, w.accrued = some d → 19861124 ≤ d

theorem holding (w : World) (hf : Findings w) : InTime w := by
  obtain ⟨d, hd, h1, h2⟩ := (by obtain ⟨d, hd, _, h⟩ := hf.f4; exact ⟨d, hd, hf.f5 d hd, h⟩ : ∃ d, w.accrued = some d ∧ 19861124 ≤ d ∧ d ≤ 19901231)
  refine ⟨19911123, 19930828, .again d ⟨.paymentNotice, .surcharge, 19911123, 19911123⟩ (.start d hd) hf.f2 ⟨hf.f1, fun _ => Or.inl rfl⟩ ?_ ?_ (Nat.le_refl _), hf.f3, by decide, by decide⟩
  · show d ≤ 19911123
    exact Nat.le_trans h2 (by decide)
  · show 19911123 ≤ d + 50000
    exact Nat.le_trans (by decide) (Nat.add_le_add_right h1 50000)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := some .surcharge
    accrued := some 19880101
    exercised := some 19930828
    interrupts := [⟨.paymentNotice, .surcharge, 19911123, 19911123⟩] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C95Nu12804
