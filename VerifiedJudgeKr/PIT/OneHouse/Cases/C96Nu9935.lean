import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1996-10-25 선고 96누9935 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-10-25_96누9935.md` (sha256 `8cca90f82096c2dc…`).
문장 대장: `docs/pit_onehouse/ledger/96누9935.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C96Nu9935

namespace I1

/-!
## 쟁점 96누9935-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "위 시행규칙 제6조 제1항 소정의 기간 내에 이 사건 제2주택으로 주거를 이전하지 아니한 원고는 종전 주택인 이 사건 주택의 양도로 인한 소득에 대하여 비과세를 받을 수 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: temp_move_in
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제1항" -/
  f2 : w.decreeBefore = some 14467
  /-- [s11] 원문: "원고가 이 사건 제2주택으로 주거를 이전하지 않아" -/
  f3 : ∀ o, o ∈ w.others → o.movedIn = none
  /-- [s8] 원문: "이 사건 제2주택의 대금 청산일이 1993. 9. 16.이고 이 사건 주택의 대금 청산일이 같은 해 10. 13.이라면" -/
  f4 : ∃ r, w.saleDeal = some { paid := some 19931013, reg := r }
  /-- [s8] 원문: "이 사건 제2주택의 대금 청산일이 1993. 9. 16.이고" -/
  f5 : ∃ m r, w.others = [{ movedIn := m, deal := some { paid := some 19930916, reg := r } }]

theorem holding (w : World) (hf : Findings w) : SalePaidFirst w → ¬ OneHouse w.soldDated.othersDated ∧ ¬ OneHouseExcused w.soldDated.othersDated := by
  intro hp
  obtain ⟨r, hs⟩ := hf.f4
  obtain ⟨m, r2, ho⟩ := hf.f5
  have hm := hf.f3 _ (by rw [ho]; exact List.mem_singleton.mpr rfl)
  simp only at hm
  subst hm
  obtain ⟨a, ha, hle, -⟩ := dealDate_le (d := { paid := some 19930916, reg := r2 }) rfl rfl
  have hd : dealDate { paid := some 19931013, reg := r } = some 19931013 := by
    simpa [dealDate] using settleDate_of_paidFirst (p := 19931013) rfl (hp _ hs)
  rw [dated_eq (t := 19931013) hs hd ho]
  have hT := not_temp_of_not_moved (w := { w with transfer := some 19931013, others := [Holding.dated { deal := some { paid := some 19930916, reg := r2 } }] })
    (o := Holding.dated { deal := some { paid := some 19930916, reg := r2 } }) (a := a) (by simp [ha]) rfl (by decide) (by decide) (by simp)
  have hN : ¬ Single { w with transfer := some 19931013, others := [Holding.dated { deal := some { paid := some 19930916, reg := r2 } }] } := by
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
  exact ⟨fun h => hN h.2.1, fun h => hN h.2.1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    saleDeal := some { paid := some 19931013 }
    others := [{ deal := some { paid := some 19930916 } }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ⟨none, ?_⟩, ⟨none, none, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C96Nu9935
