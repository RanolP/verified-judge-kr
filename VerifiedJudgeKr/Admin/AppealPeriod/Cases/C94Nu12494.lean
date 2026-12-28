import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1995-08-25 선고 94누12494 (건축허가취소)

원문: precedent-kr `일반행정/대법원/대법원_1995-08-25_94누12494.md` (sha256 `f3d0ff42042484ff…`).
문장 대장: `docs/admappeal27/ledger/94누12494.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C94Nu12494

namespace I1

/-!
## 쟁점 94누12494-1 — 보정용

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s17] 원문: "위 행정심판은 행정심판법 제18조에 의한 심판청구기간을 지나서 제기된 것임이 역수상 명백하므로 위 행정심판청구는 부적법하고"

이 판결이 스스로 세운 법리로 증명함: third_party_start
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고들은 이 사건 처분이 있은 사실을 그 직후인 1992.6.경 알았다" -/
  f1 : ∃ d, w.known = some (.actual d) ∧ 19920601 ≤ d ∧ d ≤ 19920731
  /-- [s17] 원문: "원고들이 위 처분에 대하여 행정심판을 제기한 것은 1993.9.경이므로" -/
  f2 : ∃ f, w.filed = some f ∧ 19930801 ≤ f ∧ f ≤ 19931031
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.special = none

theorem holding (w : World) (hf : Findings w) : PastPeriod w := by
  obtain ⟨d, hd, hd1, hd2⟩ := hf.f1
  obtain ⟨f, hff, hf1, hf2⟩ := hf.f2
  refine ⟨f, Or.inl hff, Or.inl ⟨d, 60, Or.inl (by simp [hd]), baseDays_60 w hf.f3 (Nat.le_trans (by decide) hf1) (Nat.lt_of_le_of_lt hf2 (by decide)), not_within_of w ?_⟩⟩
  have key : ∀ x y : Nat, 19920601 ≤ x → x ≤ 19920731 → 19930801 ≤ y → y ≤ 19931031 →
      dayNum x + 60 + 10 < dayNum y := by
    intro x y h1 h2 h3 h4
    have a1 : x / 10000 = 1992 := by omega
    have b1 : y / 10000 = 1993 := by omega
    have a2 : x / 100 = 199206 ∨ x / 100 = 199207 := by omega
    have b2 : y / 100 = 199308 ∨ y / 100 = 199309 ∨ y / 100 = 199310 := by omega
    rcases a2 with a2 | a2 <;> rcases b2 with b2 | b2 | b2 <;> simp only [dayNum, a1, a2, b1, b2] <;> omega
  exact key d f hd1 hd2 hf1 hf2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    known := some (.actual 19920615)
    filed := some 19930915 }

theorem consistent : Findings model := by
  exact ⟨⟨19920615, rfl, by decide, by decide⟩, ⟨19930915, rfl, by decide, by decide⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C94Nu12494
