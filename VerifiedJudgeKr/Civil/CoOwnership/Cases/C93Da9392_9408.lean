import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1994-03-22 선고 93다9392_9408 (소유권이전등기·공동투자이익금반환)

원문: precedent-kr `민사/대법원/대법원_1994-03-22_93다9392_9408.md` (sha256 `aa3611d6c1f48181…`).
문장 대장: `docs/coown265/ledger/93다9392_9408.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C93Da9392_9408

namespace I1

/-!
## 쟁점 93다9392_9408-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s18] 원문: "공유물의 보존행위로서 이 사건 여관을 배타적으로 점유하고 있는 위 원고에 대하여 그 명도를 청구할 수 있는 것이고"

**미증명** (no_facts): 원고 2가 단독으로 쓰기로 합의했다는 주장이 배척되었을 뿐(s12) 협의가 없었다고 인정한 구절은 없다. 협의가 없었으면 전원합의체 변경 전 해석으로 인도를 구할 수 있다는 것만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "이 사건 건물에 대한 1/4의 지분에 관하여 권리를 주장할 수 있는 피고" -/
  f1 : w.claimantCoOwner = some true
  /-- [s18] 원문: "이 사건 건물에 대한 1/4의 지분에 관하여 권리를 주장할 수 있는 피고" -/
  f2 : w.claimantShare = some (.frac 1 4)
  /-- [s15] 원문: "피고와 원고들 3인의 각 지분의 비율을 확인하고 그들 공유자 사이에서는" -/
  f3 : w.party = some .coOwner
  /-- [s15] 원문: "자신의 지분 1/2 중 1/2지분(전체의 1/4지분)을 원고 2에게 이전하여" -/
  f4 : w.backingShare = some (.frac 1 4)
  /-- [s18] 원문: "이 사건 여관을 배타적으로 점유하고 있는 위 원고" -/
  f5 : w.exclusive = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.decidedForParty = some false → DeliveryAt 20200520 w := by
  intro h
  show DeliveryOld w
  exact ⟨hf.f1, Or.inr (Or.inl ⟨Or.inl hf.f3, hf.f5, ⟨_, hf.f4, by simp [Holding.Minority, Share.Minority]⟩, h⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    claimantShare := some (.frac 1 4)
    party := some .coOwner
    backingShare := some (.frac 1 4)
    exclusive := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93다9392_9408-2 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s15] 원문: "이 사건 여관의 차임에 상당하는 부당이득금의 반환을 자신의 지분의 비율의 범위 내에서만 청구할 수 있을 뿐이라고 보아야 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 여관의 차임에 상당하는 부당이득금의 반환을" -/
  f1 : w.solo = some .money

theorem holding (w : World) (hf : Findings w) : SoloOwnShareOnly w := by
  exact Or.inr hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    solo := some .money }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C93Da9392_9408
