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

**미증명** (vocab_gap): 순환: 어느 기간분의 기산일이 1986. 11. 24. 이후인지를 말하는 구절은 "1986.11.23.까지의 변상금 부분에 한하여서만 시효가 완성되어 소멸"이라는 결론 문장뿐이고, 점유 기간만 있을 뿐 기산일은 따로 적혀 있지 않다. 다툰 점(취소된 부과처분의 납입고지에 중단 효력이 남는지)을 말할, 부과처분이 취소되었다는 사실의 필드도 없다. 기산일이 그 범위에 있으면 기간 안이라는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 사건 토지에 대한 변상금을 부과하는 이 사건 처분을 하였다" -/
  f1 : w.claim = some .surcharge
  /-- [s16] 원문: "그 부과처분의 1991.11.23.자 납입고지" -/
  f2 : (⟨.paymentNotice, .surcharge, 19911123, none⟩ : Interrupt) ∈ w.interrupts
  /-- [s16] 원문: "피고는 다시 원고에 대하여 1993.8.28.자로" -/
  f3 : w.exercised = some 19930828

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, w.accrued = some d → 19861124 ≤ d → d ≤ 19901231 → InTime w := by
  intro d hd h1 h2
  refine ⟨19911123, 19930828, .again d ⟨.paymentNotice, .surcharge, 19911123, none⟩ (.start d hd) hf.f2 ⟨hf.f1, (by decide : Claim.surcharge ≠ .refund)⟩ ?_ ?_ (Nat.le_refl _), hf.f3, by decide, by decide⟩
  · show d ≤ 19911123
    exact Nat.le_trans h2 (by decide)
  · show 19911123 ≤ d + 50000
    exact Nat.le_trans (by decide) (Nat.add_le_add_right h1 50000)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := some .surcharge
    accrued := some 19880101
    exercised := some 19930828
    interrupts := [⟨.paymentNotice, .surcharge, 19911123, none⟩] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C95Nu12804
