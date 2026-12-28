import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2002-09-04 선고 2000도515 (외국환관리법위반)

원문: precedent-kr `형사/대법원/대법원_2002-09-04_2000도515.md` (sha256 `1c9c41341a0fd61b…`).
문장 대장: `docs/confisc48/ledger/2000도515.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2000Do515

namespace I1

/-!
## 쟁점 2000도515-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s7] 원문: "형법 제48조 제1항 제1호, 제2항에 의한 몰수 또는 추징의 대상이 되는 것으로 보아야 할 것이다"

**미증명** (no_facts): 쟁점의 핵심은 허가 없이 가지고 나가려던 채권이 그 수출미수행위에 제공된 것인가이다. 원심은 아니라고 보았고 이 법원은 해당한다고 판단했다(s7, s8). 그 판단에서 usedDuring을 받으면 순환이다. 휴대해 출국하려 했다는 사실은 채권이 범행의 대상이라는 것이고, 이를 제공으로 보는 규칙은 없다. 추징의 나머지 요건(피고인에 대한 귀속, 가액의 특정, 유죄 인정의 수긍)을 말하는 구절도 없다. 특별법에 막히지 않는다는 점만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "형법 제48조 제1항 제1호, 제2항에 의한 몰수 또는 추징의 대상이 되는 것으로 보아야 할 것이다" -/
  f1 : w.basis = .code48
  /-- [s7] 원문: "그 소유의 토지개발채권을" -/
  f2 : w.asset = some .tangible
  /-- [s7] 원문: "그 소유의 토지개발채권" -/
  f3 : w.owner = some .defendant
  /-- [s7] 원문: "구 외국환관리법 제33조에 따라 이를 몰수하거나 그 가액을 추징할 수 없다고 할 것이나" -/
  f4 : w.special = some .unmet
  /-- [s9] 원문: "몰수 불능으로 된 위 채권" -/
  f5 : w.state = some .gone

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OwnerOk w ∧ CannotConfiscate w ∧ ¬ SpecialExcludes w := by
  refine ⟨Or.inl hf.f3, Or.inl hf.f5, ?_⟩
  simp [SpecialExcludes, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .tangible
    owner := some .defendant
    special := some .unmet
    state := some .gone }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000도515-2 — 보정용

법원의 결론: 몰수·추징이 임의적이다(법원의 재량)
[s9] 원문: "그 추징의 요건에 해당되는 물건이라도 이를 추징할 것인지의 여부는 법원의 재량에 맡겨져 있다고 할 것인데"

이 판결이 스스로 세운 법리로 증명함: 48_2_discretion
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "형법 제48조 제1항 제1호, 제2항에 의한 몰수 또는 추징의 대상이 되는 것으로 보아야 할 것이다" -/
  f1 : w.basis = .code48

theorem holding (w : World) (hf : Findings w) : Discretionary w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .code48 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.Confiscation.Cases.C2000Do515
