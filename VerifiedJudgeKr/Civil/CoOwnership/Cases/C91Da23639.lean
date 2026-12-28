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

**미증명** (rule_gap): 쟁점은 부당이득·불법행위의 성립이 아니라 반환 범위다. 법원은 차임 상당액은 구할 수 있어도 보증금 자체의 지분 비율 상당액은 구할 수 없다고 했다. UnjustGain은 차임 상당 이득의 반환 요건만 담고, 반환의 대상이 보증금인지 차임인지는 규칙과 어휘에 없다. ¬ UnjustGain은 법원이 차임 상당액에 관하여 인정한 바와 반대되는 말이어서 목표로 쓸 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 6/7 지분을, 피고가 1/7 지분을 각 소유하고 있는" -/
  f1 : w.claimantCoOwner = some true
  /-- [s8] 원문: "원고가 6/7 지분을" -/
  f2 : w.claimantShare = some (.frac 6 7)
  /-- [s8] 원문: "피고가 1/7 지분을 각 소유하고 있는" -/
  f3 : w.party = some .coOwner
  /-- [s8] 원문: "피고가 1/7 지분을" -/
  f4 : w.backingShare = some (.frac 1 7)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    claimantShare := some (.frac 6 7)
    party := some .coOwner
    backingShare := some (.frac 1 7) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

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
