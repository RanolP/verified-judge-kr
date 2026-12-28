import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2024-06-13 선고 2024다213157 (건물인도[건물에서의 퇴거를 구하였는데 건물의 인도를 명할 수 있는지 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2024-06-13_2024다213157.md` (sha256 `efba99997f8f2ee2…`).
문장 대장: `docs/coown265/ledger/2024다213157.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2024Da213157

namespace I1

/-!
## 쟁점 2024다213157-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s21] 원문: "소수지분권자인 원고는 피고를 상대로 그 인도를 청구할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고와 피고는 이 사건 건물을 1/2의 지분 비율로 공유하고 있다" -/
  f1 : w.claimantShare = some (.frac 1 2)
  /-- [s20] 원문: "원고와 피고는 이 사건 건물을 1/2의 지분 비율로 공유하고 있다" -/
  f2 : w.party = some .coOwner

theorem holding (w : World) (hf : Findings w) : ¬ DeliveryAt 20200521 w := by
  intro h
  exact not_deliveryNew_of_minority w (Or.inl hf.f2)
    ⟨_, hf.f1, by simp [Holding.Minority, Share.Minority]⟩ (by simpa [DeliveryAt] using h)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantShare := some (.frac 1 2)
    party := some .coOwner }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024다213157-2 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s26] 원문: "위 금액의 지급을 명한 원심의 판단에 상고이유 주장과 같이 공유물에 관한 공유자의 사용수익 권능과 부당이득에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고와 피고는 이 사건 건물을 1/2의 지분 비율로 공유하고 있다" -/
  f1 : w.claimantCoOwner = some true
  /-- [s20] 원문: "원고와 피고는 이 사건 건물을 1/2의 지분 비율로 공유하고 있다" -/
  f2 : w.party = some .coOwner
  /-- [s25] 원문: "이 사건 건물 중 지상 1, 2층을 독점적으로 사용한 것" -/
  f3 : w.exclusive = some true

theorem holding (w : World) (hf : Findings w) : GainElements w := by
  exact ⟨hf.f1, hf.f3, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    party := some .coOwner
    exclusive := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C2024Da213157
