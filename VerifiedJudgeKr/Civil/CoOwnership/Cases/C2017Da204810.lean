import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2020-09-07 선고 2017다204810 (점포인도등)

원문: precedent-kr `민사/대법원/대법원_2020-09-07_2017다204810.md` (sha256 `d6c00ab69f6e13c1…`).
문장 대장: `docs/coown265/ledger/2017다204810.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2017Da204810

namespace I1

/-!
## 쟁점 2017다204810-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s26] 원문: "이 사건 계쟁 부분의 인도는 구할 수 없다"

**미증명** (no_facts): 원고승계참가인의 지분이 과반수에 미치지 못한다는 구절이 없다. s14와 s25는 10개 구분점포와 그 가운데 4층 두 호실의 취득만 말하고 면적이나 지분을 적지 않았다. 소수지분권자라는 말은 법리 문장(s21)에만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "구분소유권의 비율에 따른 공유지분권을 취득한 원고승계참가인" -/
  f1 : w.claimantCoOwner = some true
  /-- [s25] 원문: "공유지분권자로부터 점유할 권리를 이전받은 피고" -/
  f2 : w.party = some .licensee
  /-- [s16] 원문: "피고는 그중 7개 점포(전유부분 면적 합계 31.8411㎡)의 구분소유자들로부터만 이 사건 계쟁 부분의 점유·사용에 관한 동의를 받았다" -/
  f3 : w.backingShare = some .notOverHalf
  /-- [s25] 원문: "이 사건 계쟁 부분을 단독으로 점유·사용하고 있고" -/
  f4 : w.exclusive = some true
  /-- [s16] 원문: "피고는 그중 7개 점포(전유부분 면적 합계 31.8411㎡)의 구분소유자들로부터만 이 사건 계쟁 부분의 점유·사용에 관한 동의를 받았다" -/
  f5 : w.decidedForParty = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.decidedForClaimant ≠ some true → DeliveryAt 20200521 w → ClaimantMajority w := by
  intro hd h
  have h2 : DeliveryNew w := h
  rcases h2 with ⟨-, h3 | h3 | h3⟩
  · simp [hf.f2] at h3
  · exact h3.2.1
  · exact absurd h3.2.2 hd

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    party := some .licensee
    backingShare := some .notOverHalf
    exclusive := some true
    decidedForParty := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017다204810-2 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s25] 원문: "공유물의 보존행위로서 피고에게 이 사건 계쟁 부분에 대한 방해 상태를 제거하거나 공동 점유를 방해하는 행위의 금지 등을 청구할 수 있다"

이 판결이 스스로 세운 법리로 증명함: minority_licensee_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "구분소유권의 비율에 따른 공유지분권을 취득한 원고승계참가인" -/
  f1 : w.claimantCoOwner = some true
  /-- [s25] 원문: "공유지분권자로부터 점유할 권리를 이전받은 피고" -/
  f2 : w.party = some .licensee
  /-- [s16] 원문: "피고는 그중 7개 점포(전유부분 면적 합계 31.8411㎡)의 구분소유자들로부터만 이 사건 계쟁 부분의 점유·사용에 관한 동의를 받았다" -/
  f3 : w.backingShare = some .notOverHalf
  /-- [s25] 원문: "이 사건 계쟁 부분을 단독으로 점유·사용하고 있고" -/
  f4 : w.exclusive = some true
  /-- [s16] 원문: "피고는 그중 7개 점포(전유부분 면적 합계 31.8411㎡)의 구분소유자들로부터만 이 사건 계쟁 부분의 점유·사용에 관한 동의를 받았다" -/
  f5 : w.decidedForParty = some false

theorem holding (w : World) (hf : Findings w) : Exclusion w := by
  exact ⟨hf.f1, Or.inr (Or.inl ⟨Or.inr hf.f2, hf.f4, ⟨_, hf.f3, trivial⟩, hf.f5⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    party := some .licensee
    backingShare := some .notOverHalf
    exclusive := some true
    decidedForParty := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C2017Da204810
