import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2009-11-26 선고 2008두11310 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-11-26_2008두11310.md` (sha256 `15ca61367b02bccf…`).
문장 대장: `docs/pit_onehouse/ledger/2008두11310.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2008Du11310

namespace I1

/-!
## 쟁점 2008두11310-1 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s12] 원문: "이 사건 아파트의 양도에 대하여 1세대 1주택 양도소득세 비과세 규정을 적용하였으니, 이러한 원심판결에는 1세대 1주택 양도소득세 비과세에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: rebuild_pending
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "2006. 3. 20. 이 사건 아파트를 타에 양도한 사실" -/
  f1 : w.transfer = some 20060320
  /-- [s9] 원문: "원고가 이 사건 아파트를 양도할 당시 보유하고 있던 이 사건 재건축아파트" -/
  f2 : ∃ o, o ∈ w.others ∧ o.kind = .building ∧ o.owner = .self ∧ (∀ a, o.acquired = some a → a ≤ 20060320) ∧ (∀ x, o.disposed = some x → 20060320 < x)
  /-- [s8] 원문: "주택재건축 사업시행인가나 관리처분계획인가가 되기 전인 2006. 3. 20. 이 사건 아파트를 타에 양도한 사실" -/
  f3 : ∀ o, o ∈ w.others → o.kind = .building → ∀ ap, o.approval = some ap → 20060320 < ap

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "주거용으로서의 잠재적 기능을 여전히 보유한 상태였던 것으로 보이는 이 사건 재건축아파트" -/
  a1 : ∀ o, o ∈ w.others → o.kind = .building → w.latent o

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ TwoHouseExcused w → ¬ OneHouse w := by
  intro hx
  obtain ⟨o, ho, hk, hw, hh⟩ := hf.f2
  refine not_oneHouse_of_other w ho ⟨Or.inl hw, ?_, ?_⟩ hx
  · simp only [IsHouse, hk]
    refine buildingHouse_of_old ?_ ?_ (Or.inr (Or.inr ⟨ha.a1 o ho hk, ?_⟩))
    · rintro ⟨ap, t, h1, h2, h3, _⟩
      rw [hf.f1] at h2
      cases h2
      exact absurd h3 (Nat.not_le.mpr (hf.f3 o ho hk ap h1))
    · cases h : w.lawBefore <;> simp [LawOn, h, hf.f1]
    · intro ap t h1 h2
      rw [hf.f1] at h2
      cases h2
      exact hf.f3 o ho hk ap h1
  · intro t h
    rw [hf.f1] at h
    cases h
    exact heldAt_of hh.1 hh.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 20060320
    others := [{ kind := .building }]
    latent := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ⟨{ kind := .building }, ?_, rfl, rfl, ?_, ?_⟩, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2008Du11310
