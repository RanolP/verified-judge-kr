import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1998-09-22 선고 98두7602 (대부계약거부등처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1998-09-22_98두7602.md` (sha256 `d662c8e75a3d4ab0…`).
문장 대장: `docs/stateprop72/ledger/98두7602.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C98Du7602

namespace I1

/-!
## 쟁점 98두7602-1 — 검증용(사후 검증)

법원의 결론: 사법상 행위여서 행정처분이 아니다
[s7] 원문: "항고소송의 대상이 되는 행정처분이 아니므로 행정소송으로 그 취소를 구할 수 없다"

이 판결이 스스로 세운 법리로 증명함: lease_is_private
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "국유 잡종재산을 대부하여 달라는 원고들의 신청을 피고가 거부한 것" -/
  f1 : w.act = some .leaseDecision

theorem holding (w : World) (hf : Findings w) : PrivateAct w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .leaseDecision }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98두7602-2 — 검증용(사후 검증)

법원의 결론: 재량이 없는 기속행위다
[s11] 원문: "변상금을 징수할 것인가는 처분청의 재량을 허용하지 않는 기속행위이고"

이 판결이 스스로 세운 법리로 증명함: levy_mandatory
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "국유재산법(1994. 1. 5. 법률 제4968호로 개정된 것) 제51조 제1항" -/
  f1 : w.regime = .state
  /-- [s10] 원문: "원고들에 대한 변상금 징수" -/
  f2 : w.act = some .levySurcharge
  /-- [s7] 원문: "국유 잡종재산을 대부하여 달라는 원고들의 신청을 피고가 거부한 것" -/
  f3 : w.property = some .stateOwned
  /-- [s10] 원문: "원고들이 이를 계속 점유하여 왔다면" -/
  f4 : w.use = some .direct
  /-- [s10] 원문: "피고가 이 사건 토지를 다시 대부하여 달라는 원고들의 신청을 거부하고 그 반환을 요구하였음에도 원고들이 이를 계속 점유하여 왔다면" -/
  f5 : w.permit = some .expired
  /-- [s10] 원문: "제51조 제1항은 대부 또는 사용·수익허가기간이 만료된 후 다시 대부 또는 사용·수익허가 등을 받지 아니하고 국유재산을 계속 점유하거나 사용·수익한 자에 대하여도 변상금을 징수하게 하고 있으므로" -/
  f6 : w.expiryClause = some true

theorem holding (w : World) (hf : Findings w) : Mandatory w := by
  refine ⟨Or.inl hf.f1, hf.f2, ?_, ?_, ?_⟩
  · simp [Covered, hf.f1, hf.f3]
  · simp [Occupies, hf.f4]
  · simp [Unpermitted, hf.f5, ExpiryCovered, hf.f6]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .levySurcharge
    property := some .stateOwned
    use := some .direct
    permit := some .expired
    expiryClause := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Property.StateUse.Cases.C98Du7602
