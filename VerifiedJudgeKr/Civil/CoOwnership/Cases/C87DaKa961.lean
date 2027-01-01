import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1988-02-23 선고 87다카961 (원인무효에인한소유권이전등기말소등)

원문: precedent-kr `민사/대법원/대법원_1988-02-23_87다카961.md` (sha256 `a9b496035aeabc37…`).
문장 대장: `docs/coown265/ledger/87다카961.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C87DaKa961

namespace I1

/-!
## 쟁점 87다카961-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s94] 원문: "판결결과에 영향을 미친 위법을 범한 것임이 분명하므로"

이 판결이 스스로 세운 법리로 증명함: cancel_all_but_registrant
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "원고가 각지분 1/3씩의 공동재산 상속인이 되었으며" -/
  f1 : w.claimantCoOwner = some true
  /-- [s94] 원문: "소유권이전등기말소등기절차의 이행을 구하고 있음" -/
  f2 : w.solo = some .cancelVoidReg
  /-- [s39] 원문: "2 등 5인이 각 그 공동상속인이 된 사실" -/
  f3 : w.party = some .coOwner
  /-- [s57] 원문: "매수한 것처럼 관계서류를 위조하여 그 명의로 소유권이전등기를 경료한 사실이 인정되므로" -/
  f4 : w.regForged = some true
  /-- [s91] 원문: "그 단독명의의 소유권이전등기절차를 경료하였음을 전제로 하여(위 주장사실은 원심이 인정하고 있는 터이다)" -/
  f5 : w.regHitsClaimant = some true
  /-- [s94] 원문: "소유지분인 1/3에 관한 소유권이전등기말소등기절차의 이행을 구하고 있음에도" -/
  f6 : w.forOthersShare = some true

theorem holding (w : World) (hf : Findings w) : w.conflictShown ≠ some true → w.conflictsOthers ≠ some true → OthersPartCancel w := by
  intro h1 h2
  exact ⟨hf.f1, hf.f2, Or.inr ⟨hf.f4, hf.f3, hf.f6⟩, hf.f5, hf.f3, hf.f6, h2, h1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    solo := some .cancelVoidReg
    party := some .coOwner
    regForged := some true
    regHitsClaimant := some true
    forOthersShare := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C87DaKa961
