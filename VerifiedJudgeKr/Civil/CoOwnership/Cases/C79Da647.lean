import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1979-06-12 선고 79다647 (건물철거)

원문: precedent-kr `민사/대법원/대법원_1979-06-12_79다647.md` (sha256 `4fbfd53cf05096f7…`).
문장 대장: `docs/coown265/ledger/79다647.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C79Da647

namespace I1

/-!
## 쟁점 79다647-1 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s8] 원문: "공유자의 한 사람인 원고의 보존행위로서의 이 사건 청구는 이유있다 할 것"

**미증명** (vocab_gap): 피고는 아직 공유자가 아니라 소외 1의 2분의 1 지분에 관한 취득시효 완성에 따른 이전등기청구권을 가진 사람이다. w.party의 값(공유자, 공유자에게서 허락받은 제3자, 권원 없는 제3자) 어디에도 맞지 않아 옮길 수 없다. 피고를 2분의 1 지분의 공유자로 보면 결론이 나온다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "공유자의 한 사람인 원고" -/
  f1 : w.claimantCoOwner = some true
  /-- [s8] 원문: "그 나머지 2분의 1 지분권자인 원고" -/
  f2 : w.claimantShare = some (.frac 1 2)
  /-- [s8] 원문: "피고의 이 사건 대지에 관한 독점적 사용·수익 상태" -/
  f3 : w.exclusive = some true
  /-- [s8] 원문: "원·피고간에 그 사용·수익에 관한 합의없음이 명백한" -/
  f4 : w.decidedForParty = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.party = some .coOwner → w.backingShare = some (.frac 1 2) → DeliveryAt 20200520 w ∧ Exclusion w := by
  intro hp hb
  have hu : UnbackedExclusive w := ⟨Or.inl hp, hf.f3, ⟨_, hb, by simp [Holding.Minority, Share.Minority]⟩, hf.f4⟩
  refine ⟨?_, hf.f1, Or.inr (Or.inl hu)⟩
  show DeliveryOld w
  exact ⟨hf.f1, Or.inr (Or.inl hu)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    claimantShare := some (.frac 1 2)
    exclusive := some true
    decidedForParty := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C79Da647
