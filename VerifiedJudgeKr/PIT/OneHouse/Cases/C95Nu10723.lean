import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1995-11-21 선고 95누10723 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-11-21_95누10723.md` (sha256 `b46fbbed0f7cf9fa…`).
문장 대장: `docs/pit_onehouse/ledger/95누10723.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C95Nu10723

namespace I1

/-!
## 쟁점 95누10723-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s10] 원문: "이 사건 부동산의 양도가 위 소득세법시행규칙 제6조 제1항에 해당되어 비과세되는 것이라고 할 수 없으므로"

이 판결이 스스로 세운 법리로 증명함: temp_apartment_one_year, temp_move_in
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s10] 원문: "같은 기간 내에 이 사건 아파트로 주거를 이전한 사실이 없어" -/
  f3 : ∀ o, o ∈ w.others → o.acquired = some 19920106 → ∀ d, o.movedIn = some d → 19930106 < d

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이 사건 부동산의 양도시기는 등기접수일인 1992. 11. 23.이라고 인정한 조치는 정당한 것으로 수긍이 가고" -/
  a1 : w.transfer = some 19921123
  /-- [s9] 원문: "이 사건 아파트의 취득시기는 1992. 1. 6.이므로" -/
  a2 : ∃ m : Option Date, w.others = [{ how := .bought, acquired := some 19920106, movedIn := m }]

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w := by
  obtain ⟨m, hm⟩ := ha.a2
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { how := .bought, acquired := some 19920106, movedIn := m }
  · refine ⟨by simp [hm], ?_, ?_⟩
    · simp [Counts, InHousehold, IsHouse, Holding.heldAt, ha.a1]
    · intro o' ho' _
      simpa [hm] using ho'
  · have hmv := hf.f3 { how := .bought, acquired := some 19920106, movedIn := m } (by simp [hm]) rfl
    simp [TempOk, TempWindow, TempTransitional1988, SpecialOk, MarriageOk, MergeOk, On, Off, MovedBy, plusYears, plusMonths, hf.f2, ha.a1]
    intro _ _ _ d hd
    exact hmv d hd

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 19921123
    others := [{ how := .bought, acquired := some 19920106 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, none, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C95Nu10723
