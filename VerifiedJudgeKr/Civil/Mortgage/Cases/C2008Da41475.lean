import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2010-04-15 선고 2008다41475 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2010-04-15_2008다41475.md` (sha256 `e3599a68eaae2c9e…`).
문장 대장: `docs/mort360/ledger/2008다41475.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2008Da41475

namespace I1

/-!
## 쟁점 2008다41475-1 — 보정용

법원의 결론: 채무자 소유 부동산의 대가에서 먼저 배당한다
[s10] 원문: "채무자 소유인 이 사건 제1부동산의 경매대가에서 공동근저당권자인 소외 2에게 우선적으로 배당을 하고, 부족분이 있는 경우에 한하여 물상보증인 소유인 이 사건 제2부동산의 경매대가에서 추가로 배당을 하였어야"

이 판결이 스스로 세운 법리로 증명함: mixed_owner
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외 2 명의의 공동근저당권이 설정되어 있었고" -/
  f1 : w.jointLien = some true
  /-- [s11] 원문: "경매법원이 이 사건 각 부동산의 경매대가에 비례하여 안분한 금액을 공동근저당권자인 소외 2에게 배당한 후" -/
  f2 : w.dist = some .simultaneous
  /-- [s9] 원문: "채무자 소외 1 소유의" -/
  f3 : w.ownerA = some .debtor
  /-- [s9] 원문: "물상보증인인 원고 소유의" -/
  f4 : w.ownerB = some .surety

theorem holding (w : World) (hf : Findings w) : DebtorFirst w ∧ ¬ ProRata w := by
  exact ⟨⟨hf.f1, hf.f2, hf.f3, hf.f4⟩, not_proRata_of_mixed (Or.inl ⟨hf.f3, hf.f4⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointLien := some true
    dist := some .simultaneous
    ownerA := some .debtor
    ownerB := some .surety }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2008Da41475
