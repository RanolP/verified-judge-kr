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

이 판결이 스스로 세운 법리로 증명함: temp_move_in
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s10] 원문: "같은 기간 내에 이 사건 아파트로 주거를 이전한 사실이 없어" -/
  f3 : ∀ o, o ∈ w.others → ∀ d, o.movedIn = some d → 19930106 < d
  /-- [s8] 원문: "이 사건 부동산의 양도시기는 소득세법시행령 제53조 제1항 제1호의 규정에 따라 이 사건 부동산에 관한 매매대금을 청산한 날이 분명하지 아니한 경우에 해당하고, 원고와 피고 사이에 작성된 매매계약서에 기재된 잔금지급 약정일로부터 1월을 초과하여 원고 명의의 소유권이전등기가 경료되었으므로 결국 이 사건 부동산의 양도시기는 등기접수일인 1992. 11. 23." -/
  f4 : ∃ p u, w.saleDeal = some { paid := p, unclear := true, due := u, overMonth := true, reg := some 19921123 }
  /-- [s9] 원문: "이 사건 아파트라 한다)를 매수하고, 1992. 1. 6.까지 그 매매대금을 모두 지급한 사실" -/
  f5 : ∃ m r, (∀ x, r = some x → x / 100 % 100 ≤ 12) ∧ w.others = [{ how := .bought, movedIn := m, deal := some { paid := some 19920106, reg := r } }]

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w.soldDated.othersDated := by
  obtain ⟨p, u, hs⟩ := hf.f4
  obtain ⟨m, r, hr, ho⟩ := hf.f5
  have hm := hf.f3 _ (by rw [ho]; exact List.mem_singleton.mpr rfl)
  obtain ⟨a, ha, hle, hor⟩ := dealDate_le (d := { paid := some 19920106, reg := r }) rfl rfl
  have hv : a / 100 % 100 ≤ 12 := by
    rcases hor with h | h
    · subst h; decide
    · exact hr a h
  rw [dated_eq (t := 19921123) hs (by simp [dealDate]) ho]
  have hT := not_temp_of_not_moved (w := { w with transfer := some 19921123, others := [Holding.dated { how := .bought, movedIn := m, deal := some { paid := some 19920106, reg := r } }] })
    (o := Holding.dated { how := .bought, movedIn := m, deal := some { paid := some 19920106, reg := r } }) (a := a) (by simp [ha]) rfl (by decide) (by decide) (by
      intro d hd
      have h := hm d hd
      simp only [Date, plusYears, plusMonths] at *
      omega)
  apply not_oneHouse_of_not_single
  refine not_single_of_only _ _ ⟨List.mem_singleton.mpr rfl, ⟨Or.inl rfl, by simp [IsHouse], ?_⟩, fun o' h _ => List.mem_singleton.mp h⟩ ?_
  · intro t ht
    cases ht
    simp only [Holding.dated, Holding.heldAt, ha]
    exact ⟨Nat.le_trans hle (by decide), trivial⟩
  · rintro (h | h | ⟨_, h | h⟩)
    · exact hT h
    · simp [SpecialOk] at h
    · simp [MarriageOk] at h
    · simp [MergeOk] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    saleDeal := some { unclear := true, overMonth := true, reg := some 19921123 }
    others := [{ how := .bought, deal := some { paid := some 19920106 } }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ⟨none, none, ?_⟩, ⟨none, none, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C95Nu10723
