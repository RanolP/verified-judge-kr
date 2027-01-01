import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2024-10-31 선고 2022두65160 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2024-10-31_2022두65160.md` (sha256 `100a5adbf98d03ea…`).
문장 대장: `docs/nts55/ledger/2022두65160.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C2022Du65160

namespace I1

/-!
## 쟁점 2022두65160-1 — 검증용(사후 검증)

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s24] 원문: "구 국세기본법 제56조 제3항 본문에서 정한 90일의 제소기간을 준수하였음이 명백하다"

이 판결이 스스로 세운 법리로 증명함: raised_own_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "이 사건 후속 처분 중 2004년 제2기 부가가치세 27,530,560원, 2005년 제1기 부가가치세 210,693,660원 부분" -/
  f1 : w.tax = .national
  /-- [s24] 원문: "원고가 이 사건 후속 처분에 대한 적법한 심판청구를 제기하여" -/
  f2 : (w.claim .tribunal).made = true
  /-- [s24] 원문: "2014. 9. 12. 그 기각결정을 받고" -/
  f3 : ∃ d, (w.claim .tribunal).notice = some d ∧ toDays 20140912 ≤ toDays d
  /-- [s24] 원문: "2014. 12. 11. 이 사건 소를 제기하였으므로" -/
  f4 : w.suitFiled = some 20141211
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.suitAmended = none

theorem holding (w : World) (hf : Findings w) : SuitTimely w := by
  obtain ⟨d, hd, hle⟩ := hf.f3
  have key : ∀ n, 730485 ≤ n → 19990101 ≤ ofDays n := by
    intro n hn
    have e : 2000 ≤ n / 146097 * 400 := by omega
    refine Nat.le_trans ?_ (Nat.le_add_right _ _)
    refine Nat.le_trans ?_ (Nat.le_add_right _ _)
    refine Nat.le_trans ?_ (Nat.mul_le_mul_right 10000
      (Nat.le_trans e (Nat.le_trans (Nat.le_add_left _ _) (Nat.le_add_right _ _))))
    decide
  have hb : 730485 ≤ toDays 20140912 := by decide
  have hs : toDays 20141211 = toDays 20140912 + 90 := by decide
  have h2 : ¬ addDays d 60 < 19990101 := by
    have := key (toDays d + 60) (by omega)
    unfold addDays
    omega
  exact Or.inl ⟨Or.inl hf.f1, d, 20141211, .filed _ hf.f5 hf.f4,
    .decision .tribunal d (by decide) hf.f2 (Or.inl hd) (Or.inl (by decide)),
    suitWithin_of_le w d 20141211 90 (by simp [taxDays, h2]) (by omega)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .tribunal => { made := true, notice := some 20140912 }
      | _ => {}
    suitFiled := some 20141211 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨20140912, rfl, by decide⟩, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C2022Du65160
