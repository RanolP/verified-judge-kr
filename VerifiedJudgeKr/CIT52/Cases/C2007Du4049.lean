import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2009-07-09 선고 2007두4049 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-07-09_2007두4049.md` (sha256 `5db4bca8832cfe59…`).
원심: 대전고등법원 2007-01-18 선고 2006누86, precedent-kr `세무/하급심/대전고등법원_2007-01-18_2006누86.md` (sha256 `dff0cd953883ce90…`).
제1심: 청주지방법원 2005-12-16 선고 2004구합2238, precedent-kr `세무/하급심/청주지방법원_2005-12-16_2004구합2238.md` (sha256 `75633195d3ef3519…`).
문장 대장: `docs/cit52/ledger/2007두4049.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2007Du4049

namespace I2

/-!
## 쟁점 2007두4049-2 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s16] 원문: "‘금전 등의 무상 대여’에 해당하여 부당행위계산부인의 대상이 된다고 할 것이지만"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제7호" -/
  f2 : w.decreeBefore = some 15970

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "특수관계자인 소외 1 주식회사로부터" -/
  a1 : Related w
  /-- [s16] 원문: "우회적인 방법을 통하여 소외 1 주식회사에게 금융이익을 제공한 것은" -/
  a2 : w.form = .lending
  /-- [s16] 원문: "구 법인세법 시행령 제46조 제2항 제7호 소정의 ‘금전 등의 무상 대여’에 해당하여" -/
  a3 : Below w
  /-- [s16] 원문: "경제적 합리성이 없는 비정상적인 거래로서" -/
  a4 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a1, ?_, ha.a4⟩
  simp only [TypeMet, ha.a2]
  exact ha.a3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .lending
    price := 0
    tiesFromTaxpayer := [.officerOrEmployee]
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, rfl, ⟨1, .comparable { amount := 1 } ⟨by simp [model, World.base], rfl, trivial⟩, by decide, Or.inl (Or.inl (by simp [decreeLacks, model]))⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2007Du4049
