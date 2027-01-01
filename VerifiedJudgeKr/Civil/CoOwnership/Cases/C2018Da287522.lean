import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2020-05-21 선고 2018다287522 (부당이득금[공유물의 소수지분권자가 공유물을 독점적으로 점유하는 다른 소수지분권자를 상대로 방해배제와 인도를 청구하는 사건])

원문: precedent-kr `민사/대법원/대법원_2020-05-21_2018다287522.md` (sha256 `f43cff93abf8f2d9…`).
문장 대장: `docs/coown265/ledger/2018다287522.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2018Da287522

namespace I1

/-!
## 쟁점 2018다287522-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s75] 원문: "또 다른 소수지분권자인 피고를 상대로 토지의 인도를 청구할 수 없다"

이 판결이 스스로 세운 법리로 증명함: new_minority_no_delivery
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 이 사건 토지의 1/2 지분을 소유하고 있는" -/
  f1 : w.claimantCoOwner = some true
  /-- [s9] 원문: "원고는 이 사건 토지의 1/2 지분을 소유하고 있는" -/
  f2 : w.claimantShare = some (.frac 1 2)
  /-- [s75] 원문: "또 다른 소수지분권자인 피고" -/
  f3 : w.party = some .coOwner
  /-- [s75] 원문: "또 다른 소수지분권자인 피고" -/
  f4 : w.backingShare = some .notOverHalf
  /-- [s74] 원문: "독점적으로 점유하고 있다" -/
  f5 : w.exclusive = some true

theorem holding (w : World) (hf : Findings w) : w.decidedForClaimant ≠ some true → ¬ DeliveryAt 20200521 w := by
  intro hd
  show ¬ DeliveryNew w
  exact not_deliveryNew_of_minority w (Or.inl hf.f3) ⟨_, hf.f2, by simp [Holding.Minority, Share.Minority]⟩ hd

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    claimantShare := some (.frac 1 2)
    party := some .coOwner
    backingShare := some .notOverHalf
    exclusive := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018다287522-2 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s76] 원문: "원고는 지분권에 기초한 방해배제로서 공유 토지 위에 심어진 소나무 등 지상물의 수거를 청구할 수 있다"

**미증명** (no_facts): 이 사건 토지의 사용에 관한 협의나 과반수 결정이 없었다고 인정한 구절이 다수의견에 없다. 피고의 합의 주장은 s82에 주장으로만 나오고, s84는 원심의 사실인정에 잘못이 없다고만 할 뿐 그 내용을 적지 않았다. s11과 s14는 쟁점을 말하는 문장이다. 그래서 w.decidedForParty = some false를 전제로 둘 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 이 사건 토지의 1/2 지분을 소유하고 있는" -/
  f1 : w.claimantCoOwner = some true
  /-- [s75] 원문: "또 다른 소수지분권자인 피고" -/
  f2 : w.party = some .coOwner
  /-- [s75] 원문: "또 다른 소수지분권자인 피고" -/
  f3 : w.backingShare = some .notOverHalf
  /-- [s74] 원문: "독점적으로 점유하고 있다" -/
  f4 : w.exclusive = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.decidedForParty = some false → Exclusion w := by
  intro h
  exact ⟨hf.f1, Or.inr (Or.inl ⟨Or.inl hf.f2, hf.f4, ⟨_, hf.f3, trivial⟩, h⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    party := some .coOwner
    backingShare := some .notOverHalf
    exclusive := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C2018Da287522
