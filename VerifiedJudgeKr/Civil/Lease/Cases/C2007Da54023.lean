import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2008-03-13 선고 2007다54023 (건물명도등)

원문: precedent-kr `민사/대법원/대법원_2008-03-13_2007다54023.md` (sha256 `28c63a9d887dd9ae…`).
문장 대장: `docs/lease3/ledger/2007다54023.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2007Da54023

namespace I1

/-!
## 쟁점 2007다54023-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s18] 원문: "원고에 대한 관계에서 피고의 대항력은 계속 유지되었다고 하여"

이 판결이 스스로 세운 법리로 증명함: cancel_restored
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고는 직권말소 이전에 이 사건 부동산에 대한 매각허가결정을 받았으므로" -/
  f1 : w.rival = .auctionBuyer
  /-- [s18] 원문: "원고는 직권말소 이전에 이 사건 부동산에 대한 매각허가결정을 받았으므로, 직권말소 후 재등록이 이루어지기 전에" -/
  f2 : ∃ c r i : Nat, w.cancelledOn = some c ∧ w.restoredOn = some r ∧ w.rivalInterests = [i] ∧ i < c
  /-- [s18] 원문: "피고가 주민등록이 직권말소된 후 이의를 제기하여 피고의 주민등록이 직권으로 재등록되었고" -/
  f3 : w.restoredOnObjection = true

theorem holding (w : World) (hf : Findings w) : CancelCured w := by
  obtain ⟨c, r, i, hc, hr, hl, hlt⟩ := hf.f2
  refine ⟨c, r, hc, hr, hf.f3, ?_, ?_⟩
  · rw [hl]; simp
  · intro k hk
    rw [hl] at hk
    simp at hk
    subst hk
    exact Or.inl hlt

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .auctionBuyer
    cancelledOn := some 20060201
    restoredOn := some 20060301
    restoredOnObjection := true
    rivalInterests := [20060101] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2007Da54023
