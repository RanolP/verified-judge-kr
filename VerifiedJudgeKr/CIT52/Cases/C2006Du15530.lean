import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2008-09-25 선고 2006두15530 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-09-25_2006두15530.md` (sha256 `911004f5aee31b77…`).
문장 대장: `docs/cit52/ledger/2006두15530.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2006Du15530

namespace I2

/-!
## 쟁점 2006두15530-2 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s45] 원문: "원심의 이러한 판단은 옳고, 부당행위계산 부인의 법리를 오해하여 그 판단대상과 부당행위계산 기간을 잘못 산정하였다는 등의 상고이유 주장과 같은 위법이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m16] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m18] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항" -/
  f2 : w.decreeBefore = some 15970
  /-- [s42] 원문: "국세청장 고시의 당좌대월이자율보다도 낮은 이자율로 이 사건 후순위사채를 인수·보유하기로 한 것" -/
  f3 : w.price < w.overdraftRate

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "유가증권의 매입이라는 형식에 불구하고 실질적으로는 자금을 대여한 것" -/
  a1 : w.form = .lending
  /-- [s29] 원문: "특수관계자인" -/
  a2 : Related w
  /-- [s42] 원문: "경제적 합리성을 결한 비정상적인 것" -/
  a4 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a2, ?_, ha.a4⟩
  have h11 : Rate2011Off w := by simp [Rate2011Off, decreeLacks, hf.f2]
  have h09 : Rate2009Off w := by simp [Rate2009Off, decreeLacks, hf.f2]
  have h07 : Rate2007Off w := by simp [Rate2007Off, decreeLacks, hf.f2]
  have hg : ∀ m d, GapOk w m d := fun _ _ => Or.inl (Or.inl (by simp [decreeLacks, hf.f2]))
  have hp := hf.f3
  simp only [TypeMet, ha.a1]
  cases hh : w.higherBorrowingRate with
  | none => exact Or.inl ⟨w.overdraftRate, .overdraft h11 h09 h07 (Or.inl hh), hp, hg _ _⟩
  | some h =>
    by_cases hle : w.overdraftRate ≤ h
    · refine Or.inl ⟨h, .higher h h11 h09 h07 hh hle ?_ ?_, by omega, hg _ _⟩
      · intro ho
        have := ho.2.2.2.2
        omega
      · simp [Housing2004On, decreeHas, hf.f2]
    · exact Or.inl ⟨w.overdraftRate, .overdraft h11 h09 h07 (Or.inr (Or.inr (Or.inr ⟨h, hh, by omega⟩))), hp, hg _ _⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .lending
    price := 0
    overdraftRate := 1
    higherBorrowingRate := some 2
    tiesFromTaxpayer := [.investee (some 300)] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨?_, ?_⟩ <;> constructor <;> first | rfl | trivial | decide | (simp [model, World.base]; done) | exact Or.inl ⟨.investee (some 300), by simp [model], by simp [TieQualifies, Investee30, decreeHas, model, World.base]⟩ | (simp [model, World.base, Benefit, ComparableOk]; done)

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2006Du15530
