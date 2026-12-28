import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1995-09-29 선고 94도2464 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1995-09-29_94도2464.md` (sha256 `b1085ed3dca705c3…`).
문장 대장: `docs/badcheck2/ledger/94도2464.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C94Do2464

namespace I1

/-!
## 쟁점 94도2464-1 — 보정용

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s14] 원문: "피고인의 부정수표단속법위반죄의 죄책은 위 보충권의 범위 내로 한정되는 것으로 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: blank_within_authority
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s14] 원문: "그 금액란이 금 238,962,015원으로 부당보충되어" -/
  f2 : w.amountBlank = some true
  /-- [s14] 원문: "보충권의 범위가 금 100,000,000원에 한정됨에도 불구하고" -/
  f3 : w.authorityMax = some 100000000
  /-- [s14] 원문: "금 238,962,015원으로 부당보충되어 지급제시되었다" -/
  f4 : w.amount = some 238962015
  /-- [s15] 원문: "부당보충된 금액 전부에 대한 부정수표단속법위반의 죄책" -/
  f5 : w.aboutExcess = some true

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  refine not_offense_of_over w hf.f1 ⟨hf.f2, ?_⟩
  simp [hf.f3, hf.f4, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    amountBlank := some true
    authorityMax := some 100000000
    amount := some 238962015
    aboutExcess := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94도2464-2 — 보정용

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s14] 원문: "피고인의 부정수표단속법위반죄의 죄책은 위 보충권의 범위 내로 한정되는 것으로 보아야 할 것이다"

**미증명** (no_facts): 판례내용에 제시기간 안의 제시와 발행 당시의 예견을 말하는 구절이 없다. 범위 안의 금액에 책임을 진다는 것은 다툰 판단이어서 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s14] 원문: "그 금액란이 금 238,962,015원으로 부당보충되어" -/
  f2 : w.amountBlank = some true
  /-- [s14] 원문: "보충권의 범위가 금 100,000,000원에 한정됨에도 불구하고" -/
  f3 : w.authorityMax = some 100000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    amountBlank := some true
    authorityMax := some 100000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.BadCheck.Cases.C94Do2464
