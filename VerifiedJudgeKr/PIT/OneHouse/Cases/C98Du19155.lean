import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1999-11-12 선고 98두19155 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-11-12_98두19155.md` (sha256 `f523c6eb62b8421f…`).
문장 대장: `docs/pit_onehouse/ledger/98두19155.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C98Du19155

namespace I1

/-!
## 쟁점 98두19155-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s8] 원문: "이 사건 건물(주택)은 이 사건 ○○동 주택의 양도 당시 여전히 원고의 소유였다고 볼 수밖에 없다"

이 판결이 스스로 세운 법리로 증명함: gift_at_registration, transfer_timing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제1항" -/
  f2 : w.decreeBefore = some 14467
  /-- [s7] 원문: "원고가 1993. 11. 5. 타에 양도한 그 판시의 이 사건 ○○동 주택" -/
  f3 : w.transfer = some 19931105
  /-- [s7] 원문: "원고가 1972.경에 건축하여 미등기상태로 소유하여 오던 이 사건 건물(주택)" -/
  f4 : ∃ a g r, 19720101 ≤ a ∧ a ≤ 19721231 ∧ w.others = [{ how := .built, acquired := some a, givenAway := g, giftReg := r }]
  /-- [s8] 원문: "이를 소외인에게 증여하기로 하였다고 하더라도 그에 따른 등기를 경료하지 아니한 이상" -/
  f5 : ∀ o, o ∈ w.others → o.givenAway = true ∧ o.giftReg = none

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w.othersDated := by
  obtain ⟨a, g, r, h1, h2, ho⟩ := hf.f4
  obtain ⟨hg, hr⟩ := hf.f5 _ (by rw [ho]; exact List.mem_singleton.mpr rfl)
  simp only at hg hr
  subst hg
  subst hr
  have e : w.othersDated = { w with others := [{ how := .built, acquired := some a, givenAway := true }] } := by
    simp [World.othersDated, ho]
  have hT := not_temp_of_not_moved (w := { w with others := [{ how := .built, acquired := some a, givenAway := true }] })
    (o := { how := .built, acquired := some a, givenAway := true }) (a := a) rfl hf.f3 (by decide) (by decide) (by simp)
  rw [e]
  apply not_oneHouse_of_not_single
  refine not_single_of_only _ _ ⟨List.mem_singleton.mpr rfl, ⟨Or.inl rfl, by simp [IsHouse], ?_⟩, fun o' h _ => List.mem_singleton.mp h⟩ ?_
  · intro t ht
    rw [show _ = _ from hf.f3] at ht
    cases ht
    exact ⟨Nat.le_trans h2 (by decide), trivial⟩
  · rintro (h | h | ⟨_, h | h⟩)
    · exact hT h
    · simp [SpecialOk] at h
    · simp [MarriageOk] at h
    · simp [MergeOk] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    transfer := some 19931105
    others := [{ how := .built, acquired := some 19720101, givenAway := true }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ⟨19720101, true, none, ?_, ?_, ?_⟩, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C98Du19155
