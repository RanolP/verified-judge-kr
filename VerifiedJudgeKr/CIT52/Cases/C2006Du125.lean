import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2006-11-10 선고 2006두125 (법인세환급청구)

원문: precedent-kr `세무/대법원/대법원_2006-11-10_2006두125.md` (sha256 `0183f1b8c8b2a042…`).
원심: 서울고등법원 2005-11-16 선고 2004누13730, precedent-kr `세무/하급심/서울고등법원_2005-11-16_2004누13730.md` (sha256 `a2a95ae3dab55246…`).
문장 대장: `docs/cit52/ledger/2006두125.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2006Du125

namespace I1

/-!
## 쟁점 2006두125-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s10] 원문: "부당행위계산 부인의 대상에 해당한다고 봄이 상당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2000. 12. 29. 법률 제6293호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 6293
  /-- [m1] 원문: "구 법인세법 시행령(2000. 12. 29. 대통령령 제17033호로 개정되기 전의 것) 제88조 제1항" -/
  f2 : w.decreeBefore = some 17033
  /-- [s9] 원문: "소외 회사를 위하여 11회에 걸쳐 원고 회사의 자본총액을 초과하는 채무액에 관하여 연대보증을 선 사실" -/
  f3 : w.form = .other
  /-- [s9] 원문: "원고와 함께 △△그룹 소속의 계열회사" -/
  f4 : ∃ l, Tie.groupAffiliate l ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고와 특수관계에 있던 소외 회사" -/
  a1 : Related w
  /-- [s10] 원문: "법 시행령 제88조 제9호 소정의" -/
  a2 : w.benefitConferred
  /-- [s10] 원문: "경제적 합리성이 결여된 비정상적인 행위" -/
  a3 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a1, ?_, ha.a3⟩
  simp only [TypeMet, hf.f3]
  exact ha.a2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6293
    decreeBefore := some 17033
    form := .other
    tiesFromTaxpayer := [.groupAffiliate (some true)]
    benefitConferred := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨some true, by simp [model, World.base]⟩⟩, ⟨Or.inl ⟨.groupAffiliate (some true), by simp [model, World.base], ?_⟩, by simp [model, World.base], by simp [model, World.base]⟩⟩
  simp [TieQualifies, NewDecree, model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2006Du125
