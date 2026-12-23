import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2006-07-13 선고 2004두6211 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-07-13_2004두6211.md` (sha256 `54cf7d10392566a3…`).
문장 대장: `docs/cit52/ledger/2004두6211.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2004Du6211

namespace I2

/-!
## 쟁점 2004두6211-2 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s17] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s16] 원문: "이 사건 주식을 양도한 것" -/
  f3 : w.form = .transfer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "특수관계에 있는 대주주에게" -/
  a1 : Related w
  /-- [s16] 원문: "손실보상금을 전혀 참작하지 않은 저렴한 가격으로" -/
  a2 : Below w
  /-- [s16] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성을 결한 행위" -/
  a3 : ¬ w.rational
  /-- [s10] 원문: "이를 기초로 이 사건 주식의 가액을 평가한 피고의 조치가 정당하다고 판단한 것은 옳고" -/
  a4 : w.supplementaryLawful

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a1, ?_, ha.a3⟩
  simp only [TypeMet, hf.f3]
  exact ha.a2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .transfer
    tiesFromTaxpayer := [.officerOrEmployee]
    price := 0
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True
    supplementaryLawful := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, ⟨1, .comparable { amount := 1 } ⟨by simp [model, World.base], rfl, trivial⟩, by decide, Or.inl (Or.inr (by decide))⟩, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2004Du6211
