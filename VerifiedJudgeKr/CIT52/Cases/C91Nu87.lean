import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1991-07-23 선고 91누87 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-07-23_91누87.md` (sha256 `79ac1f943a20db32…`).
문장 대장: `docs/cit52/ledger/91누87.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C91Nu87

namespace I1

/-!
## 쟁점 91누87-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s16] 원문: "위 시행령 제46조 제2항 제4호에 해당한다고 보아야 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s11] 원문: "제1종전기공사업면허와 전기공사업에 부수되는 공구, 차량, 집기 등을 양도하고" -/
  f3 : w.form = .transfer
  /-- [s11] 원문: "원고 회사는 1986.10.2." -/
  f4 : w.actDate = 19861002
  /-- [s11] 원문: "위 면허권 자체의 가액은 따로 평가하여 포함시키지 아니하고" -/
  f5 : w.price = 0
  /-- [s12] 원문: "제1종 전기공사업면허의 시세가 형성되어 있는데도" -/
  f6 : ∃ c, c ∈ w.comparables ∧ 0 < c.amount

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "법인세법시행령 제46조 제1항 제3호에 해당하는 특수관계에 있는 자이고" -/
  a1 : Related w
  /-- [s13] 원문: "자산을 시가에 미달하게 양도하여" -/
  a2 : ∀ c ∈ w.comparables, c.unrelated = true ∧ w.comparableFit c
  /-- [s15] 원문: "경제적 합리성이 결여된 것으로서" -/
  a3 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  obtain ⟨c, hc, hlt⟩ := hf.f6
  refine ⟨ha.a1, ?_, ha.a3⟩
  simp only [TypeMet, hf.f3]
  exact ⟨c.amount, .comparable c ⟨hc, (ha.a2 c hc).1, (ha.a2 c hc).2⟩, by rw [hf.f5]; exact hlt, Or.inl (Or.inr (by rw [hf.f4]; decide))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .transfer
    actDate := 19861002
    price := 0
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨{ amount := 1 }, by simp [model], by decide⟩⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩, ?_, by simp [model, World.base]⟩⟩
  intro c hc
  simp [model] at hc
  simp [hc, model]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C91Nu87
