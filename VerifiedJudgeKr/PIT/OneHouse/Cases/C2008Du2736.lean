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

이 판결이 스스로 세운 법리로 증명함: residence_at_transfer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "구 소득세법 시행령(2005. 12. 31. 대통령령 제19254호로 개정되기 전의 것) 제154조 제1항" -/
  f1 : w.decreeBefore = some 19254
  /-- [s29] 원문: "원고는 2005. 12. 29. 이 사건 아파트를 매도한 사실" -/
  f2 : ∃ t, w.transfer = some t ∧ 20051229 ≤ t
  /-- [s29] 원문: "원고는 2005. 12. 29. 이 사건 아파트를 매도한 사실" -/
  f3 : w.subject = .house
  /-- [s22] 원문: "서울 도봉구 창동 45 삼성아파트" -/
  f4 : w.inResArea = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s35] 원문: "구 소득세법 시행령 제154조 제1항에서 정하는 거주요건이 충족된 것이라고는 할 수 없다" -/
  a1 : ¬ Res w 24
  /-- [s49] 원문: "본 사건에는 적용될 수 없다" -/
  a2 : ¬ w.transitional

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_period
  obtain ⟨t, ht, hge⟩ := hf.f2
  intro ⟨e, hr, hp⟩
  simp [RefDate, ht, hf.f3] at hr
  simp [PeriodBy, ResArea, On, Off, hf.f1, ht, hf.f4, ha.a1, ha.a2] at hp
  rcases hp with ⟨_, h, _⟩ | ⟨_, h, _⟩ | ⟨_, h, _⟩ | ⟨_, h | ⟨_, h, _⟩, _⟩ <;>
    exact absurd (Nat.lt_of_le_of_lt hge h) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 19254
    transfer := some 20051229
    inResArea := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, Res]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008두2736-2 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s37] 원문: "이 사건 처분은 적법하다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "구 소득세법 시행령(2005. 12. 31. 대통령령 제19254호로 개정되기 전의 것) 제154조 제1항" -/
  f1 : w.decreeBefore = some 19254
  /-- [s29] 원문: "원고는 2005. 12. 29. 이 사건 아파트를 매도한 사실" -/
  f2 : ∃ t, w.transfer = some t ∧ 20051229 ≤ t
  /-- [s29] 원문: "원고는 2005. 12. 29. 이 사건 아파트를 매도한 사실" -/
  f3 : w.subject = .house
  /-- [s22] 원문: "서울 도봉구 창동 45 삼성아파트" -/
  f4 : w.inResArea = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s35] 원문: "구 소득세법 시행령 제154조 제1항에서 정하는 거주요건이 충족된 것이라고는 할 수 없다" -/
  a1 : ¬ Res w 24
  /-- [s48] 원문: "위와 같은 각 부칙 조항은 개정된 각 시행령의 시행 당시 이미 동거봉양을 위하여 세대가 합쳐져 있는 경우에 적용되는 것이므로, 그 시행 이후인 2005. 12. 2. 비로소" -/
  a2 : ¬ w.transitional

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_period
  obtain ⟨t, ht, hge⟩ := hf.f2
  intro ⟨e, hr, hp⟩
  simp [RefDate, ht, hf.f3] at hr
  simp [PeriodBy, ResArea, On, Off, hf.f1, ht, hf.f4, ha.a1, ha.a2] at hp
  rcases hp with ⟨_, h, _⟩ | ⟨_, h, _⟩ | ⟨_, h, _⟩ | ⟨_, h | ⟨_, h, _⟩, _⟩ <;>
    exact absurd (Nat.lt_of_le_of_lt hge h) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 19254
    transfer := some 20051229
    inResArea := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, Res]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2008두2736-3 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s56] 원문: "원고가 이 사건 아파트에 관하여 거주요건을 갖추지 못한 이상 위 사유를 이유로 하는 비과세주장은 더 나아가 살펴볼 필요 없이 이유 없다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "구 소득세법 시행령(2005. 12. 31. 대통령령 제19254호로 개정되기 전의 것) 제154조 제1항" -/
  f1 : w.decreeBefore = some 19254
  /-- [s29] 원문: "원고는 2005. 12. 29. 이 사건 아파트를 매도한 사실" -/
  f2 : ∃ t, w.transfer = some t ∧ 20051229 ≤ t
  /-- [s29] 원문: "원고는 2005. 12. 29. 이 사건 아파트를 매도한 사실" -/
  f3 : w.subject = .house
  /-- [s22] 원문: "서울 도봉구 창동 45 삼성아파트" -/
  f4 : w.inResArea = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s35] 원문: "구 소득세법 시행령 제154조 제1항에서 정하는 거주요건이 충족된 것이라고는 할 수 없다" -/
  a1 : ¬ Res w 24
  /-- [s49] 원문: "본 사건에는 적용될 수 없다" -/
  a2 : ¬ w.transitional

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_period
  obtain ⟨t, ht, hge⟩ := hf.f2
  intro ⟨e, hr, hp⟩
  simp [RefDate, ht, hf.f3] at hr
  simp [PeriodBy, ResArea, On, Off, hf.f1, ht, hf.f4, ha.a1, ha.a2] at hp
  rcases hp with ⟨_, h, _⟩ | ⟨_, h, _⟩ | ⟨_, h, _⟩ | ⟨_, h | ⟨_, h, _⟩, _⟩ <;>
    exact absurd (Nat.lt_of_le_of_lt hge h) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 19254
    transfer := some 20051229
    inResArea := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, Res]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.OneHouse.Cases.C2008Du2736
