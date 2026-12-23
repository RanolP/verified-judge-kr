import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2010-05-13 선고 2007두14978 (근로소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-05-13_2007두14978.md` (sha256 `cfa53a6fc9168f11…`).
문장 대장: `docs/cit52/ledger/2007두14978.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2007Du14978

namespace I1

/-!
## 쟁점 2007두14978-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s10] 원문: "위와 같은 원심판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전부 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 5. 16. 대통령령 제15797호로 개정되기 전의 것) 제46조 제2항" -/
  f2 : w.decreeBefore = some 15797
  /-- [s9] 원문: "소외 1과 사이에 이 사건 토지에 관한 매매계약을 체결하면서" -/
  f3 : w.form = .purchase
  /-- [s9] 원문: "1995. 8. 25. 소외 1과 사이에 이 사건 토지에 관한 매매계약을 체결하면서" -/
  f4 : w.actDate = 19950825
  /-- [s9] 원문: "매매대금을 그 현황이 대지로 변경된 상태를 기준으로 한 감정평가액 8,700,000,000원으로 확정하고" -/
  f5 : w.price = 8700000000
  /-- [s9] 원문: "대표이사이자 대주주인 소외 1" -/
  f6 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer
  /-- [s9] 원문: "대표이사이자 대주주인 소외 1" -/
  f7 : ∃ h : Holding, Tie.shareholder h ∈ w.tiesFromTaxpayer
  /-- [s9] 원문: "이 사건 토지에 관한 매매계약" -/
  f8 : w.asset = .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 매매계약은 시가를 초과하여" -/
  a1 : Above w
  /-- [s9] 원문: "경제적 합리성이 결여된 비정상적인 행위이므로" -/
  a2 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨Or.inl ⟨.officerOrEmployee, hf.f6, by simp [TieQualifies]⟩, ?_, ha.a2⟩
  simp only [TypeMet, hf.f3]
  exact Or.inl ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15797
    form := .purchase
    actDate := 19950825
    price := 8700000000
    tiesFromTaxpayer := [.officerOrEmployee, .shareholder {}]
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, by simp [model], ⟨{}, by simp [model]⟩, rfl⟩, ⟨⟨1, .comparable { amount := 1 } ⟨by simp [model, World.base], rfl, trivial⟩, by simp [model], Or.inl (by simp [ThresholdOff, decreeLacks, model])⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2007Du14978
