import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2001-06-01 선고 2001다21854 (근저당권말소등기의회복등기절차이행청구)

원문: precedent-kr `민사/대법원/대법원_2001-06-01_2001다21854.md` (sha256 `8046333228ef851e…`).
문장 대장: `docs/mort360/ledger/2001다21854.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2001Da21854

namespace I1

/-!
## 쟁점 2001다21854-1 — 보정용

법원의 결론: 후순위저당권자가 다른 부동산의 저당권에서 변제받을 수 있다
[s11] 원문: "소외인에게 이전된 그 1순위 근저당권에 대하여 물상대위를 할 수 있으며"

이 판결이 스스로 세운 법리로 증명함: via_surety
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "자기의 책임분담액을 초과하여 소외 회사에 대위변제를 한 이상, 그 초과하는 금액의 한도에서 변제자대위에 의하여 역시 물상보증인인 피고 소유의 이 사건 부동산에 대한 소외 회사의 1순위 근저당권" -/
  f1 : w.jointLien = some true
  /-- [s11] 원문: "자기 소유인 ○○아파트가 먼저 경매됨으로써" -/
  f2 : w.dist = some .sequential
  /-- [s11] 원문: "소외인이 주채무자인 주식회사 록키기업의 물상보증인으로서 자기 소유인 ○○아파트" -/
  f3 : w.ownerA = some .surety
  /-- [s11] 원문: "역시 물상보증인인 피고 소유의 이 사건 부동산" -/
  f4 : w.ownerB = some .surety
  /-- [s11] 원문: "역시 물상보증인인 피고 소유의 이 사건 부동산" -/
  f5 : w.sameSurety = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "자기의 책임분담액을 초과하여 소외 회사에 대위변제를 한 이상" -/
  a1 : w.overShare

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ViaSurety w := by
  exact ⟨hf.f1, hf.f2, hf.f3, Or.inr ⟨hf.f4, hf.f5, ha.a1⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointLien := some true
    dist := some .sequential
    ownerA := some .surety
    ownerB := some .surety
    sameSurety := some false
    overShare := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001다21854-2 — 보정용

법원의 결론: 근저당권의 소멸(말소)을 구할 수 없다
[s11] 원문: "이 사건 부동산에 대한 1순위 근저당권설정등기의 말소등기는 아무런 권원 없이 경료된 것으로서 무효"

**미증명** (rule_gap): 물상보증인이 변제자대위로 취득한 근저당권의 등기는 피담보채무가 소멸했어도 말소할 수 없고 말소되면 회복을 구할 수 있다는 법리가 규칙에 없다. 피담보채무 소멸도 "소멸하였다 하더라도"라는 가정으로만 적혀 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "자기의 책임분담액을 초과하여 소외 회사에 대위변제를 한 이상, 그 초과하는 금액의 한도에서 변제자대위에 의하여 역시 물상보증인인 피고 소유의 이 사건 부동산에 대한 소외 회사의 1순위 근저당권" -/
  f1 : w.jointLien = some true
  /-- [s11] 원문: "자기 소유인 ○○아파트가 먼저 경매됨으로써" -/
  f2 : w.dist = some .sequential
  /-- [s11] 원문: "소외인이 주채무자인 주식회사 록키기업의 물상보증인으로서 자기 소유인 ○○아파트" -/
  f3 : w.ownerA = some .surety
  /-- [s11] 원문: "역시 물상보증인인 피고 소유의 이 사건 부동산" -/
  f4 : w.ownerB = some .surety
  /-- [s11] 원문: "역시 물상보증인인 피고 소유의 이 사건 부동산" -/
  f5 : w.sameSurety = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "자기의 책임분담액을 초과하여 소외 회사에 대위변제를 한 이상" -/
  a1 : w.overShare

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointLien := some true
    dist := some .sequential
    ownerA := some .surety
    ownerB := some .surety
    sameSurety := some false
    overShare := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Mortgage.Cases.C2001Da21854
