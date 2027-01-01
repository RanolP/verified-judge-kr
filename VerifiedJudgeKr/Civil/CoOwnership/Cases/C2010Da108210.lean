import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2012-05-24 선고 2010다108210 (지료)

원문: precedent-kr `민사/대법원/대법원_2012-05-24_2010다108210.md` (sha256 `455a4713bc770f4d…`).
문장 대장: `docs/coown265/ledger/2010다108210.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2010Da108210

namespace I1

/-!
## 쟁점 2010다108210-1 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s9] 원문: "피고들을 상대로 그로 인한 부당이득반환청구를 할 수 있다고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: unit_land_gain
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1,514분의 331.47지분을 경매절차에서 취득하였음에도" -/
  f1 : w.claimantCoOwner = some true
  /-- [s8] 원문: "피고들은 2007. 4. 13. 이전에 각기 그 구분소유 건물과 함께 이 사건 토지에 대한 공유지분을 취득한 사실" -/
  f2 : w.party = some .coOwner
  /-- [s9] 원문: "이 사건 토지를 배타적으로 점유·사용하고 있는 피고들" -/
  f3 : w.exclusive = some true
  /-- [s9] 원문: "그 대지에 관한 사용·수익을 전혀 하지 못하고 있는 원고들" -/
  f4 : w.claimantUsesNone = some true
  /-- [s8] 원문: "피고들은 2007. 4. 13. 이전에 각기 그 구분소유 건물과 함께 이 사건 토지에 대한 공유지분을 취득한 사실" -/
  f5 : w.unitLand = some true

theorem holding (w : World) (hf : Findings w) : w.claimantConsented ≠ some true → UnitLandGainAt 20220824 w := by
  intro h
  exact ⟨by decide, hf.f5, hf.f1, hf.f2, hf.f3, hf.f4, h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    party := some .coOwner
    exclusive := some true
    claimantUsesNone := some true
    unitLand := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다108210-2 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s14] 원문: "원고들에게 당연히 승계된다고 보기는 어려울 뿐 아니라"

**미증명** (other): 순환: 약정이 지분권의 본질적 부분을 침해하는지와 원고들이 알고 취득했는지가 원심과 대법원의 판단이 갈린 바로 그 점이다. 이것을 w.pactGutsShare와 w.successorKnew = some false로 받으면 결론을 전제로 넣는 것이 된다. 또 약정은 있었다고 해석될 수 있다고 하더라도라고 가정했을 뿐이고, 알고 취득했다고 볼 수 없다는 말은 몰랐다는 인정이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "위 소외인의 공유지분을 원고들 및 원심 공동원고가 매수하여 2007. 4. 13. 그 매각대금을 모두 지급함으로써 그 소유권을 취득한 사실" -/
  f1 : w.pactSuccessor = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pactSuccessor := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C2010Da108210
