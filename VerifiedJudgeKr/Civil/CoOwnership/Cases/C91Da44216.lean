import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1992-12-08 선고 91다44216 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_1992-12-08_91다44216.md` (sha256 `64210411153a33dc…`).
문장 대장: `docs/coown265/ledger/91다44216.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C91Da44216

namespace I1

/-!
## 쟁점 91다44216-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s8] 원문: "이 사건 대지의 공유자임을 전제로 공유물분할을 구하는 원고의 주청구를 배척하였는바, 원심이 취사한 증거관계를 기록과 대조하여 검토하면 원심의 위와 같은 인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: specific_ownership
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 대지 63.8평에 관하여" -/
  f1 : w.isLand = some true
  /-- [s8] 원문: "위 소외인과 피고가 이를 일정비율로 구분하여 서로 배타적으로사용하기로 합의하고" -/
  f2 : w.dividedByAgreement = some true
  /-- [s8] 원문: "이에 따라 구분된 각자의 특정 부분상에 각자의 주택을건축하여 사용하였으나" -/
  f3 : w.dividedUse = some true
  /-- [s8] 원문: "그 등기를 경료함에 있어서는 단순히 공유지분등기를 한 사실을 인정하고" -/
  f4 : w.shareRegOnly = some true
  /-- [s8] 원문: "위 소외인으로부터 그 주택 및 대지부분을 구분된 현상 그대로 전전매수한 원고" -/
  f5 : w.heldSpecificPart = some true

theorem holding (w : World) (hf : Findings w) : SpecificBarsPartition w := by
  exact ⟨⟨hf.f1, hf.f2, hf.f3, hf.f4⟩, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    isLand := some true
    dividedByAgreement := some true
    dividedUse := some true
    shareRegOnly := some true
    heldSpecificPart := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91다44216-2 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s11] 원문: "원고의 예비적 청구를 배척한 결론에 있어서는 정당하다"

이 판결이 스스로 세운 법리로 증명함: specific_ownership
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 대지 63.8평에 관하여" -/
  f1 : w.isLand = some true
  /-- [s8] 원문: "위 소외인과 피고가 이를 일정비율로 구분하여 서로 배타적으로사용하기로 합의하고" -/
  f2 : w.dividedByAgreement = some true
  /-- [s8] 원문: "이에 따라 구분된 각자의 특정 부분상에 각자의 주택을건축하여 사용하였으나" -/
  f3 : w.dividedUse = some true
  /-- [s8] 원문: "그 등기를 경료함에 있어서는 단순히 공유지분등기를 한 사실을 인정하고" -/
  f4 : w.shareRegOnly = some true
  /-- [s8] 원문: "위 소외인으로부터 그 주택 및 대지부분을 구분된 현상 그대로 전전매수한 원고" -/
  f5 : w.heldSpecificPart = some true
  /-- [s11] 원문: "그와 같이 사실상 구분된 상태 그대로 각자의 특정부분을 사용하기로 합의한 사실을 엿볼 수 있으니" -/
  f6 : w.boundaryAsUsed = some true
  /-- [s11] 원문: ""가"부분 6m²의 인도와 동 지상에 건립되어 있는 건물부분의 철거를 구한다는 원고의 예비적 청구" -/
  f7 : w.disputedUsedBy = some .opponent

theorem holding (w : World) (hf : Findings w) : OpponentPartKept w := by
  exact ⟨⟨hf.f1, hf.f2, hf.f3, hf.f4⟩, hf.f5, hf.f6, hf.f7⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    isLand := some true
    dividedByAgreement := some true
    dividedUse := some true
    shareRegOnly := some true
    heldSpecificPart := some true
    boundaryAsUsed := some true
    disputedUsedBy := some .opponent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C91Da44216
