import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2002-10-11 선고 2001두1994 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-10-11_2001두1994.md` (sha256 `107d339820a8f324…`).
문장 대장: `docs/pit_onehouse/ledger/2001두1994.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2001Du1994

namespace I2

/-!
## 쟁점 2001두1994-2 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s14] 원문: "원고가 이 사건 건물을 양도할 당시에도 원포리 주택을 소유하고 있어 구 소득세법 관계 규정 소정의 '1세대 1주택'의 요건을 갖추지 못하였다고 본 것은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제3항" -/
  f2 : w.decreeBefore = some 14467
  /-- [s10] 원문: "원고는 이 사건 건물의 양도 당시 이 사건 건물 이외에도 강원 양양군 현남면 원포리 81 위의 목조함석 주택 39.67㎡(이하 '원포리 주택'이라 한다)를 아울러 소유하고 있었던 사실이 인정되어" -/
  f3 : ∃ o, o ∈ w.others ∧ o.kind = .house ∧ o.owner = .self ∧ ∀ t, w.transfer = some t → (∀ a, o.acquired = some a → a ≤ t) ∧ (∀ x, o.disposed = some x → t < x)

theorem holding (w : World) (hf : Findings w) : ¬ TwoHouseExcused w → ¬ OneHouse w := by
  intro hx
  obtain ⟨o, ho, hk, hw, hh⟩ := hf.f3
  exact not_oneHouse_of_other w ho ⟨Or.inl hw, by simp [IsHouse, hk], fun t ht => heldAt_of (hh t ht).1 (hh t ht).2⟩ hx

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    others := [{}] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ⟨{}, ?_, rfl, rfl, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.OneHouse.Cases.C2001Du1994
