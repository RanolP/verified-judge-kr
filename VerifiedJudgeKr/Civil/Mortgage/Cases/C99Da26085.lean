import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1999-09-21 선고 99다26085 (배당이의)

원문: precedent-kr `민사/대법원/대법원_1999-09-21_99다26085.md` (sha256 `76276c82f0f148e5…`).
문장 대장: `docs/mort360/ledger/99다26085.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C99Da26085

namespace I1

/-!
## 쟁점 99다26085-1 — hold-out(사후 검증)

법원의 결론: 그 사건으로는 피담보채권이 확정되지 않는다
[s14] 원문: "경락인이 경락대금을 완납한 때에 확정된다고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: fix_paid
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건과 같이 부동산의 후순위 근저당권자가 경매신청을 한 경우" -/
  f1 : w.happened .otherAuctionFiled = some true

theorem holding (w : World) (hf : Findings w) : Occurred w .otherAuctionFiled ∧ ¬ Fixes w .otherAuctionFiled ∧ ∀ d, w.event .otherAuctionPaid = some d → FixedOn w d := by
  exact ⟨Or.inr hf.f1, fun h => h, fun d hd => Or.inl ⟨.otherAuctionPaid, Or.inl ⟨d, hd⟩, hd⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    happened := fun c => if c = .otherAuctionFiled then some true else none }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C99Da26085
