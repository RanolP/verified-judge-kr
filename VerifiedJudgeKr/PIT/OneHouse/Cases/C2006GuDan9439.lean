import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울행정법원 2008-06-27 선고 2006구단9439 (양도소득세감액경정청구거부처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2008-06-27_2006구단9439.md` (sha256 `ec9b3e9835f9560c…`).
문장 대장: `docs/pit_onehouse/ledger/2006구단9439.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2006GuDan9439

namespace I1

/-!
## 쟁점 2006구단9439-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s27] 원문: "원고의 (1) 주장은 이유 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.decreeBefore = none
  /-- [s10] 원문: "2005. 2. 4. 서울 강남구 (주소 3 생략)(이하 ‘이 사건 제3주택’이라 한다)를 소유한 소외 1(대법원판결의 소외인)과 혼인하고 합가하였다" -/
  f2 : w.marriage = some 20050204
  /-- [s11] 원문: "이 사건 제1주택은 서울중앙지방법원의 임의경매절차에서 2005. 12. 13. 매각이 이루어졌는데" -/
  f3 : ∃ t, w.transfer = some t ∧ 20051213 ≤ t
  /-- [s10] 원문: "2003. 6. 4. 용인시 수지구 (주소 2 생략)(이하 ‘이 사건 제2주택’이라 한다)의 소유권을 취득하였으며, 2005. 2. 4. 서울 강남구 (주소 3 생략)(이하 ‘이 사건 제3주택’이라 한다)를 소유한 소외 1(대법원판결의 소외인)과 혼인하고 합가하였다" -/
  f4 : w.others = [{ acquired := some 20030604 }, { owner := .spouse, how := .atMarriage }]

theorem holding (w : World) (hf : Findings w) : ¬ Alone w ∧ ¬ TwoHouseExcused w := by
  obtain ⟨t0, ht, hle⟩ := hf.f3
  suffices hs : ¬ Single w from ⟨fun h => hs (Or.inl h), fun h => hs (Or.inr h)⟩
  apply not_single_of_two w { acquired := some 20030604 } { owner := .spouse, how := .atMarriage }
  · simp [hf.f4]
  · simp [hf.f4]
  · refine ⟨Or.inl rfl, by simp [IsHouse], ?_⟩
    intro t h
    rw [ht] at h
    cases h
    simp [Holding.heldAt]
    exact Nat.le_trans (by decide) hle
  · refine ⟨Or.inr (Or.inl rfl), by simp [IsHouse], ?_⟩
    intro t h
    simp [Holding.heldAt]
  · simp

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    marriage := some 20050204
    transfer := some 20051213
    others := [{ acquired := some 20030604 }, { owner := .spouse, how := .atMarriage }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006구단9439-2 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s30] 원문: "원고의 (2) 주장도 이유 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.decreeBefore = none
  /-- [s10] 원문: "2005. 2. 4. 서울 강남구 (주소 3 생략)(이하 ‘이 사건 제3주택’이라 한다)를 소유한 소외 1(대법원판결의 소외인)과 혼인하고 합가하였다" -/
  f2 : w.marriage = some 20050204
  /-- [s11] 원문: "이 사건 제1주택은 서울중앙지방법원의 임의경매절차에서 2005. 12. 13. 매각이 이루어졌는데" -/
  f3 : ∃ t, w.transfer = some t ∧ 20051213 ≤ t
  /-- [s10] 원문: "2003. 6. 4. 용인시 수지구 (주소 2 생략)(이하 ‘이 사건 제2주택’이라 한다)의 소유권을 취득하였으며, 2005. 2. 4. 서울 강남구 (주소 3 생략)(이하 ‘이 사건 제3주택’이라 한다)를 소유한 소외 1(대법원판결의 소외인)과 혼인하고 합가하였다" -/
  f4 : w.others = [{ acquired := some 20030604 }, { owner := .spouse, how := .atMarriage }]

theorem holding (w : World) (hf : Findings w) : ¬ Alone w ∧ ¬ TwoHouseExcused w := by
  obtain ⟨t0, ht, hle⟩ := hf.f3
  suffices hs : ¬ Single w from ⟨fun h => hs (Or.inl h), fun h => hs (Or.inr h)⟩
  apply not_single_of_two w { acquired := some 20030604 } { owner := .spouse, how := .atMarriage }
  · simp [hf.f4]
  · simp [hf.f4]
  · refine ⟨Or.inl rfl, by simp [IsHouse], ?_⟩
    intro t h
    rw [ht] at h
    cases h
    simp [Holding.heldAt]
    exact Nat.le_trans (by decide) hle
  · refine ⟨Or.inr (Or.inl rfl), by simp [IsHouse], ?_⟩
    intro t h
    simp [Holding.heldAt]
  · simp

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    marriage := some 20050204
    transfer := some 20051213
    others := [{ acquired := some 20030604 }, { owner := .spouse, how := .atMarriage }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.OneHouse.Cases.C2006GuDan9439
