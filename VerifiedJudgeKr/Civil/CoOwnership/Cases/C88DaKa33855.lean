import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1991-09-24 선고 88다카33855 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_1991-09-24_88다카33855.md` (sha256 `f3a5c089240f8a96…`).
문장 대장: `docs/coown265/ledger/88다카33855.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C88DaKa33855

namespace I1

/-!
## 쟁점 88다카33855-1 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s17] 원문: "원고의 지분에 상응하는 금액에 대하여는 부당이득이 성립된다고 한 결론은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고는 이 사건 토지에 대하여 1,026/7,228 지분을 가지는 공유지분권자" -/
  f1 : w.claimantCoOwner = some true
  /-- [s16] 원문: "피고 대한민국은 사용 수익의 면적이 지분에는 못미치나" -/
  f2 : w.party = some .coOwner
  /-- [s16] 원문: "8,000여평을 점유하고 있다" -/
  f3 : w.exclusive = some true
  /-- [s16] 원문: "사용 수익을 하고 있는 바는 전혀 없고" -/
  f4 : w.claimantUsesNone = some true
  /-- [s11] 원문: "원고와 피고 대한민국 사이에 각 종전의 사용상태를 그대로 유지 사용 수익하기로 하였다고 할 사유를 찾아볼 수 없는데" -/
  f5 : w.useAgreementShown = some false

theorem holding (w : World) (hf : Findings w) : UnjustGain w := by
  exact ⟨hf.f1, hf.f3, Or.inr hf.f5, Or.inl ⟨hf.f2, hf.f4⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    party := some .coOwner
    exclusive := some true
    claimantUsesNone := some true
    useAgreementShown := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 88다카33855-2 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s11] 원문: "공유자의 한사람이 그 환지의 특정부분을 배타적으로 사용 수익할 수 있는 정당한 이유가 될 수는 없다 할 것"

**미증명** (rule_gap): 제자리환지로 종전 위치와 지형이 유지되어도 특정 부분을 배타적으로 쓸 권원이 되지 않는다는 법리와, 상호 명의신탁관계를 부정하는 목표가 규칙에 없다. UnbackedExclusive로도 증명할 수 없다: 피고 대한민국의 지분이 얼마인지 적지 않았고, 종전 사용상태를 유지하기로 했다고 할 사유를 찾아볼 수 없다는 말은 증거가 없다는 것이지 협의나 과반수 결정이 없었다는 인정이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고 대한민국은 사용 수익의 면적이 지분에는 못미치나" -/
  f1 : w.party = some .coOwner
  /-- [s16] 원문: "8,000여평을 점유하고 있다" -/
  f2 : w.exclusive = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    party := some .coOwner
    exclusive := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C88DaKa33855
