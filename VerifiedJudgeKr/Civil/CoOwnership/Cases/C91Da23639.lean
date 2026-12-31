import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1991-09-24 선고 91다23639 (전세보증금)

원문: precedent-kr `민사/대법원/대법원_1991-09-24_91다23639.md` (sha256 `0f258668fff98dc8…`).
문장 대장: `docs/coown265/ledger/91다23639.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C91Da23639

namespace I1

/-!
## 쟁점 91다23639-1 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s13] 원문: "자신의 공유지분에 해당하는 보증금액의 지급을 피고에게 구할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: deposit_not_gain
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 6/7 지분을, 피고가 1/7 지분을 각 소유하고 있는" -/
  f1 : w.claimantCoOwner = some true
  /-- [s8] 원문: "원고가 6/7 지분을" -/
  f2 : w.claimantShare = some (.frac 6 7)
  /-- [s8] 원문: "피고가 1/7 지분을 각 소유하고 있는" -/
  f3 : w.party = some .coOwner
  /-- [s8] 원문: "피고가 1/7 지분을" -/
  f4 : w.backingShare = some (.frac 1 7)
  /-- [s8] 원문: "지하실 부분을 소외 2에게 보증금 800만원에 각 임대하여 보증금을 각 수령한 사실" -/
  f5 : w.leasedByParty = some true
  /-- [s8] 원문: "피고가 원고의 동의없이" -/
  f6 : w.leaseConsented = some false
  /-- [s10] 원문: "위 임대차보증금 중 원고의 지분비율에 상응하는 부분인 금 2,400만원(2,800 X 6/7)을 부당이득반환 또는 불법행위로 인한 손해배상으로서 지급할 의무가 있다는 점" -/
  f7 : w.moneySought = some .depositShare

theorem holding (w : World) (hf : Findings w) : DepositBarred w := by
  exact ⟨hf.f1, hf.f3, hf.f5, hf.f6, hf.f7⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    claimantShare := some (.frac 6 7)
    party := some .coOwner
    backingShare := some (.frac 1 7)
    leasedByParty := some true
    leaseConsented := some false
    moneySought := some .depositShare }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91다23639-2 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s16] 원문: "그 행위의 전제로서 피고가 수령한 위 임대차보증금 중 원고의 지분비율 상당액의 지급을 구할 수는 없다고 하여 이를 배척하고 있는 바, 원심의 그와 같은 판단은 정당하고"

**미증명** (rule_gap): 공유물의 보존행위는 침해하는 제3자에게 배제를 구하는 행위이고 그 전제라는 이유로 다른 공유자에게 돈을 청구할 수 없다는 판단이다. 규칙에는 보존행위의 뜻에서 금전청구를 물리치는 법리가 없다. SoloOwnShareOnly는 금전채권이 자기 지분에 그친다는 말이어서, 자기 지분 비율만 구한 이 청구를 물리친 이유와 다르다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 6/7 지분을, 피고가 1/7 지분을 각 소유하고 있는" -/
  f1 : w.claimantCoOwner = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C91Da23639
