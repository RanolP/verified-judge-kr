import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2009-10-29 선고 2008두2736 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-10-29_2008두2736.md` (sha256 `0bb2c28d342a0b6d…`).
문장 대장: `docs/pit_onehouse/ledger/2008두2736.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2008Du2736

namespace I1

/-!
## 쟁점 2008두2736-1 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s12] 원문: "원심의 위와 같은 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: kin_residence, residence_at_transfer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "구 소득세법 시행령(2005. 12. 31. 대통령령 제19254호로 개정되기 전의 것) 제154조 제1항" -/
  f1 : w.decreeBefore = some 19254
  /-- [s29] 원문: "원고는 2005. 12. 29. 이 사건 아파트를 매도한 사실" -/
  f2 : ∃ t, w.transfer = some t ∧ 20051229 ≤ t
  /-- [s29] 원문: "원고는 2005. 12. 29. 이 사건 아파트를 매도한 사실" -/
  f3 : w.subject = .house
  /-- [s22] 원문: "서울 도봉구 창동 45 삼성아파트" -/
  f4 : w.inResArea = true
  /-- [s23] 원문: "를 취득하고도 그곳에서 거주하지 않았고" -/
  f5 : w.ownRes = some 0
  /-- [s22] 원문: "원고와는 따로 거주해 온 사실" -/
  f6 : w.kinApart = true

theorem holding (w : World) (hf : Findings w) : w.rebuilt = false → ¬ OneHouse w.housed := by
  intro hb
  obtain ⟨t, ht, hge⟩ := hf.f2
  have h1 : w.housed.decreeBefore = some 19254 := hf.f1
  have h2 : w.housed.transfer = some t := ht
  have h3 : w.housed.subject = .house := hf.f3
  have h4 : w.housed.inResArea = true := hf.f4
  have h5 : w.housed.resMonths = some 0 := by simp [World.housed, hf.f5, hf.f6]
  have h6 : w.housed.rebuilt = false := hb
  generalize w.housed = v at *
  apply not_oneHouse_of_not_period
  intro ⟨e, hr, hp⟩
  simp [RefDate, h2, h3] at hr
  simp [PeriodBy, ResArea, Res, On, Off, h1, h2, h4, h5, h6] at hp
  rcases hp with ⟨_, h, _⟩ | ⟨_, h, _⟩ | ⟨_, h, _⟩ | ⟨_, h | ⟨_, h, _⟩, _⟩ <;>
    exact absurd (Nat.lt_of_le_of_lt hge h) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 19254
    transfer := some 20051229
    inResArea := true
    ownRes := some 0
    kinRes := some 148
    kinApart := true }

theorem consistent : Findings model := by
  refine ⟨?_, ⟨20051229, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008두2736-2 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s37] 원문: "이 사건 처분은 적법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: kin_residence, residence_at_transfer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "구 소득세법 시행령(2005. 12. 31. 대통령령 제19254호로 개정되기 전의 것) 제154조 제1항" -/
  f1 : w.decreeBefore = some 19254
  /-- [s29] 원문: "원고는 2005. 12. 29. 이 사건 아파트를 매도한 사실" -/
  f2 : ∃ t, w.transfer = some t ∧ 20051229 ≤ t
  /-- [s29] 원문: "원고는 2005. 12. 29. 이 사건 아파트를 매도한 사실" -/
  f3 : w.subject = .house
  /-- [s22] 원문: "서울 도봉구 창동 45 삼성아파트" -/
  f4 : w.inResArea = true
  /-- [s23] 원문: "를 취득하고도 그곳에서 거주하지 않았고" -/
  f5 : w.ownRes = some 0
  /-- [s22] 원문: "원고와는 따로 거주해 온 사실" -/
  f6 : w.kinApart = true

theorem holding (w : World) (hf : Findings w) : w.rebuilt = false → ¬ OneHouse w.housed := by
  intro hb
  obtain ⟨t, ht, hge⟩ := hf.f2
  have h1 : w.housed.decreeBefore = some 19254 := hf.f1
  have h2 : w.housed.transfer = some t := ht
  have h3 : w.housed.subject = .house := hf.f3
  have h4 : w.housed.inResArea = true := hf.f4
  have h5 : w.housed.resMonths = some 0 := by simp [World.housed, hf.f5, hf.f6]
  have h6 : w.housed.rebuilt = false := hb
  generalize w.housed = v at *
  apply not_oneHouse_of_not_period
  intro ⟨e, hr, hp⟩
  simp [RefDate, h2, h3] at hr
  simp [PeriodBy, ResArea, Res, On, Off, h1, h2, h4, h5, h6] at hp
  rcases hp with ⟨_, h, _⟩ | ⟨_, h, _⟩ | ⟨_, h, _⟩ | ⟨_, h | ⟨_, h, _⟩, _⟩ <;>
    exact absurd (Nat.lt_of_le_of_lt hge h) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 19254
    transfer := some 20051229
    inResArea := true
    ownRes := some 0
    kinRes := some 148
    kinApart := true }

theorem consistent : Findings model := by
  refine ⟨?_, ⟨20051229, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2008두2736-3 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s56] 원문: "원고가 이 사건 아파트에 관하여 거주요건을 갖추지 못한 이상 위 사유를 이유로 하는 비과세주장은 더 나아가 살펴볼 필요 없이 이유 없다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: kin_residence, residence_at_transfer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "구 소득세법 시행령(2005. 12. 31. 대통령령 제19254호로 개정되기 전의 것) 제154조 제1항" -/
  f1 : w.decreeBefore = some 19254
  /-- [s29] 원문: "원고는 2005. 12. 29. 이 사건 아파트를 매도한 사실" -/
  f2 : ∃ t, w.transfer = some t ∧ 20051229 ≤ t
  /-- [s29] 원문: "원고는 2005. 12. 29. 이 사건 아파트를 매도한 사실" -/
  f3 : w.subject = .house
  /-- [s22] 원문: "서울 도봉구 창동 45 삼성아파트" -/
  f4 : w.inResArea = true
  /-- [s23] 원문: "를 취득하고도 그곳에서 거주하지 않았고" -/
  f5 : w.ownRes = some 0
  /-- [s22] 원문: "원고와는 따로 거주해 온 사실" -/
  f6 : w.kinApart = true

theorem holding (w : World) (hf : Findings w) : w.rebuilt = false → ¬ OneHouse w.housed := by
  intro hb
  obtain ⟨t, ht, hge⟩ := hf.f2
  have h1 : w.housed.decreeBefore = some 19254 := hf.f1
  have h2 : w.housed.transfer = some t := ht
  have h3 : w.housed.subject = .house := hf.f3
  have h4 : w.housed.inResArea = true := hf.f4
  have h5 : w.housed.resMonths = some 0 := by simp [World.housed, hf.f5, hf.f6]
  have h6 : w.housed.rebuilt = false := hb
  generalize w.housed = v at *
  apply not_oneHouse_of_not_period
  intro ⟨e, hr, hp⟩
  simp [RefDate, h2, h3] at hr
  simp [PeriodBy, ResArea, Res, On, Off, h1, h2, h4, h5, h6] at hp
  rcases hp with ⟨_, h, _⟩ | ⟨_, h, _⟩ | ⟨_, h, _⟩ | ⟨_, h | ⟨_, h, _⟩, _⟩ <;>
    exact absurd (Nat.lt_of_le_of_lt hge h) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 19254
    transfer := some 20051229
    inResArea := true
    ownRes := some 0
    kinRes := some 148
    kinApart := true }

theorem consistent : Findings model := by
  refine ⟨?_, ⟨20051229, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.OneHouse.Cases.C2008Du2736
