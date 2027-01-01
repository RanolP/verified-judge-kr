import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2004-02-13 선고 2002두11479 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-02-13_2002두11479.md` (sha256 `33201ac052bb9dc5…`).
문장 대장: `docs/cit52/ledger/2002두11479.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2002Du11479

namespace I2

/-!
## 쟁점 2002두11479-2 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s13] 원문: "원심의 위와 같은 인정과 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것, 이하 ‘법’이라 한다) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [s12] 원문: "1994. 12. 31. 대통령령 제14468호로 개정되기 전의 것" -/
  f2 : w.decreeBefore = some 14468
  /-- [s12] 원문: "수차에 걸쳐 자금을 대여한 사실" -/
  f3 : w.form = .lending

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "특수관계법인인 소외 3 회사" -/
  a1 : Related w
  /-- [s12] 원문: "정상이율보다 낮은 이율로 수차에 걸쳐 자금을 대여한 사실" -/
  a2 : BelowRate w
  /-- [s12] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성이 결여된 행위" -/
  a3 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a1, ?_, ha.a3⟩
  simp only [TypeMet, hf.f3]
  exact Or.inl ha.a2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 14468
    form := .lending
    tiesFromTaxpayer := [.officerOrEmployee]
    price := 0
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True
    higherBorrowingRate := none
    overdraftRate := 1200 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩, ⟨1200, .overdraft ?_ ?_ ?_ (Or.inl rfl), by decide, ?_⟩, ?_⟩⟩
  · simp [Rate2011Off, decreeLacks, model]
  · simp [Rate2009Off, decreeLacks, model]
  · simp [Rate2007Off, decreeLacks, model]
  · simp [GapOk, ThresholdOff, decreeLacks, model]
  · simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2002Du11479
